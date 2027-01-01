#include "rle_vector.h"

#include <assert.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define ASSERT_TRUE(a) { \
    bool actual = (a); \
    if (!actual) { \
      printf("%s:%d Assertion failed: expected true got false\n", __FILE__, __LINE__); \
      return false; \
    } \
  }

#define ASSERT_INT_EQ(a, b) { \
    int expected = (a); \
    int actual = (b); \
    if (expected != actual) { \
      printf("%s:%d Assertion failed: expected %d got %d\n", __FILE__, __LINE__, expected, actual); \
      return false; \
    } \
  }

#define ASSERT_PTR_EQ(a, b) { \
    const void* expected = (a); \
    const void* actual = (b); \
    if (expected != actual) { \
      printf("%s:%d Assertion failed: expected %p got %p\n", __FILE__, __LINE__, expected, actual); \
      return false; \
    } \
  }

#define ASSERT_STR_EQ(a, b) { \
    const char* expected = (a); \
    const char* actual = (b); \
    if (actual == NULL || strcmp(expected, actual) != 0) { \
      printf("%s:%d Assertion failed: expected \"%s\" got \"%s\"\n", \
             __FILE__, __LINE__, expected, actual == NULL ? "(null)" : actual); \
      return false; \
    } \
  }

#define TEST(t) { \
    printf("-- TESTING: %s\n", #t); \
    if (t()) { \
      printf("TEST %s: SUCCEEDED\n", #t); \
      ++passed_tests; \
    } else { \
      printf("TEST %s: FAILED\n", #t); \
      ++failed_tests; \
    } \
    printf("####\n\n"); \
  }

static int passed_tests = 0;
static int failed_tests = 0;
static int free_call_count = 0;

int IntCmp(void* a, void* b) {
  int x = *(int*)a;
  int y = *(int*)b;
  return (x > y) - (x < y);
}

int CharCmp(void* a, void* b) {
  return *(unsigned char*)a - *(unsigned char*)b;
}

int StrCmp(void* a, void* b) {
  return strcmp(*(char**)a, *(char**)b);
}

void StrFree(void* elem) {
  ++free_call_count;
  free(*(char**)elem);
  *(char**)elem = NULL;
}

typedef struct {
  int key;
  char* name;
  double weight;
} Item;

int ItemCmp(void* a, void* b) {
  return IntCmp(&((Item*)a)->key, &((Item*)b)->key);
}

void ItemFree(void* elem) {
  Item* item = elem;
  ++free_call_count;
  free(item->name);
  item->name = NULL;
}

// Get/Remove-ის ტესტები ვექტორს ამზადებს სტუდენტის Init/Append-ის გარეშე.
// values შეიცავს თითოეული ჯგუფის ერთ წარმომადგენელს და არა გაშლილ მიმდევრობას.
void PrepareVector(RLEVector* v, int elem_size, CmpFn cmp_fn, FreeFn free_fn,
                   void* values, int* counts, int groups) {
  v->alloc_len = groups;
  v->base = malloc((size_t)v->alloc_len * elem_size);
  v->counts = malloc((size_t)v->alloc_len * sizeof(int));
  assert(v->base != NULL && v->counts != NULL);
  v->elem_size = elem_size;
  v->cmp_fn = cmp_fn;
  v->free_fn = free_fn;
  v->log_len = groups;
  v->size = 0;
  for (int i = 0; i < groups; ++i) {
    memcpy((char*)v->base + (size_t)i * elem_size,
           (char*)values + (size_t)i * elem_size, elem_size);
    v->counts[i] = counts[i];
    v->size += counts[i];
  }
}

void PrepareStrings(RLEVector* v, char** values, int* counts, int groups) {
  char** copies = malloc((size_t)groups * sizeof(char*));
  assert(copies != NULL);
  for (int i = 0; i < groups; ++i) {
    copies[i] = strdup(values[i]);
    assert(copies[i] != NULL);
  }
  PrepareVector(v, sizeof(char*), StrCmp, StrFree, copies, counts, groups);
  free(copies);
}

// Get/Remove-ის შეფასება არ უნდა იყოს დამოკიდებული სტუდენტის Destroy-ზე.
void DestroyPreparedVector(RLEVector* v) {
  if (v->free_fn != NULL) {
    for (int i = 0; i < v->log_len; ++i) {
      v->free_fn((char*)v->base + (size_t)i * v->elem_size);
    }
  }
  free(v->base);
  free(v->counts);
}

// expected შეიცავს გაშლილ მიმდევრობას. არ იძახებს სტუდენტის Get/Size-ს.
bool CheckVector(RLEVector* v, void* expected, int size) {
  ASSERT_INT_EQ(size, v->size);
  ASSERT_TRUE(v->log_len >= 0 && v->log_len <= size);
  ASSERT_TRUE(v->alloc_len >= v->log_len);
  if (v->alloc_len > 0) {
    ASSERT_TRUE(v->base != NULL && v->counts != NULL);
  }
  int group = 0;
  int index = 0;
  while (index < size) {
    int end = index + 1;
    void* value = (char*)expected + (size_t)index * v->elem_size;
    while (end < size && v->cmp_fn(value, (char*)expected + (size_t)end * v->elem_size) == 0) {
      ++end;
    }
    ASSERT_TRUE(group < v->log_len);
    ASSERT_INT_EQ(end - index, v->counts[group]);
    void* stored = (char*)v->base + (size_t)group * v->elem_size;
    ASSERT_INT_EQ(0, v->cmp_fn(value, stored));
    index = end;
    ++group;
  }
  ASSERT_INT_EQ(group, v->log_len);
  return true;
}

bool CheckAppend(RLEVector* v, void* expected, int size) {
  ASSERT_INT_EQ(size, RLEVectorSize(v));
  return CheckVector(v, expected, size);
}

// მოწმდება მხოლოდ Get. ვექტორი და მისი მეტამონაცემები ტესტერის მიერ არის მომზადებული.
bool CheckGet(RLEVector* v) {
  int index = 0;
  for (int group = 0; group < v->log_len; ++group) {
    void* stored = (char*)v->base + (size_t)group * v->elem_size;
    for (int i = 0; i < v->counts[group]; ++i) {
      ASSERT_PTR_EQ(stored, RLEVectorGet(v, index));
      ++index;
    }
  }
  return true;
}

// Distinct values: Append / Size (20%). No Get/Remove calls.

bool AppendUniqueIntegers(void) {
  RLEVector v;
  RLEVectorInit(&v, sizeof(int), IntCmp, /*free_fn=*/NULL);
  ASSERT_INT_EQ(sizeof(int), v.elem_size);
  ASSERT_TRUE(v.cmp_fn == IntCmp && v.free_fn == NULL);
  ASSERT_TRUE(CheckAppend(&v, NULL, 0));
  int values[] = {5, -2, 0};
  for (int i = 0; i < 3; ++i) {
    int value = values[i];
    RLEVectorAppend(&v, &value);
    value = 100; // უნდა დაკოპირდეს მნიშვნელობა და არა მისამართი.
    ASSERT_TRUE(CheckAppend(&v, values, i + 1));
  }
  RLEVectorDestroy(&v);
  return true;
}

bool StructsUniqueValues(void) {
  RLEVector v;
  RLEVectorInit(&v, sizeof(Item), ItemCmp, ItemFree);
  free_call_count = 0;
  Item values[] = {
    {9, "nine", 1.5}, {3, "three", 2.5}, {7, "seven", 3.5},
    {1, "one", 4.5}, {5, "five", 5.5}, {0, "zero", 6.5}
  };
  for (int i = 0; i < 6; ++i) {
    Item item = {values[i].key, strdup(values[i].name), values[i].weight};
    RLEVectorAppend(&v, &item);
    ASSERT_INT_EQ(0, free_call_count);
    ASSERT_TRUE(CheckAppend(&v, values, i + 1));
    Item* stored = (Item*)v.base + i;
    ASSERT_STR_EQ(values[i].name, stored->name);
    ASSERT_TRUE(stored->weight == values[i].weight);
  }
  RLEVectorDestroy(&v);
  ASSERT_INT_EQ(6, free_call_count);
  return true;
}

// Distinct values: Get (10%). No student Init/Append/Size/Destroy calls.

bool GetUniqueIntegers(void) {
  RLEVector v;
  int values[] = {5, -2, 0, 9, 1};
  int counts[] = {1, 1, 1, 1, 1};
  PrepareVector(&v, sizeof(int), IntCmp, NULL, values, counts, 5);
  ASSERT_TRUE(CheckGet(&v));
  DestroyPreparedVector(&v);
  return true;
}

bool GetUniqueCharacters(void) {
  RLEVector v;
  char letters[] = "vector";
  int counts[] = {1, 1, 1, 1, 1, 1};
  PrepareVector(&v, sizeof(char), CharCmp, NULL, letters, counts, 6);
  ASSERT_TRUE(CheckGet(&v));
  DestroyPreparedVector(&v);
  return true;
}

// Distinct values: Remove (10%). Only Remove is called on prepared vectors.

bool RemoveUniqueIntegers(void) {
  RLEVector v;
  int values[] = {4, 1, 3, 2, 5};
  int counts[] = {1, 1, 1, 1, 1};
  PrepareVector(&v, sizeof(int), IntCmp, NULL, values, counts, 5);
  RLEVectorRemove(&v, 2);
  int first[] = {4, 1, 2, 5};
  ASSERT_TRUE(CheckVector(&v, first, 4));
  RLEVectorRemove(&v, 0);
  int second[] = {1, 2, 5};
  ASSERT_TRUE(CheckVector(&v, second, 3));
  RLEVectorRemove(&v, 2);
  int third[] = {1, 2};
  ASSERT_TRUE(CheckVector(&v, third, 2));
  RLEVectorRemove(&v, 0);
  RLEVectorRemove(&v, 0);
  ASSERT_TRUE(CheckVector(&v, NULL, 0));
  DestroyPreparedVector(&v);
  return true;
}

bool RemoveUniqueStrings(void) {
  RLEVector v;
  char* values[] = {"free", "uni", "hello", "world", "vector"};
  int counts[] = {1, 1, 1, 1, 1};
  PrepareStrings(&v, values, counts, 5);
  free_call_count = 0;
  RLEVectorRemove(&v, 2);
  ASSERT_INT_EQ(1, free_call_count);
  char* first[] = {"free", "uni", "world", "vector"};
  ASSERT_TRUE(CheckVector(&v, first, 4));
  RLEVectorRemove(&v, 0);
  RLEVectorRemove(&v, 2);
  ASSERT_INT_EQ(3, free_call_count);
  char* second[] = {"uni", "world"};
  ASSERT_TRUE(CheckVector(&v, second, 2));
  DestroyPreparedVector(&v);
  ASSERT_INT_EQ(5, free_call_count);
  return true;
}

// Duplicate values: Append / Size (20%). No Get/Remove calls.

bool AppendRepeatedIntegers(void) {
  RLEVector v;
  RLEVectorInit(&v, sizeof(int), IntCmp, /*free_fn=*/NULL);
  int values[] = {1, 1, 2, 1, 3, 3, 4};
  for (int i = 0; i < 7; ++i) {
    int old_capacity = v.alloc_len;
    RLEVectorAppend(&v, &values[i]);
    ASSERT_TRUE(CheckAppend(&v, values, i + 1));
    if (i > 0 && values[i] == values[i - 1]) {
      ASSERT_INT_EQ(old_capacity, v.alloc_len);
    }
  }
  RLEVectorDestroy(&v);
  return true;
}

bool StructsAppendDuplicates(void) {
  RLEVector v;
  RLEVectorInit(&v, sizeof(Item), ItemCmp, ItemFree);
  free_call_count = 0;
  Item first = {7, strdup("first"), 1.5};
  Item duplicate = {7, strdup("duplicate"), 2.5};
  Item separator = {8, strdup("separator"), 3.5};
  Item last = {7, strdup("last"), 4.5};
  RLEVectorAppend(&v, &first);
  RLEVectorAppend(&v, &duplicate);
  ASSERT_INT_EQ(1, free_call_count);
  RLEVectorAppend(&v, &separator);
  RLEVectorAppend(&v, &last);
  Item expected[] = {{.key = 7}, {.key = 7}, {.key = 8}, {.key = 7}};
  ASSERT_TRUE(CheckAppend(&v, expected, 4));
  Item* stored = v.base;
  ASSERT_STR_EQ("first", stored->name);
  ASSERT_PTR_EQ(first.name, stored->name);
  ASSERT_TRUE(stored->weight == 1.5);
  RLEVectorDestroy(&v);
  ASSERT_INT_EQ(4, free_call_count);
  return true;
}

// Duplicate values: Get (10%). Prepared vectors include all group boundaries.

bool GetRepeatedIntegers(void) {
  RLEVector v;
  int values[] = {1, 2, 3, 1};
  int counts[] = {2, 1, 3, 1};
  PrepareVector(&v, sizeof(int), IntCmp, NULL, values, counts, 4);
  ASSERT_TRUE(CheckGet(&v));
  DestroyPreparedVector(&v);
  return true;
}

bool GetRepeatedStrings(void) {
  RLEVector v;
  char* values[] = {"free", "uni", "free"};
  int counts[] = {2, 1, 3};
  PrepareStrings(&v, values, counts, 3);
  ASSERT_TRUE(CheckGet(&v));
  DestroyPreparedVector(&v);
  return true;
}

// Duplicate values: Remove only decrements a count (10%). No group is deleted.

bool DecrementRepeatedGroup(void) {
  RLEVector v;
  int values[] = {5, 7};
  int counts[] = {4, 3};
  PrepareVector(&v, sizeof(int), IntCmp, NULL, values, counts, 2);
  RLEVectorRemove(&v, 2);
  int first[] = {5, 5, 5, 7, 7, 7};
  ASSERT_TRUE(CheckVector(&v, first, 6));
  RLEVectorRemove(&v, 0);
  int second[] = {5, 5, 7, 7, 7};
  ASSERT_TRUE(CheckVector(&v, second, 5));
  RLEVectorRemove(&v, 4);
  int third[] = {5, 5, 7, 7};
  ASSERT_TRUE(CheckVector(&v, third, 4));
  RLEVectorRemove(&v, 0);
  int fourth[] = {5, 7, 7};
  ASSERT_TRUE(CheckVector(&v, fourth, 3));
  DestroyPreparedVector(&v);
  return true;
}

bool DecrementStrings(void) {
  RLEVector v;
  char* values[] = {"a", "b", "a"};
  int counts[] = {2, 3, 2};
  PrepareStrings(&v, values, counts, 3);
  free_call_count = 0;
  RLEVectorRemove(&v, 3);
  char* first[] = {"a", "a", "b", "b", "a", "a"};
  ASSERT_TRUE(CheckVector(&v, first, 6));
  RLEVectorRemove(&v, 0);
  RLEVectorRemove(&v, 4);
  char* second[] = {"a", "b", "b", "a"};
  ASSERT_TRUE(CheckVector(&v, second, 4));
  ASSERT_INT_EQ(0, free_call_count);
  DestroyPreparedVector(&v);
  ASSERT_INT_EQ(3, free_call_count);
  return true;
}

// Duplicate values: Remove deletes a group, without merging (10%).

bool DeleteRepeatedSeparators(void) {
  RLEVector v;
  int values[] = {1, 2, 3, 4, 5};
  int counts[] = {2, 1, 3, 1, 2};
  PrepareVector(&v, sizeof(int), IntCmp, NULL, values, counts, 5);
  RLEVectorRemove(&v, 2);
  int first[] = {1, 1, 3, 3, 3, 4, 5, 5};
  ASSERT_TRUE(CheckVector(&v, first, 8));
  RLEVectorRemove(&v, 5);
  int second[] = {1, 1, 3, 3, 3, 5, 5};
  ASSERT_TRUE(CheckVector(&v, second, 7));
  DestroyPreparedVector(&v);
  return true;
}

bool DeleteStringGroups(void) {
  RLEVector v;
  char* values[] = {"first", "a", "middle", "b", "last"};
  int counts[] = {1, 2, 1, 3, 1};
  PrepareStrings(&v, values, counts, 5);
  free_call_count = 0;
  RLEVectorRemove(&v, 3);
  char* first[] = {"first", "a", "a", "b", "b", "b", "last"};
  ASSERT_TRUE(CheckVector(&v, first, 7));
  ASSERT_INT_EQ(1, free_call_count);
  RLEVectorRemove(&v, 0);
  RLEVectorRemove(&v, 5);
  char* second[] = {"a", "a", "b", "b", "b"};
  ASSERT_TRUE(CheckVector(&v, second, 5));
  ASSERT_INT_EQ(3, free_call_count);
  DestroyPreparedVector(&v);
  ASSERT_INT_EQ(5, free_call_count);
  return true;
}

// Duplicate values: Remove with merging (10%).

bool MergeNeighbors(void) {
  RLEVector v;
  int values[] = {9, 1, 2, 1, 8};
  int counts[] = {1, 2, 1, 3, 2};
  PrepareVector(&v, sizeof(int), IntCmp, NULL, values, counts, 5);
  RLEVectorRemove(&v, 3);
  int expected[] = {9, 1, 1, 1, 1, 1, 8, 8};
  ASSERT_TRUE(CheckVector(&v, expected, 8));
  DestroyPreparedVector(&v);
  return true;
}

bool StructsMerge(void) {
  RLEVector v;
  Item values[] = {
    {7, strdup("first"), 1.5}, {8, strdup("separator"), 2.5},
    {7, strdup("right"), 3.5}, {9, strdup("tail"), 4.5}
  };
  int counts[] = {2, 1, 1, 1};
  PrepareVector(&v, sizeof(Item), ItemCmp, ItemFree, values, counts, 4);
  free_call_count = 0;
  RLEVectorRemove(&v, 2);
  ASSERT_INT_EQ(2, free_call_count);
  Item expected[] = {{.key = 7}, {.key = 7}, {.key = 7}, {.key = 9}};
  ASSERT_TRUE(CheckVector(&v, expected, 4));
  Item* stored = v.base;
  ASSERT_STR_EQ("first", stored->name);
  ASSERT_PTR_EQ(values[0].name, stored->name);
  ASSERT_TRUE(stored->weight == 1.5);
  DestroyPreparedVector(&v);
  ASSERT_INT_EQ(4, free_call_count);
  return true;
}

void UniqueAppendTests(void) {
  TEST(AppendUniqueIntegers);
  TEST(StructsUniqueValues);
}

void UniqueGetTests(void) {
  TEST(GetUniqueIntegers);
  TEST(GetUniqueCharacters);
}

void UniqueRemoveTests(void) {
  TEST(RemoveUniqueIntegers);
  TEST(RemoveUniqueStrings);
}

void DuplicateAppendTests(void) {
  TEST(AppendRepeatedIntegers);
  TEST(StructsAppendDuplicates);
}

void DuplicateGetTests(void) {
  TEST(GetRepeatedIntegers);
  TEST(GetRepeatedStrings);
}

void DecrementTests(void) {
  TEST(DecrementRepeatedGroup);
  TEST(DecrementStrings);
}

void DeleteWithoutMergingTests(void) {
  TEST(DeleteRepeatedSeparators);
  TEST(DeleteStringGroups);
}

void MergeTests(void) {
  TEST(MergeNeighbors);
  TEST(StructsMerge);
}

static double RunGroup(const char* name, int weight, void (*tests)(void)) {
  int old_passed = passed_tests;
  int old_failed = failed_tests;
  printf("===== %s (%d%%) =====\n\n", name, weight);
  tests();
  int passed = passed_tests - old_passed;
  int failed = failed_tests - old_failed;
  double score = (double)weight * passed / (passed + failed);
  printf("GROUP %s: %d/%d passed, %.2f/%d points\n\n", name, passed, passed + failed, score, weight);
  return score;
}

int main(void) {
  printf("========== DISTINCT VALUES (40%%) ==========\n\n");
  double unique_score = 0;
  unique_score += RunGroup("Unique: Append / Size", 20, UniqueAppendTests);
  unique_score += RunGroup("Unique: Get", 10, UniqueGetTests);
  unique_score += RunGroup("Unique: Remove", 10, UniqueRemoveTests);

  printf("========== DUPLICATE VALUES (60%%) ==========\n\n");
  double duplicate_score = 0;
  duplicate_score += RunGroup("Duplicates: Append / Size", 20, DuplicateAppendTests);
  duplicate_score += RunGroup("Duplicates: Get", 10, DuplicateGetTests);
  duplicate_score += RunGroup("Duplicates: Remove one repetition", 10, DecrementTests);
  duplicate_score += RunGroup("Duplicates: Delete without merging", 10, DeleteWithoutMergingTests);
  duplicate_score += RunGroup("Duplicates: Remove with merging", 10, MergeTests);

  printf("Distinct values: %.2f/40\n", unique_score);
  printf("Duplicate values: %.2f/60\n", duplicate_score);
  printf("Passed: %d\nFailed: %d\n", passed_tests, failed_tests);
  printf("Functional score (before memory penalties): %.2f/100\n", unique_score + duplicate_score);
  return failed_tests == 0 ? 0 : 1;
}
