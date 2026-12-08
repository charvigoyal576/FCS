#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid;
    int status;

    setvbuf(stdout, NULL, _IOLBF, 0);
    pid = fork();

    if (pid == 0) {
        printf("Child  (PID %d): working...\n", getpid());
        sleep(2);
        printf("Child  (PID %d): finished\n", getpid());
        exit(5);
    } else {
        printf("Parent (PID %d): waiting for child\n", getpid());
        wait(&status);
        printf("Parent: child exited with status %d\n", WEXITSTATUS(status));
    }
    return 0;
}
