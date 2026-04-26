#define _POSIX_SOURCE
#include <unistd.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <sys/types.h>

int main(int argc, char const *argv[])
{
    int pid = fork();
    if (pid > 0)
    {
        printf("This is parent process pid = %d\n", pid);
    }
    else
    {
        fork();
        printf("This is child process pid = %d\n", pid);
    }
    return 0;
}
