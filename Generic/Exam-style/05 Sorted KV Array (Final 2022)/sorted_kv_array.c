#include "sorted_kv_array.h"

#include <assert.h>
#include <stdlib.h>
#include <string.h>

void SortedKVArrayInit(SortedKVArray* a, int key_size, int value_size,
		       CompareFn key_cmp_fn, FreeFn key_free_fn,
		       FreeFn value_free_fn) {
  // IMPLEMENT
}

void SortedKVArrayDestroy(SortedKVArray* a) {
  // IMPLEMENT
}

void SortedKVArrayAdd(SortedKVArray* a, void* key, void* value) {
  // IMPLEMENT
}

bool SortedKVArrayRemove(SortedKVArray* a, void* key) {
  // IMPLEMENT
  return false;
}

int SortedKVArraySize(SortedKVArray* a) {
  // IMPLEMENT
  return 0;
}

void* SortedKVArrayGetKey(SortedKVArray* a, int index) {
  // IMPLEMENT
  return NULL;
}

void* SortedKVArrayGetValue(SortedKVArray* a, void* key) {
  // IMPLEMENT
  return NULL;
}
