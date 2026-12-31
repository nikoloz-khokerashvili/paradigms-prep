> **Source:** Gio Seminar 25 (problem 4) and Lasa Seminar 25 (problem 4)

---

# სქემა: მაგალითები

ჰენდაუთები: [30 - Scheme Functions](../../../handouts/30-Scheme-Functions.pdf), [31 - Functions As Data](../../../handouts/31-Functions-As-Data.pdf)

ფუნქციები დაწერეთ `examples.scm`-ში. ტესტები: `kawa tests.scm`.

# პირობები

4. გადმოგეცემათ a და k დააგენერირეთ ლისტი რომელშიც a-ს ყველა ხარისხია 1-დან k-ს ჩათვლით
   ```scheme
   (generate_powers 2 4)   ; (2 4 8 16)
   ```
   1. გადმოგეცემათ k დააგენერირეთ ლისტი 1-დან k-ს ჩათვლით რიცხვებით
      ```scheme
      (range 5)   ; (1 2 3 4 5)
      (range 0)   ; ()
      ```
   2. გადმოგეცემათ n დააბრუნეთ a ხარისხად n
      ```scheme
      (pow 2 5)   ; 32
      (pow 7 0)   ; 1
      ```
