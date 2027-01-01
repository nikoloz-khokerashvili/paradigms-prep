#include "sorted_map.h"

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

#define ASSERT_FALSE(a) {						\
    bool actual = (a);							\
    if (actual) {							\
      printf("%s:%d Assertion failed: expected false got true\n", __FILE__, __LINE__); \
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
    if (strcmp(expected, actual) != 0) {				\
      printf("%s:%d Assertion failed: expected \"%s\" got \"%s\"\n", __FILE__, __LINE__, expected, actual); \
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

int IntCmp(void* a, void* b) {
  return *(int*)a - *(int*)b;
}

int StrCmp(void* a, void* b) {
  return strcmp(*(char**)a, *(char**)b);
}

void StrFree(void* a) {
  free(*(char**)a);
}

// Integers

bool Empty() {
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapDestroy(&m);
  return true;
}

bool Ints_InsertPop_1() {
  int a = 1;
  int b = 2;
  int c = 3;
  int x = 10;
  int y = 11;
  int z = 12;
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &a, &x);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  int v;
  SortedMapPop(&m, &a, &v);
  ASSERT_INT_EQ(x, v);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &c, &z);
  SortedMapInsert(&m, &b, &y);
  ASSERT_INT_EQ(2, SortedMapSize(&m));
  SortedMapPop(&m, &b, &v);
  ASSERT_INT_EQ(y, v);
  SortedMapPop(&m, &c, &v);
  ASSERT_INT_EQ(z, v);
  ASSERT_INT_EQ(0, SortedMapSize(&m));

  SortedMapDestroy(&m);
  return true;
}

bool Ints_InsertPop_2() {
  int a = 1;
  int b = 2;
  int c = 3;
  int x = 10;
  int y = 11;
  int z = 12;
  int v;
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &a, &x);
  SortedMapInsert(&m, &c, &z);
  ASSERT_INT_EQ(2, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &a, &v));
  ASSERT_INT_EQ(x, v);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  SortedMapInsert(&m, &b, &y);
  ASSERT_INT_EQ(2, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &c, &v));
  ASSERT_INT_EQ(z, v);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &b, &v));
  ASSERT_INT_EQ(y, v);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapDestroy(&m);
  return true;
}

bool Ints_PopUnknown() {
  int a = 1;
  int b = 2;
  int x = 10;
  int y = 11;
  int u = 1000;
  int v;
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  ASSERT_FALSE(SortedMapPop(&m, &u, &v));
  SortedMapInsert(&m, &a, &x);
  SortedMapInsert(&m, &b, &y);
  ASSERT_FALSE(SortedMapPop(&m, &u, &v));
  SortedMapDestroy(&m);
  return true;
}

bool Ints_Many() {
  const int n = 1000;
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  for (int v = 0; v < n; ++v) {
    int k = n - v;
    SortedMapInsert(&m, &k, &v);
    ASSERT_INT_EQ(v + 1, SortedMapSize(&m));
  }
  for (int k = 1; k <= n; ++k) {
    int v;
    ASSERT_TRUE(SortedMapPop(&m, &k, &v));
    ASSERT_INT_EQ(n - k, v);
    ASSERT_INT_EQ(n - k, SortedMapSize(&m));
  }
  SortedMapDestroy(&m);
  return true;
}

// (String, Integer) pairs

bool StrInts_Empty() {
  SortedMap m;
  SortedMapInit(&m, sizeof(char*), sizeof(int), StrCmp, IntCmp, StrFree, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapDestroy(&m);
  return true;
}

bool StrInts_InsertPop() {
  char* a = strdup("1one");
  char* b = strdup("2two");
  char* c = strdup("3three");
  int x = 1;
  int y = 2;
  int z = 3;
  int v;
  SortedMap m;
  SortedMapInit(&m, sizeof(char*), sizeof(int), StrCmp, IntCmp, StrFree, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &a, &x);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &a, &v));
  ASSERT_INT_EQ(x, v);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &c, &z);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &c, &v));
  ASSERT_INT_EQ(z, v);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &b, &y);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &b, &v));
  ASSERT_INT_EQ(y, v);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapDestroy(&m);
  return true;
}

