> **Source:** Gio Seminar 24 (problem 6) and Lasa Seminar 24 (problem 6)
>
> **NOT EXAM STYLE: WARM-UP EXERCISE, MUCH SMALLER THAN AN EXAM TASK**

---

# სქემა: პირველი ფუნქციები

ჰენდაუთები: [29 - Introduction to Scheme](../../../handouts/29-Introduction-To-Scheme.pdf), [30 - Scheme Functions](../../../handouts/30-Scheme-Functions.pdf)

ფუნქციები დაწერეთ `basics.scm`-ში. ტესტები: `kawa tests.scm` (ან `make`).

# პირობები

6. გადმოგეცემათ ლისტი და რიცხვი k.იპოვეთ k-ური ელემენტი ლისტში ინდექსების ათვლა იწყება 0-დან, თუ ამ ინდექსის ელემენტი არ არსებობს დააბრუნეთ "None"
   ```scheme
   (k-th-element '(1 2 3) 2)   ; 3
   (k-th-element '(1 2 3) 3)   ; "None"
   ```
