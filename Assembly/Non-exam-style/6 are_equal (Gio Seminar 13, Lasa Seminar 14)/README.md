The arguments start at `4(sp)`, not at `0(sp)` like in ski. The same goes for the functions you call (`cmp`): put their arguments at `4(sp)` too.

Correct output:

```
same = AreEqual(s, t, CompareStrings) = 1
```

Only two equal strings are tested.
