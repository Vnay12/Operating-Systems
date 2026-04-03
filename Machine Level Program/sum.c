/*
This code is to understand how register works for function code execution ( c to assembly and reading content of assembly )
*/

#include <stdio.h>
#include <stdlib.h>

void sumplus(long x, long y, long *z){
    *z = x + y;
}

int main(int argc, char *argv[])
{
    long x = atoi(argv[1]);
    long y = atoi(argv[1]);
    long z;
    sumplus(x,y, &z);
    printf("%ld + %ld ---> %ld\n", x, y , z  );
    return 0;
}


/* 
To check the assembly code run : gcc -Og -S sum.c

-S : it will tell the gcc to do just the first part ( C to assembly ).
-Og : it a optimisation of code to human readable assembly language, If we dont specify anything, default optimisation would be hard and very advance to read for user  

*/