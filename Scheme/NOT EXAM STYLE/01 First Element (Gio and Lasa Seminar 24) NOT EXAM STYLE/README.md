> **Source:** Gio Seminar 24 (problem 1) and Lasa Seminar 24 (problem 1)
>
> **NOT EXAM STYLE: WARM-UP EXERCISE, MUCH SMALLER THAN AN EXAM TASK**

---

# სქემა: პირველი ფუნქციები

ჰენდაუთები: [29 - Introduction to Scheme](../../../handouts/29-Introduction-To-Scheme.pdf), [30 - Scheme Functions](../../../handouts/30-Scheme-Functions.pdf)

ფუნქციები დაწერეთ `basics.scm`-ში. ტესტები: `kawa tests.scm` (ან `make`).

# პირობები

1. დაწერეთ ფუნქცია რომელიც გადაცემული ლისტისთვის დააბრუნებს პირველ ელემენტს, ან "None"-ს თუ ლისტი ცარიელია
   ```scheme
   (first-elem '(1 2 3))   ; 1
   (first-elem '())        ; "None"
   ```
