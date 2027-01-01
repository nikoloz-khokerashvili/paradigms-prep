struct binky {
    int a;
    char b, c, d, e;
    short f;
};

int main(void) {
    // 1
    {
        int i;

        i = 6;
        i++;
    }

    // 2
    {
        char ch;

        ch = 'A';
    }

    // 3
    {
        char ch;
        int i;

        ch = 'A';
        i = ch;
    }

    // 4
    {
        char ch;
        int i;

        i = 1025;
        ch = i;
    }

    // 5
    {
        int i;
        float f;

        f = 3.14159;
        i = f;
    }

    // 6
    {
        int i;

        if (i >= 0)     // 6a
            i *= 2;
        i = 10;         // 6b
    }

    // 7
    {
        char ch;
        int i;

        for (i = 0; i < 10; i++)     // 7a
            ch = 'a';
        i = 25;                      // 7b
    }

    // 8
    {
        struct binky x;

        x.e = 'A';
        x.f = x.a;
    }

    return 0;
}
