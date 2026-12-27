#include <cs50.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// scanf, strcpy, strdup, fopen as on Linux: no warning C4996 (CowKit's cowkit_c_names.h)
int main(void)
{
    int number;
    printf("Number: ");
    if (scanf("%i", &number) != 1)
    {
        return 1;
    }
    char small[8];
    strcpy(small, "cat");
    string copy = strdup(small);
    if (copy == NULL)
    {
        return 1;
    }
    FILE *file = fopen("names.txt", "w");
    if (file == NULL)
    {
        free(copy);
        return 1;
    }
    fprintf(file, "%s %i\n", copy, number);
    fclose(file);
    free(copy);

    char word[20];
    int again;
    file = fopen("names.txt", "r");
    if (file == NULL)
    {
        return 1;
    }
    if (fscanf(file, "%19s %i", word, &again) == 2)
    {
        printf("%s, %i\n", word, again);
    }
    fclose(file);
}
