**From:** Midterm 2023

---

# StudentVector (generics)

The problem has two parts: the generic structure Vector, and StudentVector, which uses Vector to store students. The descriptions of both are below.

## Vector

Implement the generic structure Vector, which stores elements of any one type. The fields of the structure are not given: add the ones you need in `vector.h`, and write the methods in `vector.c`.

* `void VectorInit(Vector* v, int elem_size, FreeFn free_fn)` - must initialize an empty vector. `elem_size` is the size of one element in bytes. `free_fn` frees the memory used by an element. It is `NULL` if the elements have nothing to free.
* `void VectorDestroy(Vector* v)` - must free all the memory used by the vector and by the elements that are still inside.
* `void VectorAppend(Vector* v, void* elem)` - must add the element at the end. **Takes ownership of the element.**
* `void VectorInsert(Vector* v, int index, void* elem)` - must add the element at the given index. The element that was at this index, and all the elements to the right of it, move one position to the right. **Takes ownership of the element.**
* `void VectorOverwrite(Vector* v, int index, void* elem)` - must replace the element at the given index with the new one. The memory of the old element must be freed. The size does not change. **Takes ownership of the new element.**
* `void* VectorGet(Vector* v, int index)` - must return the address of the element at the given index. **Does not give ownership to the client.**
* `void VectorRemove(Vector* v, int index, void* elem)` - must remove the element at the given index. All the elements to the right of it move one position to the left. If `elem` is not `NULL`, the removed element must be copied to this address, and its ownership goes to the client. If `elem` is `NULL`, the memory of the removed element must be freed.
* `int VectorSize(Vector* v)` - must return the number of elements in the vector.

**The elements must be next to each other in memory:** the element at index `i + 1` starts right where the element at index `i` ends. The tests check this.

## StudentVector

`StudentVector` is another name for `Vector`, and its elements are of type `Student`:

```c
typedef struct {
  int year;
  char* name; // dynamically allocated
} Student;
```

Implement the methods in `students.c` with the help of your Vector. All the methods except the last one do the same as the Vector method with the same name.

* `void StudentVectorInit(StudentVector* v)`
* `void StudentVectorDestroy(StudentVector* v)`
* `void StudentVectorAppend(StudentVector* v, Student* elem)`
* `void StudentVectorInsert(StudentVector* v, int index, Student* elem)`
* `void StudentVectorOverwrite(StudentVector* v, int index, Student* elem)`
* `Student* StudentVectorGet(StudentVector* v, int index)`
* `void StudentVectorRemove(StudentVector* v, int index, Student* elem)`
* `int StudentVectorSize(StudentVector* v)`
* `StudentVector StudentVectorCloneRange(StudentVector* v, int start, int end)` - must return a new vector with copies of the students from index `start` to index `end`, **both included**. The given vector does not change. The new vector must keep working even after the given one is destroyed, and each of them is destroyed separately.

For example, if the vector holds the students `0 1 2 3 4 5 6 7 8 9`, then `StudentVectorCloneRange(&v, 3, 7)` returns a vector with the students `3 4 5 6 7`.

You are not allowed to change the file `students.h`.

You are guaranteed that all the indexes are correct.

**Use memory correctly: your program must use only the memory that was allocated for it, and it must free everything before it ends.**

## Testing

To compile, run `gcc *.c` in the terminal. To run the tests: `./a.out` (`a.exe` on Windows).

One case is not tested: `VectorRemove` with an `elem` that is not `NULL`, when the element has something to free. The files do not show what the exam wanted there, so the rule above is only the most logical reading.

## You may need these functions

### `<stdlib.h>`

* `void* malloc(size_t size);` -- allocates `size` bytes of memory.
* `void* realloc(void* ptr, size_t new_size);` -- changes the size of a block that came from `malloc` or `realloc`. The block can move to another address.
* `void free(void* ptr);` -- frees a block that came from `malloc` or `realloc`.

### `<string.h>`

* `void* memcpy(void* dest, const void* src, size_t count);` -- copies `count` bytes from `src` to `dest`. The two areas must not overlap.
* `void* memmove(void* dest, const void* src, size_t count);` -- copies `count` bytes from `src` to `dest`. The two areas can overlap.
* `char* strdup(const char* str);` -- returns a copy of the string. The copy is dynamically allocated, so it must be freed.

## Fixed tests

Every change is marked with a comment in `tests.c`.

* `InsertInTheMiddle`
  * **Changed:** the last loop was `for (int i = 5; i < 5; i++)`. Now it goes up to 10.
  * **Why:** the loop never ran, so nobody checked the elements to the right of the new one. A wrong `VectorInsert` could pass.
* `StringsOverwriteRemove` (new test)
  * **Changed:** added a test that overwrites and removes strings and counts how many times `free_fn` is called.
  * **Why:** `VectorOverwrite` and `VectorRemove` were checked only with integers, so a solution that forgets to free the old element could pass.
* `StudentsInsertOverwriteRemove` (new test)
  * **Changed:** added a test for `StudentVectorInsert`, `StudentVectorOverwrite` and `StudentVectorRemove`.
  * **Why:** no test called these three methods, so they could stay empty.

---

*The original exam text was not in the files, so this description is based on the code and the tests.*

*Generated by Claude*
