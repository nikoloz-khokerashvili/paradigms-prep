| # | Problem | From | Difficulty (1-10) | Why |
|---|---|---|---|---|
| 0 | ski | **FX 2025** | ■■■■□□□□□□ 4 | Same shape as 4, plus an `if` and a `short` argument. By difficulty it goes between 4 and 5 |
| 1 | struct_sum | **Midterm 2023** | ■■■□□□□□□□ 3 | No loop and no `if`, one call, a struct as a local variable |
| 2 | class_score | **FX 2023** | ■■■□□□□□□□ 3 | A loop and an `if`, but no calls |
| 3 | reverse | **Midterm 2025** | ■■■■□□□□□□ 4 | Short, the recursion is just one more call at the end |
| 4 | bus | **Midterm 2026** | ■■■■□□□□□□ 4 | A one-line function, then a loop that calls a function pointer |
| 5 | sufra | **Final 2025** | ■■■■■□□□□□ 5 | Longer pointer chains, a `short` argument |
| 6 | process | **Midterm 2024** | ■■■■■■□□□□ 6 | Two functions, both with pointer casts |
| 7 | bsearch | **Midterm 2020** | ■■■■■■□□□□ 6 | Three local variables to keep while calling another function |
| 8 | scores | **FX 2024** | ■■■■■■■□□□ 7 | A cast hidden in a macro, `short` total but `char` result |
| 9 | student_score | **Final 2020** | ■■■■■■■□□□ 7 | A very long pointer chain, an array as a local variable |
| 10 | graph | **Midterm 2022** | ■■■■■■■■□□ 8 | Recursion, a function pointer and casts together |
| 11 | processAll | **Final 2024** | ■■■■■■■■■□ 9 | The hardest casts, then recursion with a function pointer |

**Short on time?** All of these are real exam problems, so do only the newest ones (2024-2026): 0, 3, 4, 5, 6, 8, 11.

## What is in a folder

- **The C file** (`.c`): the code to translate.
- **The starter file** (`.s`): the functions to write, with the C code in comments. Replace `...` with your code.
- `README.md`: only in 0. It has the exam description and the rules (arguments on the stack, no padding in structs, saving `ra`). Use the same rules in the other folders.
- **The tests**: the starter files have no tests. In 1 and 2 the C file has the exam's tests at the bottom, so you can see the expected results there.
