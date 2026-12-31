> **Source:** FX 2025

---

*Copied from the photo `IMG_5421.PNG`. The right edge of the page is cut off in the photo, so Claude filled in the ends of the first two sentences.*

# Run-Length Encoding (სქემა - 50 ქულა)

თქვენი ამოცანაა იმპლემენტაცია გაუკეთოთ `encode` ფუნქციას, რომელიც ასრულებს Run-Length Encoding-ს.

`encode` ფუნქციამ უნდა შეკუმშოს გადმოცემული სია ისე, რომ ზედიზედ მოთავსებული ერთნაირი ელემენტები ჩანაცვლდეს სიით `(რაოდენობა ელემენტი)` .

მაგალითად:

* `(encode '(a a a b b c a a))  => ((3 a) (2 b) (1 c) (2 a))`
* `(encode '(1 1 1 1 2 2 3))  => ((4 1) (2 2) (1 3))`
* `(encode '(x)) => ((1 x))`
* `(encode '()) => ()`

შეგიძლიათ გამოიყენოთ სტანდარტულ ბიბლიოთეკაში ჩაშენებული ფუნქციები:

* `(equal? '(1 2) '(1 2)) => #t`

## შეფასება

**გეკრძალებათ `loop`-ის გამოყენება.**

## ტესტირება

ტერმინალში გაუშვით შემდეგი ბრძანება: **kawa rle.scm**
