struct fraction {
    int numerator;
    int denominator;
};

struct person {
    int age, id;
    struct person *next;
};

static char Muppets(struct person bert, struct person *ernie)
{
    struct person **oscar;

    ((struct fraction *)bert.next)->denominator = 0;
    ernie = &bert;
    oscar = &ernie;
    (**oscar).next = ernie;
    return bert.age;
}
