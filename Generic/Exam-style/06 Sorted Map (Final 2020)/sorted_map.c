#include "sorted_map.h"

#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void SortedMapInit(SortedMap* m, int key_size, int value_size, CmpFn key_cmp_fn,
		   FreeFn key_free_fn, FreeFn value_free_fn) {
  // IMPLEMENT
}

void SortedMapDestroy(SortedMap* m) {
  // IMPLEMENT
}

void SortedMapInsert(SortedMap* m, void* key, void* value) {
  // IMPLEMENT
}

void* SortedMapGet(SortedMap* m, int index) {
  // IMPLEMENT
  return NULL;
}

bool SortedMapPop(SortedMap* m, void* key, void* out_value) {
  // IMPLEMENT
  return false;
}

int SortedMapSize(SortedMap* m) {
  // IMPLEMENT
  return 0;
}
