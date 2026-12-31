> **Source:** Gio Seminar 27 (problem 4) and Lasa Seminar 27 (problem 4)

---

# სქემა: let

ჰენდაუთი: [30 - Scheme Functions](../../../handouts/30-Scheme-Functions.pdf) (`let`: გვ. 7-9, `partition`: გვ. 10)

ფუნქციები დაწერეთ `let.scm`-ში. ტესტები: `kawa tests.scm`.

# პირობები

4. შემოდის რიცხვების ლისტი და ერთი რიცხვი n. უნდა დააბრუნოთ 2 ლისტი, პირველში უნდა ეწეროს ყველა ელემენტი საწყისი ლისტიდან რომელიც ნაკლებია n-ზე, მეორეში ყველა დანარჩენი.
   ```scheme
   (partition 5 '(6 3 2 7 8 4 1 10 2 9 8))   ; ((3 2 4 1 2) (6 7 8 10 9 8))
   ```
