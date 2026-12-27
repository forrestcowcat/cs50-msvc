/*
 * CowKit posix programs -- getopt.h: POSIX getopt, the short options.
 * Written from scratch for Harvard CS50's course programs with MSVC (CowKit 0.39.07), requested by Forrest Cowcat.
 * Copyright (c) 2026 Forrest Cowcat. MIT License (see CowKit LICENSE).
 */
#ifndef COWKIT_POSIX_GETOPT_H
#define COWKIT_POSIX_GETOPT_H
/* In a folder of its own, not in prelude/include: programs that bring their own getopt.h (Consed: samtools) keep it.
   With COWKIT_POSIX_GETOPT defined, the prelude's unistd.h includes this file, as POSIX has it.  No getopt_long. */
#ifdef __cplusplus
extern "C" {
#endif
extern char *optarg;
extern int optind, opterr, optopt;
int getopt(int argc, char *const argv[], const char *optstring);   /* src/getopt_compat.c */
#ifdef __cplusplus
}
#endif
#endif
