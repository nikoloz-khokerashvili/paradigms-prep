> **Source:** Gio Seminar 24 (problem 7) and Lasa Seminar 24 (problem 7)
>
> **NOT EXAM STYLE: WARM-UP EXERCISE, MUCH SMALLER THAN AN EXAM TASK**

---

# სქემა: პირველი ფუნქციები

ჰენდაუთები: [29 - Introduction to Scheme](../../../handouts/29-Introduction-To-Scheme.pdf), [30 - Scheme Functions](../../../handouts/30-Scheme-Functions.pdf)

ფუნქციები დაწერეთ `basics.scm`-ში. ტესტები: `kawa tests.scm` (ან `make`).

# პირობები

7. გადმოგეცემათ 2 რიცხვი a და b და ლისტი. ამ ლისტიდან დააბრუნეთ მხოლოთ ის ელემენტები რომლებიც a-სა და b-ს შორის არიან.
   ```scheme
   (filter-range '(1 2 3 4) 2 4)   ; (2 3 4)
   (filter-range '(1 2 3 4) 4 1)   ; (1 2 3 4)
   ```
