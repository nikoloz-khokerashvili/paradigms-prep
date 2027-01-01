#include "priority_queue.h"

#include <assert.h>
#include <stdlib.h>
#include <string.h>

void PriorityQueueInit(PriorityQueue* pq, int elem_size, int capacity, CmpFn cmp_fn, FreeFn free_fn) {
  // IMPLEMENT
}

void PriorityQueueDestroy(PriorityQueue* pq) {
  // IMPLEMENT
}

int PriorityQueueNumElems(PriorityQueue* pq) {
  // IMPLEMENT
  return 0;
}

bool PriorityQueuePush(PriorityQueue* pq, void* elem) {
  // IMPLEMENT
  return false;
}

void PriorityQueuePop(PriorityQueue* pq, void* elem) {
  // IMPLEMENT
}

void PriorityQueueSetCapacity(PriorityQueue* pq, int capacity) {
  // IMPLEMENT
}
