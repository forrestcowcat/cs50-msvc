// Every byte through fopen "w" and "r", without the b: as CS50's filter, recover and volume do
#include <stdio.h>

int main(void)
{
    FILE *file = fopen("binary_test.raw", "w");
    if (file == NULL)
    {
        return 1;
    }
    for (int i = 0; i < 256; i++)
    {
        fputc(i, file);
    }
    const long written = ftell(file);
    fclose(file);

    file = fopen("binary_test.raw", "r");
    if (file == NULL)
    {
        return 1;
    }
    int read = 0;
    int wrong = 0;
    for (int c = fgetc(file); c != EOF; c = fgetc(file))
    {
        wrong += c != read;
        read++;
    }
    fclose(file);
    printf("%li bytes written, %i read, %i wrong\n", written, read, wrong);
}
