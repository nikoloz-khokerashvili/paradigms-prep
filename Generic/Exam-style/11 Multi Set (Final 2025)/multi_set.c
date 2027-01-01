#include "multi_set.h"

#include <stdlib.h>
#include <string.h>

#include "vector.h"

// შეგიძლიათ აღწეროთ ახალი დამხმარე სტრუქტურები და ფუნქციები.

void MultiSetInit(MultiSet* ms, int elem_size, CmpFn cmp_fn, FreeFn free_fn) {
  // IMPLEMENT
}

void MultiSetDestroy(MultiSet* ms) {
  // IMPLEMENT
}

bool MultiSetInsert(MultiSet* ms, void* value) {
  // IMPLEMENT
  return false;
}

bool MultiSetRemove(MultiSet* ms, void* value) {
  // IMPLEMENT
  return false;
}

int MultiSetCount(MultiSet* ms, void* value) {
  // IMPLEMENT
  return 0;
}

int MultiSetSize(MultiSet* ms) {
  // IMPLEMENT
  return 0;
}
