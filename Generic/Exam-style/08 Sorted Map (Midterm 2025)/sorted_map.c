#include "sorted_map.h"

#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void SortedMapInit(SortedMap* m, int key_size, int value_size, CmpFn key_cmp_fn,
				   CmpFn value_cmp_fn, FreeFn key_free_fn, FreeFn value_free_fn) {
  // IMPLEMENT
}

void SortedMapDestroy(SortedMap* m) {
  // IMPLEMENT
}

int SortedMapSize(SortedMap* m) {
  // IMPLEMENT
  return 0;
}

void SortedMapInsert(SortedMap* m, void* key, void* value) {
  // IMPLEMENT
}

bool SortedMapPop(SortedMap* m, void* key, void* out_value) {
  // IMPLEMENT
  return false;
}

void* SortedMapGetKey(SortedMap* m, int index) {
  // IMPLEMENT
  return NULL;
}

void* SortedMapGetValue(SortedMap* m, int index) {
  // IMPLEMENT
  return NULL;
}
