// random and srandom, as CS50's inheritance uses them
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    long first[100];
    int same = 1;
    int out = 0;
    int thirds[3] = {0, 0, 0};
    srandom(50);
    for (int i = 0; i < 100; i++)
    {
        first[i] = random();
    }
    srandom(50);
    for (int i = 0; i < 100; i++)
    {
        same = same && random() == first[i];
    }
    for (int i = 0; i < 300000; i++)
    {
        const long r = random();
        out += r < 0 || r > 2147483647;
        thirds[r % 3]++;
    }
    int even = 1;
    for (int i = 0; i < 3; i++)
    {
        even = even && thirds[i] > 99000 && thirds[i] < 101000;
    }
    printf("same seed: %s, out of range: %i, thirds: %s\n", same ? "same" : "not the same", out, even ? "even" : "not even");
}