bool StrInts_Many_PopUnknown() {
  const int n = 1000;
  SortedMap m;
  SortedMapInit(&m, sizeof(char*), sizeof(int), StrCmp, IntCmp, StrFree, /*value_free_fn=*/NULL);
  for (int v = 0; v < n; ++v) {
    char s[10];
    sprintf(s, "%d", n - v);
    char* k = strdup(s);
    SortedMapInsert(&m, &k, &v);
    ASSERT_INT_EQ(v + 1, SortedMapSize(&m));
  }
  for (int k = 1; k <= n; ++k) {
    char* s = malloc(10 * sizeof(char));
    sprintf(s, "%d", k);
    int v;
    ASSERT_TRUE(SortedMapPop(&m, &s, &v));
    ASSERT_INT_EQ(n - k, v);
    ASSERT_INT_EQ(n - k, SortedMapSize(&m));
    free(s);
  }
  char* unknown = "foobar";
  int v;
  ASSERT_FALSE(SortedMapPop(&m, &unknown, &v));
  SortedMapDestroy(&m);
  return true;
}

// (String, String) pairs

bool StrStrs_Many_PopUnknown() {
  const int n = 1000;
  SortedMap m;
  // Fixed by Claude: the values are strings, but this was IntCmp instead of the second StrCmp.
  SortedMapInit(&m, sizeof(char*), sizeof(char*), StrCmp, StrCmp, StrFree, StrFree);
  for (int v = 0; v < n; ++v) {
    char s[10];
    sprintf(s, "%d", n - v);
    char* k = strdup(s);
    sprintf(s, "%d", v);
    char* w = strdup(s);
    SortedMapInsert(&m, &k, &w);
    ASSERT_INT_EQ(v + 1, SortedMapSize(&m));
  }
  // Popping only half of the elements
  for (int k = 1; k <= n / 2; ++k) {
    char* s = malloc(10 * sizeof(char));
    sprintf(s, "%d", k);
    char* w = malloc(10 * sizeof(char));
    sprintf(w, "%d", n - k);
    char* v;
    ASSERT_TRUE(SortedMapPop(&m, &s, &v));
    ASSERT_STR_EQ(w, v);
    ASSERT_INT_EQ(n - k, SortedMapSize(&m));
    free(s);
    free(w);
    free(v);
  }
  char* unknown = "foobar";
  int v;
  ASSERT_FALSE(SortedMapPop(&m, &unknown, &v));
  SortedMapDestroy(&m);
  return true;
}

// Duplicates

bool Ints_InsertPop_Duplicates() {
  int a = 1;
  int b = 2;
  int c = 3;
  int x = 10;
  int y = 11;
  int z = 12;
  int v;
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &a, &y);
  SortedMapInsert(&m, &c, &z);
  SortedMapInsert(&m, &a, &x);
  ASSERT_INT_EQ(2, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &a, &v));
  ASSERT_INT_EQ(y, v);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  SortedMapInsert(&m, &b, &x);
  SortedMapInsert(&m, &b, &y);
  ASSERT_INT_EQ(2, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &c, &v));
  ASSERT_INT_EQ(z, v);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &b, &v));
  ASSERT_INT_EQ(y, v);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapDestroy(&m);
  return true;
}

bool StrStrs_InsertPop_Duplicates() {
  char* a = "1one";
  char* b = "2two";
  char* c = "3three";
  char* x = "11111111111";
  char* y = "222222";
  char* z = "33333333333333";
  char* k;
  char* v;
  char* w;
  SortedMap m;
  SortedMapInit(&m, sizeof(char*), sizeof(char*), StrCmp, StrCmp, StrFree, StrFree);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  k = strdup(a);
  v = strdup(x);
  SortedMapInsert(&m, &k, &v);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  k = strdup(c);
  v = strdup(z);
  SortedMapInsert(&m, &k, &v);
  ASSERT_INT_EQ(2, SortedMapSize(&m));
  k = strdup(a);
  v = strdup(y);
  SortedMapInsert(&m, &k, &v);
  ASSERT_INT_EQ(2, SortedMapSize(&m));
  ASSERT_TRUE(SortedMapPop(&m, &a, &w));
  ASSERT_STR_EQ(y, w);
  free(w);
  SortedMapDestroy(&m);
  return true;
}

