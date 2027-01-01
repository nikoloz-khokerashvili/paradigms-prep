struct binky {
    int a;
    char b, c, d, e;
    short f;
};

int main(void) {
    // 1
    {
        int *s, i;

        s = &i;
        s++;
    }

    // 2
    {
        int *arr;

        *(arr + 10) = 5;
    }

    // 3
    {
        struct binky **y, *x;

        x->f = 6;
        (**y).f = 7;
    }

    // 4
    {
        int *ptr;

        *(char *)ptr = 'a';
    }

    // 5
    {
        int total, count;
        float average;

        average = ((float) total) / ((float) count);
    }

    // 6
    {
        char ch;
        int *s;

        s = (int *)&ch;
        *s = (int)s;
    }

    // 7
    {
        int i;

        ((struct binky *)i)->b = 'A';
    }

    return 0;
}
