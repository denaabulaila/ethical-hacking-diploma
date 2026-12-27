// Author: Dena Abu Laila - github.com/denaabulaila
/* check.c - harmless training program for the Ghidra exercise.
   Build: x86_64-w64-mingw32-gcc -O0 -o check.exe check.c        */
#include <stdio.h>
#include <string.h>

int check_code(const char *input)
{
    char secret[8];
    const char encoded[] = "M@C3137";      /* every byte XOR 1 */
    int i;

    for (i = 0; i < 7; i++)
        secret[i] = encoded[i] ^ 1;
    secret[7] = '\0';
    return strcmp(input, secret) == 0;
}

int main(void)
{
    char input[32];

    printf("Enter the lab code: ");
    if (scanf("%31s", input) != 1)
        return 1;
    if (check_code(input))
        puts("Correct! Now explain how you found it.");
    else
        puts("Wrong code.");
    return 0;
}