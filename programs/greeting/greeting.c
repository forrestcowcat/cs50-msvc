// Two files, one program: make greeting (in this folder) or, in Visual Studio, greeting.exe
#include <cs50.h>
#include "greet.h"

int main(void)
{
    greet(get_string("Name: "));
}
