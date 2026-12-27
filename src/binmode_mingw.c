// binmode_mingw.c -- cs50-msvc, requested by Forrest Cowcat: for MinGW-w64 only, what Microsoft's binmode.obj does
#include <fcntl.h>
#include <stdlib.h>

static void __attribute__((constructor)) binaryFiles(void)
{
    _fmode = _O_BINARY;
}
