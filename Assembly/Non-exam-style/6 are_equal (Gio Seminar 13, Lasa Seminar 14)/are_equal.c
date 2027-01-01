typedef int (*compareFn)(const void *, const void *);

static bool AreEqual(const void *a, const void *b, compareFn cmp)
{
    if (cmp(a, b) == 0)
        return true;
    else
        return false;
}
