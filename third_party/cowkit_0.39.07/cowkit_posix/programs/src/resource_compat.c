/*
 * CowKit posix programs -- getrusage, with GetProcessTimes.
 * Written from scratch for Harvard CS50's course programs with MSVC (CowKit 0.39.07), requested by Forrest Cowcat.
 * Copyright (c) 2026 Forrest Cowcat. MIT License (see CowKit LICENSE).
 */
#include <winsock2.h>   /* its struct timeval */
#include <windows.h>
#include <errno.h>
#include <sys/resource.h>

static struct timeval timevalOf(FILETIME t)   /* FILETIME: 100 nanoseconds */
{
    const unsigned long long us = (((unsigned long long)t.dwHighDateTime << 32) | t.dwLowDateTime) / 10u;
    struct timeval v;
    v.tv_sec = (long)(us / 1000000u);
    v.tv_usec = (long)(us % 1000000u);
    return v;
}

int getrusage(int who, struct rusage *usage)
{
    FILETIME created, ended, kernel, user;
    if (who != RUSAGE_SELF || usage == NULL || !GetProcessTimes(GetCurrentProcess(), &created, &ended, &kernel, &user)) {
        errno = EINVAL;
        return -1;
    }
    usage->ru_utime = timevalOf(user);
    usage->ru_stime = timevalOf(kernel);
    return 0;
}
