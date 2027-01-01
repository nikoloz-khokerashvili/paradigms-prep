**From:** FX 2023, session 1 (2023/24)

---

# Priority Queue (ჯენერიკები - 50 ქულა)

თქვენი ამოცანა იმპლემენტაცია გაუკეთოთ PriorityQueue ჯენერიკ სტრუქტურას, რომელსაც უნდა ქონდეს შემდეგი ინტერფეისი:

* `void PriorityQueueInit(PriorityQueue* pq, int elem_size, int capacity, CmpFn cmp_fn, FreeFn free_fn)` : ინიციალიზაციას უკეთებს გადმოცემულ `pq` ობიექტს. `elem_size` განსაზღვრავს რიგში შესანახი ელემენტების ზომას ბაიტებში. `capacity` აღნიშნავს რიგის საწყის ზომას, ანუ მაქსიმუმ რამდენი ელემენტს შეინახავს იგი. `cmp_fn` უნდა გამოიყენოთ ელემენტების ერთმანეთთან შესადარებლად, და `free_fn` ელემენტების მეხსიერების გასათავისუფლებლად თუ იგი `NULL` -ის ტოლი არ არის.
* `void PriorityQueueDestroy(PriorityQueue* pq)` : უნდა გაათავისუფლოს რიგის და მასში შენახული ელემენტების მიერ გამოყენებული მეხსიერება.
* `int PriorityQueueNumElems(PriorityQueue* pq)` : უნდა დააბრუნოს რიგში შენახული ელემენტების რაოდენობა.
* `bool PriorityQueuePush(PriorityQueue* pq, void* elem)` : უნდა დაამატოს რიგში მოცემული ელემენტი. თუ რიგი უკვე სავსეა და გადმოცემული ელემენტი რიგში შენახულ ელემენტებს შორის ყველაზე პატარაზე ნაკლებია, მაშინ ახალი ელემენტი არ უნდა დაამატოთ რიგში, წინააღმდეგ შემთხვევაში ყველაზე პატარა ელემენტი უნდა ამოვარდეს რიგიდან რათა ადგილი განთავისუფლდეს ახალი ელემენტისთვის. უნდა დააბრუნოთ `true` თუ ახალი ელემენტი დაემატა რიგში და `false` წინააღმდეგ შემთხვევაში. **ყოველთვის იღებს მფლობელობას რიგში დასამატებელ ელემენტზე, მიუხედავად იმისა ის მართლა დაემატება თუ არა რიგში.**
* `void PriorityQueuePop(PriorityQueue* pq, void* elem)` : რიგიდან უნდა ამოვარდეს ყველაზე დიდი ელემენტი და მისი მნიშვნელობა ჩაიწეროს გადმოცემულ `elem` მისამართზე, სადაც `elem_size` ზომის მეხსიერება უკვე გამოყოფილია.
* `void PriorityQueueSetCapacity(PriorityQueue* pq, int capacity)` : უნდა შეცვალოს რიგში შესაძლო შესანახი ელემენტების მაქსიმალური რაოდენობა. თუ ახალი `capacity` რიგში ამჯერად შენახული ელემენტების რაოდენობაზე ნაკლებია, მაშინ რიგიდან უნდა ამოაგდოთ ყველაზე პატარა ელემენტები ისე რომ რიგში შენახული ელემენტების რაოდენობა გახდეს ახალი `capacity` .

გაითვალისწინეთ რომ `cmp_fn` აბრუნებს უარყოფით რიცხვს თუ გადაცემული ორი ელემენტიდან პირველი ნაკლებია მეორეზე, დადებით რიცხვს თუ პირველი მეტია მეორეზე, ხოლო ნულს ტოლობის შემთხვევაში.

საჭიროების შემთხვევაში შეგიძლიათ გამოიყენოთ სტანდარტულ ბიბლიოთეკაში არსებული qsort ფუნქცია, თუმცა მისი გამოყენების გარეშეც იგივე სირთულის არის ამოცანა. `void qsort(void* ptr, size_t count, size_t size, int (*comp)(const void*, const void*));` - იღებს ელემენტების მასივის მისამართს, ელემენტების რაოდენობას, თითოეული ელემენტის ზომას ბაიტებში, და ელემენტების შემდარებელ ფუნქციაზე მიმთითებელს.

**გარანტირებული ხართ რომ რიგში მხოლოდ განსხვავებული ელემენტები დაემატება, ანუ ელემენტების არცერთ წყვილზე ინიციალიზაციისას გადმოცემული cmp\_fn ნულს არ დააბრუნებს.**

## \<stdlib.h\>

* void\* malloc( size\_t size ); -- Allocates size bytes of uninitialized storage.
* void\* realloc( void\* ptr, size\_t new\_size ); -- Reallocates the given area of memory. It must be previously allocated by malloc(), calloc() or realloc() and not yet freed with a call to free or realloc. Otherwise, the results are undefined.
* void free( void\* ptr ); -- Deallocates the space previously allocated by malloc(), calloc(), aligned\_alloc, (since C11) or realloc().

## \<string.h\>

* void\* memcpy( void\* dest, const void\* src, size\_t count ); -- Copies count characters from the object pointed to by src to the object pointed to by dest. Both objects are interpreted as arrays of unsigned char.
* void\* memmove( void\* dest, const void\* src, size\_t count ); -- Copies count characters from the object pointed to by src to the object pointed to by dest. Both objects are interpreted as arrays of unsigned char. The objects may overlap: copying takes place as if the characters were copied to a temporary character array and then the characters were copied from the array to dest. The behavior is undefined if access occurs beyond the end of the dest array. The behavior is undefined if either dest or src is a null pointer.
* char\* strdup(const char\* str1); -- Returns a pointer to a null-terminated byte string, which is a duplicate of the string pointed to by str1. The returned pointer must be passed to free to avoid a memory leak.
* char\* strndup(const char\* str, size\_t size); -- Returns a pointer to a null-terminated byte string, which contains copies of at most size bytes from the string pointed to by str. If the null terminator is not encountered in the first size bytes, it is added to the duplicated string.
* int strcmp ( const char\* str1, const char\* str2 ); -- Compares the C string str1 to the C string str2. This function starts comparing the first character of each string. If they are equal to each other, it continues with the following pairs until the characters differ or until a terminating null-character is reached. This function performs a binary comparison of the characters. For a function that takes into account locale-specific rules, see strcoll.
* int strncmp ( const char\* str1, const char\* str2, size\_t num ); -- Compares up to num characters of the C string str1 to those of the C string str2. This function starts comparing the first character of each string. If they are equal to each other, it continues with the following pairs until the characters differ, until a terminating null-character is reached, or until num characters match in both strings, whichever happens first.

---

## Fixed tests

*This section was added by Claude. It is not part of the original text.*

Every change is marked with a comment in `tests.c`.

* `Strings`
  * **Changed:** added `free(r);` after each of the two `PriorityQueuePop` calls.
  * **Why:** after Pop the string belongs to the client, which is the test here. The test never freed the two strings and leaked 7 bytes, which looked like a mistake in your code.