// Get

bool Ints_InsertGet() {
  int a = 1;
  int b = 2;
  int c = 3;
  int x = 10;
  int y = 11;
  int z = 12;
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &a, &x);
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  ASSERT_TRUE(NULL != SortedMapGetKey(&m, 0));
  ASSERT_INT_EQ(a, *(int*)SortedMapGetKey(&m, 0));
  SortedMapInsert(&m, &c, &z);
  ASSERT_INT_EQ(2, SortedMapSize(&m));
  ASSERT_TRUE(NULL != SortedMapGetKey(&m, 0));
  ASSERT_INT_EQ(a, *(int*)SortedMapGetKey(&m, 0));
  ASSERT_TRUE(NULL != SortedMapGetKey(&m, 1));
  ASSERT_INT_EQ(c, *(int*)SortedMapGetKey(&m, 1));
  SortedMapInsert(&m, &b, &y);
  ASSERT_INT_EQ(3, SortedMapSize(&m));
  ASSERT_INT_EQ(a, *(int*)SortedMapGetKey(&m, 0));
  ASSERT_INT_EQ(b, *(int*)SortedMapGetKey(&m, 1));
  ASSERT_INT_EQ(c, *(int*)SortedMapGetKey(&m, 2));
  SortedMapDestroy(&m);
  return true;
}

bool Ints_InsertPopGet() {
  int a = 1;
  int b = 2;
  int c = 3;
  int x = 10;
  int y = 11;
  int z = 12;
  int v;
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  SortedMapInsert(&m, &a, &x);
  SortedMapInsert(&m, &c, &z);
  ASSERT_TRUE(SortedMapPop(&m, &a, &v));
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  ASSERT_INT_EQ(x, v);
  ASSERT_TRUE(NULL != SortedMapGetKey(&m, 0));
  ASSERT_INT_EQ(c, *(int*)SortedMapGetKey(&m, 0));
  SortedMapInsert(&m, &b, &y);
  ASSERT_TRUE(SortedMapPop(&m, &c, &v));
  ASSERT_INT_EQ(1, SortedMapSize(&m));
  ASSERT_INT_EQ(z, v);
  ASSERT_TRUE(SortedMapPop(&m, &b, &v));
  ASSERT_INT_EQ(0, SortedMapSize(&m));
  ASSERT_INT_EQ(y, v);
  SortedMapDestroy(&m);
  return true;
}

bool Ints_Many_Get() {
  const int n = 1000;
  SortedMap m;
  SortedMapInit(&m, sizeof(int), sizeof(int), IntCmp, IntCmp, /*key_free_fn=*/NULL, /*value_free_fn=*/NULL);
  for (int v = 0; v < n; ++v) {
    int k = n - v;
    SortedMapInsert(&m, &k, &v);
    ASSERT_INT_EQ(v + 1, SortedMapSize(&m));
  }
  for (int k = 1; k <= n; ++k) {
    int v;
	ASSERT_TRUE(NULL != SortedMapGetKey(&m, k - 1));
    ASSERT_INT_EQ(k, *(int*)SortedMapGetKey(&m, k - 1));
	ASSERT_TRUE(NULL != SortedMapGetValue(&m, k - 1));
	ASSERT_INT_EQ(n - k, *(int*)SortedMapGetValue(&m, k - 1));
  }
  SortedMapDestroy(&m);
  return true;
}

int main(int argc, char** argv) {
  // Test Insert and Pop functions
  TEST(Empty);
  TEST(Ints_InsertPop_1);
  TEST(Ints_InsertPop_2);
  TEST(Ints_PopUnknown);
  TEST(Ints_Many);
  TEST(StrInts_Empty);
  TEST(StrInts_InsertPop);
  TEST(StrInts_Many_PopUnknown);
  TEST(StrStrs_Many_PopUnknown);
  // Test Insert and Pop functions with duplicate keys
  TEST(Ints_InsertPop_Duplicates);
  TEST(StrStrs_InsertPop_Duplicates);
  // Test Get which requires sorting
  TEST(Ints_InsertGet);
  TEST(Ints_InsertPopGet);
  TEST(Ints_Many_Get);
  return 0;
}
