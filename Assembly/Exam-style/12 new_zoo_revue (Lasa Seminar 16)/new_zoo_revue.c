struct human {
    int doug;
    short emmyjo[2];
};

struct other {
    char *freddie;
    struct human charlie;
    struct human *henrietta;
};

static struct human **AskingQuestions(struct human *heroes);
static struct human **BeginCalm(short *conformity, struct other *gooddeeds)
{
    conformity[*conformity] = 0;                                                // Line 1
    gooddeeds += ((struct human *) (gooddeeds->henrietta[0].emmyjo))->doug;     // Line 2
    return AskingQuestions((struct human *) &gooddeeds);                        // Line 3
}


struct human **AskingQuestions(struct human *heroes) {
    int a, b, c;
    b = (short)c;
    if (heroes->doug == 0)
    {
        a += 8;
    }

    return &heroes;
}
