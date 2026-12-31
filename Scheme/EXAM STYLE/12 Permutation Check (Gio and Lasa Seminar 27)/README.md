> **Source:** Gio Seminar 27 (problem 5) and Lasa Seminar 27 (problem 5)

---

# სქემა: let

ჰენდაუთი: [30 - Scheme Functions](../../../handouts/30-Scheme-Functions.pdf) (`let`: გვ. 7-9, `partition`: გვ. 10)

ფუნქციები დაწერეთ `let.scm`-ში. ტესტები: `kawa tests.scm`.

# პირობები

5. შემოდის ორი ლისტი, თქვენი მიზანია შეამოწმოთ არის თუ არა მეორე ლისტი, პირველის რაღაც პერმუტაცია. (სასურველია ეს ამოცანა ამოხსნათ სორტირების გარეშე)
   ```scheme
   (permutation? '(1 3 4 5) '(5 3 1 4))   ; #t
   (permutation? '(1 1) '(1 2))           ; #f
   ```
