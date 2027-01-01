The arguments start at `4(sp)`, not at `0(sp)` like in ski. The same goes for the functions you call (`pixar`): put their arguments at `4(sp)` too.

The first 3 lines must be:

```
pixar got: syndrome->violet = 7, frozone = ice + 6 bytes
jackjack.dash[0] = 400, jackjack.violet = 1
theincredibles returned team + 160 bytes
```

Every line after them must end with `result=1`.
