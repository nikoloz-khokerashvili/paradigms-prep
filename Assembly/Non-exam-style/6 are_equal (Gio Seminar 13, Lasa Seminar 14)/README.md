The arguments start at `4(sp)`, not at `0(sp)` like in ski. The same goes for the functions you call (`cmp`): put their arguments at `4(sp)` too.

The first line must be:

```
same = AreEqual(s, t, CompareStrings) = 1
```

Every line after it must end with `result=1`.
