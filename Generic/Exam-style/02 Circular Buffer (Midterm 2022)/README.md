**From:** Midterm 2022 (2022/23)

---

# CircularBuffer (50)

ამოცანა დაყოფილია არ ნაწილად: **CircularBuffer** და **StudentBuffer** ჯენერიკ მონაცემთა სტრუქტურების იმპლემენტაციად. CircularBuffer შეფასდება 80%-ით ხოლო StudentBuffer 20%-ით. StudentBuffer უმეტესწილად ეყრდნობა CircularBuffer-ს, თქვენ მხოლოდ ორი ფუნქციის იმპლემენტაცია მოგეთხოვებათ მისთვის. მათი ინტერფეისების აღწერა იხილეთ ქვემოთ.

## CircularBuffer

* void CircularBufferInit(CircularBuffer\* cb, int elem\_size, int capacity, FreeFn free\_fn, CmpFn cmp\_fn); - ინიციალიზაცია უნდა გაუკეთოს გადმოცემულ CircularBuffer ტიპის ობიექტს. არგუმენტებად იღებს ელემენტების ზომას, მოცულობას ანუ რამდენ ელემენტს იტევს, ელემენტების გამათავისუფლებელ და შემდარებელ ფუნქციებს.
* void CircularBufferDestroy(CircularBuffer\* cb); - უნდა გაათავისუფლოს გადმოცემული ბუფერის მიერ გამოყენებული მეხსიერება.
* void CircularBufferPush(CircularBuffer\* cb, void\* value); - ბუფერში ბოლოდან უნდა დაამატოს ახალი ელემენტი. დამატებულ ელემენტზე მფლობელობა უნდა აიღოს ბუფერმა. **თუ ბუფერი უკვე სავსეა, მაშინ ახალი ელემენტი ბუფერის პირველ ელემენტს უნდა გადაეწეროს თავზე. დეტალური ახსნა იხილეთ ქვემოთ.**
* void CircularBufferPop(CircularBuffer\* cb, void\* value); - ბუფერიდან უნდა ამოაგდოს პირველი ელემენტი და მისი მნიშვნელობა დააკოპიროს გადმოცემულ value მისამართზე. ამოგდებულ მნიშვნელობაზე მფლობელობას გადასცემს კლიენტს.
* int CircularBufferCount(CircularBuffer\* cb, void\* value); - უნდა დაითვალოს რამდენჯერ გვხვდება გადმოცემული მნიშვნელობის ელემენტი ბუფერში.

ბუფერში ახალი ელემენტის დამატებისას თუ ბუფერი უკვე სავსეა მაშინ ბუფერის პირველი ელემენტი ნაცვლდება ახალი მნიშვნელობით, ხოლო მეორე ელემენტი უნდა ჩაითვალოს ბუფერის პირველ ელემენტად. მაგალითად, თუ 3 ელემენტიანი ბუფერი სავსეა და პირველი პოზიციიდან დაწყებული მასში წერია 1, 2, 3 მაშინ მასში კიდევ ერთი ელემენტის დამატებით (push) ბუფერში უნდა ინახებოდეს 4, 2, 3. ხოლო ამის შემდეგ თუ შევასრულებთ Pop ოპერაციას უკან უნდა დაგვიბრუნდეს 2 და კიდევ ერთი Pop-ის შემთხვევაში 3.

## StudentBuffer

StudentBuffer-ს აქვს CircularBuffer-ის ანალოგიური ფუნქციები, რომლებიც მორგებულია Student ტიპის ობიექტების დამუშავებაზე. თქვენ გევალებათ მხოლოდ შემდეგი ორი ფუნქციის იმპლემენტაცია:

* void FreeStudent(void\* ptr); - უნდა გაათავისუფლოს გადმოცემულ მისამართზე შენახული სტუდენტის მიერ გამოყენებული მეხსიერება.
* int CmpStudent(void\* a, void\* b); - უნდა შეადაროს გადმოცემულ ორ მისამართზე არსებული სტუდენტების ობიექტები. შედარებისას უნდა გაითვალისწინოთ სტუდენტის როგორც სახელი ასევე მისი gpa. თუ ორი სტუდენტის ობიექტი ტოლია უნდა დააბრუნოთ 0, უარყოფითი რიცხვი თუ პირველი ნაკლებია მეორეზე და წინააღმდეგ შემთხვევაში დადებითი რიცხვი.

**student\_buffer.h ფაილის ცვლილების უფლება არ გაქვთ.**

**მეხსიერების არასწორად გამოყენების შემთხვევაში დაკარგავთ ტესტისთვის განკუთვნილი ქულის 15%-ს.**

**ნაკლები შეცდომები რომ დაუშვათ და კოდიც უფრო პატარა გამოგივიდეთ, გირჩევთ რომ მისამართების დათვლისთვის მაკროები (define) გამოიყენოთ.**

## ტესტირება

ნაშრომის დასაკომპილირებლად ტერმინალში გაუშვით: `gcc *.c` ხოლო ტესტებზე შესამოწმებლად: `a.exe`

## \<stdlib.h\>

* void\* malloc( size\_t size ); -- Allocates size bytes of uninitialized storage.
* void \*realloc( void \*ptr, size\_t new\_size ); -- Reallocates the given area of memory. It must be previously allocated by malloc(), calloc() or realloc() and not yet freed with a call to free or realloc. Otherwise, the results are undefined.
* void free( void\* ptr ); -- Deallocates the space previously allocated by malloc(), calloc(), aligned\_alloc, (since C11) or realloc().

## \<string.h\>

* void\* memcpy( void \*dest, const void \*src, size\_t count ); -- Copies count characters from the object pointed to by src to the object pointed to by dest. Both objects are interpreted as arrays of unsigned char.
* void\* memmove( void\* dest, const void\* src, size\_t count ); -- Copies count characters from the object pointed to by src to the object pointed to by dest. Both objects are interpreted as arrays of unsigned char. The objects may overlap: copying takes place as if the characters were copied to a temporary character array and then the characters were copied from the array to dest. The behavior is undefined if access occurs beyond the end of the dest array. The behavior is undefined if either dest or src is a null pointer.
* char \* strdup(const char \*str1); -- Returns a pointer to a null-terminated byte string, which is a duplicate of the string pointed to by str1. The returned pointer must be passed to free to avoid a memory leak.
* char \*strndup(const char \*str, size\_t size); -- Returns a pointer to a null-terminated byte string, which contains copies of at most size bytes from the string pointed to by str. If the null terminator is not encountered in the first size bytes, it is added to the duplicated string.
* int strcmp ( const char \* str1, const char \* str2 ); -- Compares the C string str1 to the C string str2. This function starts comparing the first character of each string. If they are equal to each other, it continues with the following pairs until the characters differ or until a terminating null-character is reached. This function performs a binary comparison of the characters. For a function that takes into account locale-specific rules, see strcoll.
* int strncmp ( const char \* str1, const char \* str2, size\_t num ); -- Compares up to num characters of the C string str1 to those of the C string str2. This function starts comparing the first character of each string. If they are equal to each other, it continues with the following pairs until the characters differ, until a terminating null-character is reached, or until num characters match in both strings, whichever happens first.

---

## Fixed tests

*This section was added by Claude. It is not part of the original text.*

Every change is marked with a comment in `tests.c`.

* `CountStudents`
  * **Changed:** added `free(w.name);`.
  * **Why:** the student `w` is never pushed into the buffer, so its name belongs to the test. The test never freed it and leaked 8 bytes, which looked like a mistake in your code.
