#include "packed_vector.h"

#include <assert.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <stdbool.h>

void VectorInit(Vector* v) {
  // IMPLEMENT
}

void VectorDestroy(Vector* v) {
  // IMPLEMENT
}

void VectorInsert(Vector* v, int index, int elem_size, void* elem, FreeFn free_fn) {
  // IMPLEMENT
}

void VectorRemove(Vector* v, int index) {
  // IMPLEMENT
}

void* VectorGet(Vector* v, int index, int* elem_size) {
  // IMPLEMENT
  return NULL;
}

void VectorRotate(Vector* v, int index) {
  // IMPLEMENT
}

void VectorMap(Vector* v, MapFn map_fn, void* aux) {
  // IMPLEMENT
}
