/*
 * CowKit posix programs -- sys/resource.h: getrusage, the time this program has used.
 * Written from scratch for Harvard CS50's course programs with MSVC (CowKit 0.39.07), requested by Forrest Cowcat.
 * Copyright (c) 2026 Forrest Cowcat. MIT License (see CowKit LICENSE).
 */
#ifndef COWKIT_POSIX_SYS_RESOURCE_H
#define COWKIT_POSIX_SYS_RESOURCE_H
#include <sys/time.h>
/* struct timeval: MSVC has it only in winsock.h / winsock2.h.  A program that needs those includes them first. */
#if !defined(_TIMEVAL_DEFINED) && !defined(_WINSOCKAPI_) && !defined(_WINSOCK2API_)
#define _TIMEVAL_DEFINED
struct timeval { long tv_sec; long tv_usec; };
#endif
#ifdef __cplusplus
extern "C" {
#endif
#define RUSAGE_SELF 0
struct rusage { struct timeval ru_utime; struct timeval ru_stime; };   /* (POSIX's two; Linux has more) */
int getrusage(int who, struct rusage *usage);   /* src/resource_compat.c; RUSAGE_SELF only, else -1 and EINVAL */
#ifdef __cplusplus
}
#endif
#endif
