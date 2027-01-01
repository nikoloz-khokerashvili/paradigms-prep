#include <stdbool.h>

typedef struct {
  // to be completed
} sortedset;

void SetNew(sortedset *set, int elemSize,
            int (*cmpfn)(const void *, const void *));
bool SetAdd(sortedset *set, const void *elemPtr);
void *SetSearch(sortedset *set, const void *elemPtr);

// Frees the set's memory. Not in the handout, but tests.c calls it.
void SetDispose(sortedset *set);
