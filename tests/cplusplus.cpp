// cs50.h in a C++ program (extern "C" since libcs50 11.0.5), and no macro of its own left over
#include <cs50.h>
#include <cstdio>

#ifdef CS50_PRINTF
#error "CS50_PRINTF is still defined after cs50.h"
#endif

int main()
{
    const string name = get_string("Name: ");
    const int lives = get_int("Lives: ");
    std::printf("%s has %i\n", name, lives);
}
