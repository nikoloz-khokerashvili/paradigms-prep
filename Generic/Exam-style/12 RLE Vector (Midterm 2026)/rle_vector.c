#include "rle_vector.h"

#include <assert.h>
#include <stdlib.h>
#include <string.h>

void RLEVectorInit(RLEVector* v, int elem_size, CmpFn cmp_fn, FreeFn free_fn) {
  // IMPLEMENT
}

void RLEVectorDestroy(RLEVector* v) {
  // IMPLEMENT
}

int RLEVectorSize(RLEVector* v) {
  // IMPLEMENT
  return 0;
}

void RLEVectorAppend(RLEVector* v, void* elem) {
  // IMPLEMENT
}

void* RLEVectorGet(RLEVector* v, int index) {
  // IMPLEMENT
  return NULL;
}

void RLEVectorRemove(RLEVector* v, int index) {
  // IMPLEMENT
}
