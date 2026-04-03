#include<unistd.h>
#include<stdio.h>
#include<stdlib.h>
#include<sys/types.h>


int main(){
    int id = fork();
    printf("Hello world from id: %d \n");
    return 0;
}