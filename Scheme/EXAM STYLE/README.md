| # | Problem | From | Difficulty (1-10) | Why |
|---|---|---|---|---|
| 01 | Max Divisible by 3 | Gio and Lasa Seminar 25 | ■■■□□□□□□□ 3 | Already split into small functions |
| 02 | Generate Powers | Gio and Lasa Seminar 25 | ■■■□□□□□□□ 3 | Already split into small functions |
| 03 | Max Skip Sum | **FX 2024** | ■■■■□□□□□□ 4 | Short, almost no special cases |
| 04 | Num Occurrences | **Final 2022** | ■■■■□□□□□□ 4 | Compares every element with the whole list |
| 05 | Multiply Elements | Gio and Lasa Seminar 26 | ■■■■□□□□□□ 4 | One element becomes several |
| 06 | Perimeter | **Final 2025** | ■■■■□□□□□□ 4 | Two functions, any number of dimensions |
| 07 | Narcissistic Number | Gio and Lasa Seminar 26 | ■■■■■□□□□□ 5 | Four small functions that work together |
| 08 | Shuffle | **FX 2023** | ■■■■■□□□□□ 5 | Strict rules for the full 100% |
| 09 | Frequency | Gio and Lasa Seminar 26 | ■■■■■□□□□□ 5 | Repeated elements, the answer is a list of lists |
| 10 | Partition | Gio and Lasa Seminar 27 | ■■■■■■□□□□ 6 | Two results at the same time |
| 11 | Pascal Triangle | Gio Seminar 29 (old exam) | ■■■■■■□□□□ 6 | Each row depends on the row before it |
| 12 | Permutation Check | Gio and Lasa Seminar 27 | ■■■■■■□□□□ 6 | Two lists at once, repeated elements |
| 13 | Intersect | **Final 2020** | ■■■■■■□□□□ 6 | Two lists at once, the number of copies matters |
| 14 | Run-Length Encoding | **FX 2025** | ■■■■■■■□□□ 7 | Finding where groups end, `loop` is forbidden |
| 15 | Closest Leaf | Gio and Lasa Seminar 28 (2019 exams) | ■■■■■■■□□□ 7 | First tree problem |
| 16 | Contains Ancestry | **Final 2024** | ■■■■■■■■□□ 8 | A tree and a list together, other tree format than 15 |
| 17 | K-Size Subsets | Gio and Lasa Seminar 26 | ■■■■■■■■□□ 8 | Hard to see where to start |
| 18 | Max Decreasing Subsegment | Gio and Lasa Seminar 28 (2019 exams) | ■■■■■■■■□□ 8 | Many parts, plus a rule for ties |
| 19 | Unique Sums | Gio and Lasa Seminar 28 (2019 exams) | ■■■■■■■■■□ 9 | Like 17, but it also has to be fast |
| 20 | Path in Graph | Gio and Lasa Seminar 27 | ■■■■■■■■■■ 10 | A graph, a simple solution can run forever |

**Short on time?** Do only the real exam problems: 03, 04, 06, 08, 11, 13, 14, 15, 16, 18, 19.

## What is in a folder

- `README.md`: the description, with the exam or seminar at the top.
- **The starter file** (`.scm`): the functions to write. Replace `'todo` (or `0` in Perimeter) with your code.
- **The tests**: if there is a `tests.scm`, run `kawa tests.scm`. In 03, 06, 08, 13, 14 and 16 the tests are at the bottom of the starter file, so run that file, for example `kawa rle.scm`. 16 also has `more_tests.scm`.
- `tests_lasa.scm`: Lasa's tests for the same problem. In 09 they expect one exact order, so a correct solution can fail them.
