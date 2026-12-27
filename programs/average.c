#include <cs50.h>
#include <stdio.h>

#define N 3   // cl.exe wants an array's size to be a constant: not "int n = get_int(...); int scores[n];"

int main(void)
{
    int scores[N];
    float sum = 0;
    for (int i = 0; i < N; i++)
    {
        scores[i] = get_int("Score %i: ", i + 1);
        sum += (float) scores[i];
    }
    printf("Average: %.2f\n", sum / N);
}
