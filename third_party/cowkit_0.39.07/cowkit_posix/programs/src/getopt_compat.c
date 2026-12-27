/*
 * CowKit posix programs -- getopt.
 * Written from scratch for Harvard CS50's course programs with MSVC (CowKit 0.39.07), requested by Forrest Cowcat.
 * Copyright (c) 2026 Forrest Cowcat. MIT License (see CowKit LICENSE).
 */
#include <getopt.h>
#include <stdio.h>
#include <string.h>

char *optarg = NULL;
int optind = 1, opterr = 1, optopt = 0;

/* As POSIX: it stops at the first argument that is not an option, and after "--" (glibc: with "+").  optind = 0 or a
   new optind between arguments starts again there.  Checked against glibc's (tests/getopt_against_glibc.c). */
int getopt(int argc, char *const argv[], const char *optstring)
{
    static int at = 1;      /* the place in argv[optind] */
    static int atIndex = 1; /* the optind that "at" belongs to */
    const char *found;
    char c;
    int quiet, last;
    optarg = NULL;
    if (optind == 0) {
        optind = 1;
        at = 1;
    }
    if (optind != atIndex) at = 1;
    if (*optstring == '+') ++optstring;
    quiet = *optstring == ':';
    if (optind >= argc || argv[optind] == NULL || argv[optind][0] != '-' || argv[optind][1] == '\0') return -1;
    if (at == 1 && strcmp(argv[optind], "--") == 0) {
        ++optind;
        return -1;
    }
    c = argv[optind][at++];
    atIndex = optind;
    last = argv[optind][at] == '\0';
    found = c == ':' ? NULL : strchr(optstring, c);
    if (found != NULL && found[1] == ':') {   /* with a value: the rest of this argument, or the next argument */
        if (!last) optarg = argv[optind] + at;
        else if (optind + 1 < argc) optarg = argv[++optind];
        ++optind;
        at = 1;
        if (optarg != NULL) return c;
        optopt = c;
        if (opterr && !quiet) fprintf(stderr, "%s: option requires an argument -- '%c'\n", argv[0], c);
        return quiet ? ':' : '?';
    }
    if (last) {
        ++optind;
        at = 1;
    }
    if (found != NULL) return c;
    optopt = c;
    if (opterr && !quiet) fprintf(stderr, "%s: invalid option -- '%c'\n", argv[0], c);
    return '?';
}
