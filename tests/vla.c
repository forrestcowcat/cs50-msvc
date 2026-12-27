// An array as long as the user says: Clang has it, cl.exe has not
#include <cs50.h>
#include <stdio.h>

int main(void)
{
    int n = get_int("n: ");
    int a[n];
    for (int i = 0; i < n; i++)
    {
        a[i] = i * i;
    }
    printf("last: %i\n", a[n - 1]);
}
