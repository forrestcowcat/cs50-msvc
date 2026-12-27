// A card's number has 16 digits.  On Windows a long has 32 bits (it stops at 2147483647), so get_long would ask
// again and again: long long and get_long_long instead.
#include <cs50.h>
#include <stdio.h>

int main(void)
{
    long long number = get_long_long("Number: ");
    int digits = 0;
    for (long long n = number; n > 0; n /= 10)
    {
        digits++;
    }
    printf("%lld has %i digits\n", number, digits);
}
