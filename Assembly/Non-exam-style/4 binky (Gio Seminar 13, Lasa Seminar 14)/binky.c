struct fraction {
    int numerator;
    int denominator;
};

static void Binky(struct fraction param)
{
    struct fraction local;
    local.denominator = 1;
    param.denominator = 2;
}
