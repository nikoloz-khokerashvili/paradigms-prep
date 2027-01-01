#include "circular_buffer.h"

#include <assert.h>
#include <stdlib.h>
#include <string.h>

void CircularBufferInit(CircularBuffer* cb, int elem_size, int capacity, FreeFn free_fn, CmpFn cmp_fn) {
  // IMPLEMENT
}

void CircularBufferDestroy(CircularBuffer* cb) {
  // IMPLEMENT
}

void CircularBufferPush(CircularBuffer* cb, void* value) {
  // IMPLEMENT
}

void CircularBufferPop(CircularBuffer* cb, void* value) {
  // IMPLEMENT
}

int CircularBufferCount(CircularBuffer* cb, void* value) {
  // IMPLEMENT
  return 0;
}
