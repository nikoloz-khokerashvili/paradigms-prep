#include "hash_set.h"

#include <assert.h>
#include <stdlib.h>
#include <string.h>

#include "vector.h"

void HashSetInit(HashSet* s, int elem_size, HashFn hash_fn, CmpFn cmp_fn, FreeFn free_fn) {
  // IMPLEMENT
}

void HashSetDestroy(HashSet* s) {
  // IMPLEMENT
}

void HashSetInsert(HashSet* s, void* elem) {
  // IMPLEMENT
}

bool HashSetContains(HashSet* s, void* elem) {
  // IMPLEMENT
  return false;
}

void HashSetRemove(HashSet* s, void* elem) {
  // IMPLEMENT
}

int HashSetSize(HashSet* s) {
  // IMPLEMENT
  return 0;
}
