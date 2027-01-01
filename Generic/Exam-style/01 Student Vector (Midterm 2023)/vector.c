#include "vector.h"

#include <assert.h>
#include <stdlib.h>
#include <string.h>

void VectorInit(Vector* v, int elem_size, FreeFn free_fn) {
  // IMPLEMENT
}

void VectorDestroy(Vector* v) {
  // IMPLEMENT
}

void VectorAppend(Vector* v, void* elem) {
  // IMPLEMENT
}

void VectorInsert(Vector* v, int index, void* elem) {
  // IMPLEMENT
}

void VectorOverwrite(Vector* v, int index, void* elem) {
  // IMPLEMENT
}

void* VectorGet(Vector* v, int index) {
  // IMPLEMENT
  return NULL;
}

void VectorRemove(Vector* v, int index, void* elem) {
  // IMPLEMENT
}

int VectorSize(Vector* v) {
  // IMPLEMENT
  return 0;
}
