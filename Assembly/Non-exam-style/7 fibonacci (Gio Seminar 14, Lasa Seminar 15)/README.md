The arguments start at `4(sp)`, not at `0(sp)` like in ski. The same goes for the functions you call (`fibonacci`): put their arguments at `4(sp)` too.

The first line must be:

```
fibonacci(0..10) = 0 1 1 2 3 5 8 13 21 34 55
```

Every line after it must end with `result=1`.
