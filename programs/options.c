#include <cs50.h>
#include <stdio.h>
#include <strings.h>
#include <sys/resource.h>
#include <unistd.h>

// options [-g | -r] [-n times] word
int main(int argc, char *argv[])
{
    int option;
    char filter = '-';
    string times = "1";
    while ((option = getopt(argc, argv, "grn:")) != -1)
    {
        if (option == '?')
        {
            return 1;
        }
        if (option == 'n')
        {
            times = optarg;
        }
        else
        {
            filter = (char) option;
        }
    }
    if (optind != argc - 1)
    {
        printf("Usage: options [-g | -r] [-n times] word\n");
        return 2;
    }
    struct rusage before, after;
    getrusage(RUSAGE_SELF, &before);
    usleep(1000);
    const int ok = getrusage(RUSAGE_SELF, &after) == 0 && after.ru_utime.tv_sec >= before.ru_utime.tv_sec;
    printf("filter %c, times %s, word %s, is it CAT: %s, clock: %s\n", filter, times, argv[optind],
           strcasecmp(argv[optind], "CAT") == 0 ? "yes" : "no", ok ? "ok" : "no");
}
