// Every function of the library, with wrong answers before the right ones; the last read is at the end of the input
#include <cs50.h>
#include <stdio.h>

int main(void)
{
    printf("[%c]\n", get_char("char: "));
    printf("[%i]\n", get_int("int %i: ", 1));
    printf("[%li]\n", get_long("long: "));
    printf("[%lld]\n", get_long_long("long long: "));
    printf("[%.3f]\n", (double) get_float("float: "));
    printf("[%.3f]\n", get_double("double: "));
    string empty = get_string("empty: ");
    string words = get_string("%s: ", "words");
    printf("[%s][%s]\n", empty, words);
    printf("%s\n", get_string("end: ") == NULL ? "NULL" : "not NULL");
    printf("%s\n", get_int("end: ") == INT_MAX ? "INT_MAX" : "not INT_MAX");
}
