#include "myQueue.h"

#include <assert.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define ASSERT_TRUE(a) {						\
    bool actual = (a);							\
    if (!actual) {							\
      printf("%s:%d Assertion failed: expected true got false\n", __FILE__, __LINE__); \
      return false;							\
    }									\
  }

#define ASSERT_INT_EQ(a, b) {						\
    int expected = (a);							\
    int actual = (b);							\
    if (expected != actual) {						\
      printf("%s:%d Assertion failed: expected %d got %d\n", __FILE__, __LINE__, expected, actual); \
      return false;							\
    }									\
  }

#define ASSERT_STR_EQ(a, b) {						\
    char* expected = (a);						\
    char* actual = (b);							\
    if (actual == NULL || strcmp(expected, actual) != 0) {		\
      printf("%s:%d Assertion failed: expected \"%s\" got \"%s\"\n", __FILE__, __LINE__, expected, actual == NULL ? "(null)" : actual); \
      return false;							\
    }									\
  }

#define TEST(t) {				\
    printf("-- TESTING: %s\n", #t);		\
    if (t()) {					\
      printf("TEST %s: SUCCEEDED\n", #t);	\
    }						\
    else {					\
      printf("TEST %s: FAILED\n", #t);		\
    }						\
    printf("####\n\n");				\
  }

bool Empty() {
  Queue q;
  queueInit(&q, sizeof(int));
  queueDestroy(&q);
  return true;
}

// Integers

bool Ints_EnQueueDeQueue() {
  Queue q;
  queueInit(&q, sizeof(int));
  int x = 10;
  enQueue(&q, &x);
  x = 20; // the queue must copy the value, not the address
  enQueue(&q, &x);
  x = 30;
  enQueue(&q, &x);
  int r = -1;
  deQueue(&q, &r);
  ASSERT_INT_EQ(10, r);
  deQueue(&q, &r);
  ASSERT_INT_EQ(20, r);
  deQueue(&q, &r);
  ASSERT_INT_EQ(30, r);
  queueDestroy(&q);
  return true;
}

bool Ints_EmptyAndUseAgain() {
  Queue q;
  queueInit(&q, sizeof(int));
  for (int round = 0; round < 3; ++round) {
    for (int i = 0; i < 5; ++i) {
      int x = 100 * round + i;
      enQueue(&q, &x);
    }
    for (int i = 0; i < 5; ++i) {
      int r = -1;
      deQueue(&q, &r);
      ASSERT_INT_EQ(100 * round + i, r);
    }
  }
  queueDestroy(&q);
  return true;
}

bool Ints_Mixed() {
  Queue q;
  queueInit(&q, sizeof(int));
  int in = 0;
  int out = 0;
  // two in, one out: the queue keeps growing
  for (int i = 0; i < 1000; ++i) {
    enQueue(&q, &in);
    ++in;
    enQueue(&q, &in);
    ++in;
    int r = -1;
    deQueue(&q, &r);
    ASSERT_INT_EQ(out, r);
    ++out;
  }
  while (out < in) {
    int r = -1;
    deQueue(&q, &r);
    ASSERT_INT_EQ(out, r);
    ++out;
  }
  queueDestroy(&q);
  return true;
}

bool Ints_DestroyNotEmpty() {
  Queue q;
  queueInit(&q, sizeof(int));
  for (int i = 0; i < 100; ++i) {
    enQueue(&q, &i);
  }
  int r = -1;
  deQueue(&q, &r);
  ASSERT_INT_EQ(0, r);
  queueDestroy(&q); // 99 elements are still inside
  return true;
}

// Other types

bool Doubles() {
  Queue q;
  queueInit(&q, sizeof(double));
  for (int i = 1; i <= 100; ++i) {
    double d = i + 1.0 / i;
    enQueue(&q, &d);
  }
  for (int i = 1; i <= 100; ++i) {
    double r = 0;
    deQueue(&q, &r);
    ASSERT_TRUE(r == i + 1.0 / i);
  }
  queueDestroy(&q);
  return true;
}

bool Strings() {
  Queue q;
  queueInit(&q, sizeof(char*));
  char* a = strdup("free");
  char* b = strdup("uni");
  enQueue(&q, &a);
  enQueue(&q, &b);
  char* r = NULL;
  deQueue(&q, &r);
  ASSERT_STR_EQ("free", r);
  ASSERT_TRUE(r == a); // only the pointer is copied, not the characters
  free(r);
  r = NULL;
  deQueue(&q, &r);
  ASSERT_STR_EQ("uni", r);
  free(r);
  queueDestroy(&q);
  return true;
}

typedef struct {
  int x;
  char c;
  double d;
} Item;

bool Structs() {
  Queue q;
  queueInit(&q, sizeof(Item));
  for (int i = 0; i < 26; ++i) {
    Item item;
    item.x = i;
    item.c = 'a' + i;
    item.d = i / 2.0;
    enQueue(&q, &item);
  }
  for (int i = 0; i < 26; ++i) {
    Item r;
    r.x = -1;
    r.c = 0;
    r.d = -1;
    deQueue(&q, &r);
    ASSERT_INT_EQ(i, r.x);
    ASSERT_INT_EQ('a' + i, r.c);
    ASSERT_TRUE(r.d == i / 2.0);
  }
  queueDestroy(&q);
  return true;
}

int main(int argc, char** argv) {
  TEST(Empty);
  // Integers
  TEST(Ints_EnQueueDeQueue);
  TEST(Ints_EmptyAndUseAgain);
  TEST(Ints_Mixed);
  TEST(Ints_DestroyNotEmpty);
  // Other types
  TEST(Doubles);
  TEST(Strings);
  TEST(Structs);
  return 0;
}
