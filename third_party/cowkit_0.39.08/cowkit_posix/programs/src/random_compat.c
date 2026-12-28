/*
 * CowKit posix programs -- random and srandom.
 * Written from scratch for Harvard CS50's course programs with MSVC (CowKit 0.39.08), requested by Forrest Cowcat.
 * Copyright (c) 2026 Forrest Cowcat. MIT License (see CowKit LICENSE).
 */
/* 0 ... 2147483647, as POSIX; the same seed gives the same numbers, though not glibc's.  Without srandom: seed 1.
   SplitMix64's steps (Steele, Lea, Flood 2014; the constants are from the paper), the upper 31 bits.  One state for the
   program, not guarded against threads. */
#ifndef COWKIT_C_NAMES_PROGRAM
#define COWKIT_C_NAMES_PROGRAM
#endif
#include <cowkit_c_names.h>

static unsigned long long state = 1;

void srandom(unsigned int seed)
{
    state = seed;
}

long random(void)
{
    unsigned long long z = (state += 0x9E3779B97F4A7C15ull);
    z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ull;
    z = (z ^ (z >> 27)) * 0x94D049BB133111EBull;
    return (long)((z ^ (z >> 31)) >> 33);
}
