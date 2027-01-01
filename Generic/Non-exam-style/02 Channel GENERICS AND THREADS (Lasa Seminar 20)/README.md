**From:** Lasa Seminar 20

---

# Channel (generics + THREADS)

> **This is also a THREADS problem.** Part 1 (Queue) is pure generics. Part 2 (Channel) needs semaphores and a mutex. If you are practising only generics, do only Part 1.

Your task is to implement a generic channel. A channel is a pipe between threads: one thread sends a value into it, and another thread receives it. A channel can carry values of any one type, and inside it there is a generic Queue.

The fields of the structures are not given. Add the ones you need in `myQueue/myQueue.h` and `chan.h`. You can add helper structures too. Write the methods in `myQueue/myQueue.c` and `chan.c`.

## Part 1: Queue (generics)

Queue is a first in, first out (FIFO) queue without a size limit.

* `void queueInit(Queue *queue, int elemSize)` - must initialize an empty queue. `elemSize` is the size of one element in bytes.
* `void enQueue(Queue *queue, void *elem)` - must copy the given element to the end of the queue.
* `void deQueue(Queue *queue, void *elem)` - must remove the first element of the queue and copy it to the address `elem`, where `elemSize` bytes are already allocated. You are guaranteed that the queue is not empty.
* `void queueDestroy(Queue *queue)` - must free all the memory used by the queue. There can still be elements inside.

The queue has no `free_fn`. If the elements are pointers, the client frees the memory they point to.

## Part 2: Channel (THREADS)

* `void chanInit(chan_t *chan, int elemSize, int buffer_size)` - must initialize the channel. `elemSize` is the size of one value in bytes. `buffer_size` is the number of values that can wait inside the channel. If it is 0, the channel is **unbuffered**.
* `void chanSend(chan_t *chan, void *elem)` - sends a value into the channel. The value must be copied.
  * If the channel is buffered and the buffer is full, the thread must wait until another thread receives something.
  * If the channel is unbuffered, the thread must wait until another thread comes to receive a value.
* `void chanRecv(chan_t *chan, void *elem)` - receives the value that was sent first and writes it to the address `elem`. If the channel is empty, the thread must wait until another thread sends a value.
* `void chanDestroy(chan_t *chan)` - must free all the memory and the other resources used by the channel. You are guaranteed that no thread is using the channel any more.

Several threads can use the same channel at the same time.

Waiting threads must sleep. Do not use busy waiting (a loop that checks a condition again and again).

Do not use global variables.

## Testing

Run `make` in the terminal. It compiles two programs:

* `./queue` - the tests for Part 1 (`myQueue/tests.c`, written by Claude)
* `./chan` - Lasa's tests for Part 2 (`tests.c`)

`make queue` compiles only Part 1, so you can start with it.

The tests for Part 2 need Linux or WSL. They take about 14 seconds, because some threads sleep on purpose. If everything is correct, the last line is `Test Complete`. If a received value is wrong, or if `chanSend` does not wait when it must, `Failed` is printed and the program stops. If the program never ends, some thread is waiting forever.

## You may need these functions

### `<semaphore.h>`

* `int sem_init(sem_t *sem, int pshared, unsigned int value);` -- initializes a semaphore with the given value. `pshared` is 0 for threads of one process.
* `int sem_wait(sem_t *sem);` -- decreases the semaphore by 1. If it is 0, waits until it becomes greater than 0.
* `int sem_post(sem_t *sem);` -- increases the semaphore by 1. If a thread is waiting on it, that thread can continue.
* `int sem_destroy(sem_t *sem);` -- destroys the semaphore.

### `<pthread.h>`

* `int pthread_mutex_init(pthread_mutex_t *mutex, const pthread_mutexattr_t *attr);` -- initializes a mutex. `attr` can be `NULL`.
* `int pthread_mutex_lock(pthread_mutex_t *mutex);` -- locks the mutex. If another thread has locked it, waits until it is free.
* `int pthread_mutex_unlock(pthread_mutex_t *mutex);` -- unlocks the mutex.
* `int pthread_mutex_destroy(pthread_mutex_t *mutex);` -- destroys the mutex.

## Fixed tests

Every change is marked with a comment in `tests.c`.

* `testStruct`
  * **Changed:** it is switched on again in `main`.
  * **Why:** it was commented out, because the two tests inside it were broken (see below). Without it, a channel that copies only a part of a big value could pass.
* `testStructUnbuffered`
  * **Changed:** it uses the functions that send and receive a struct, and the buffer size is 0 instead of 1. The structs are compared with `memcmp` instead of `strcmp`.
  * **Why:** the two threads sent a string through a channel made for a bigger struct, so the program read memory that did not belong to it. `strcmp` stops at the first zero byte, so it compared almost nothing.
* `testStructBuffered`
  * **Changed:** `testSem` is read after `chanRecv`, and not before. A line that copied a struct before it was initialized is gone. The structs are compared with `memcmp`.
  * **Why:** the test read `testSem` while the other thread could still be filling it, so the result depended on luck.
* `Unbuffered send waits` and `Full buffer send waits` (new tests)
  * **Changed:** added a test where nobody receives for 1 second. In this time exactly `buffer_size` calls of `chanSend` can return.
  * **Why:** no test checked that `chanSend` really waits, so a channel that never waits could pass.

---

*There was no description in the seminar files, so this one is based on the comments in `chan.h`, the code and the tests.*

*Generated by Claude*
