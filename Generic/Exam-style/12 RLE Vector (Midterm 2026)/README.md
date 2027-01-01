**From:** Midterm 2026

---

# RLEVector (generics)

Your task is to implement the generic structure RLEVector. It is a vector that stores equal neighbours only once: one value and how many times it repeats (run-length encoding). Equal elements that stand next to each other form one **group**.

For example, after appending the integers `1 1 2 1 3 3 4`, the structure must look like this:

```
base:      1  2  1  3  4      one representative of each group
counts:    2  1  1  2  1      how many times each group repeats
log_len:   5                  number of groups
size:      7                  number of elements, with repetitions
```

Two neighbouring groups are never equal. The same value can appear in two different groups if there is something else between them, like `1` above.

## Rules for the structure

**You are not allowed to change the file `rle_vector.h`.** Write your code only in `rle_vector.c`.

**The tests read and fill the fields of the structure directly, so you must use them exactly like this:**

* `void* base` - the values of the groups. Only one representative of each group, `elem_size` bytes each, one right after another, starting from index 0.
* `int* counts` - the number of repetitions of each group. `counts[i]` belongs to the i-th value in `base`.
* `int alloc_len` - the capacity of both arrays, in groups.
* `int log_len` - the number of groups.
* `int size` - the number of elements, with repetitions.
* `int elem_size`, `CmpFn cmp_fn`, `FreeFn free_fn` - what the client passed to `RLEVectorInit`.

**In the tests for `RLEVectorGet` and `RLEVectorRemove`, the tester builds the vector and your `RLEVectorInit` and `RLEVectorAppend` are never called.** So these two functions can rely only on the fields above.

## Methods

* `void RLEVectorInit(RLEVector* v, int elem_size, CmpFn cmp_fn, FreeFn free_fn)` - must initialize an empty vector. The initial capacity is up to you. `elem_size > 0`, `cmp_fn` is not `NULL`, `free_fn` can be `NULL`.
* `void RLEVectorDestroy(RLEVector* v)` - must free the memory used by the vector. `free_fn` must be called once for each remaining group.
* `int RLEVectorSize(RLEVector* v)` - must return the number of elements with repetitions, and not the number of groups.
* `void RLEVectorAppend(RLEVector* v, void* elem)` - must add an element at the end. **It always takes ownership of the element's resources.** If the element is equal to the last group, the counter of that group must grow and the new value must be freed (the value that is already stored stays). In this case the capacity must not change. Otherwise `elem_size` bytes must be copied into a new group. If there is no space for a new group, you must allocate enough memory. The client never passes an element that is inside the vector, or a resource that the vector already owns.
* `void* RLEVectorGet(RLEVector* v, int index)` - must return the address of the element at the given index. `index` counts repetitions: `0 <= index < RLEVectorSize(v)`. For all indexes of one group the same address must be returned. **It does not give ownership to the client.** The client must not change the returned value. The address can change after Append or Remove.
* `void RLEVectorRemove(RLEVector* v, int index)` - must remove only one repetition of the element at the given index. You are guaranteed that `0 <= index < RLEVectorSize(v)`.
  * If the counter of the group becomes zero, its value must be freed and the group must be deleted.
  * If the groups on the left and on the right of the deleted group turn out to be equal, they must be merged into one: their counters are added, the value of the **left** group stays and the value of the right one is freed.
  * It does not give ownership to the client. You are not required to shrink the arrays.

`cmp_fn` returns a negative number if the first element is less than the second, a positive number if it is greater, and zero if they are equal. `free_fn` frees the memory used by the element, but not the address that it gets as an argument.

Example of merging:

```
before:             base: 9 1 2 1 8     counts: 1 2 1 3 2
RLEVectorRemove(&v, 3)
after:              base: 9 1 8         counts: 1 5 2
```

## Grading

The tests give a score out of 100:

**40% - all neighbours are different:**

* 20% - Append and Size
* 10% - Get
* 10% - Remove

**60% - there are repetitions:**

* 20% - Append and Size
* 10% - Get
* 10% - Remove, when only a counter goes down
* 10% - Remove, when a group is deleted but nothing is merged
* 10% - Remove with merging

Points are also taken away for using memory incorrectly: your program must use only the memory that was allocated for it, and it must free everything before it ends.

## Testing

To compile, run `gcc *.c` in the terminal. To run the tests: `./a.out` (`a.exe` on Windows). At the end the tests print your score.

## You may need these functions

### `<stdlib.h>`

* `void* malloc(size_t size);` -- allocates `size` bytes of memory.
* `void* realloc(void* ptr, size_t new_size);` -- changes the size of a block that came from `malloc` or `realloc`. The block can move to another address.
* `void free(void* ptr);` -- frees a block that came from `malloc` or `realloc`.

### `<string.h>`

* `void* memcpy(void* dest, const void* src, size_t count);` -- copies `count` bytes from `src` to `dest`. The two areas must not overlap.
* `void* memmove(void* dest, const void* src, size_t count);` -- copies `count` bytes from `src` to `dest`. The two areas can overlap.

---

*The original exam text was not in the files, so this description is based on the header comments and the tests.*

*Generated by Claude*
