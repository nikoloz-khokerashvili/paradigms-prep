all: chan queue

chan: chan.c chan.h tests.c myQueue/myQueue.c myQueue/myQueue.h
	gcc -o chan chan.c myQueue/myQueue.c tests.c -lpthread

queue: myQueue/myQueue.c myQueue/myQueue.h myQueue/tests.c
	gcc -o queue myQueue/myQueue.c myQueue/tests.c

clean:
	rm -f chan queue

.PHONY: all clean
