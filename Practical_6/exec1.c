#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid;

    setvbuf(stdout, NULL, _IOLBF, 0);
    pid = fork();

    if (pid == 0) {
        printf("Child: replacing its image with the 'ls -l' command\n");
        execlp("ls", "ls", "-l", "fork1.c", (char *)NULL);
        perror("exec failed");
    } else {
        wait(NULL);
        printf("Parent: child has completed, parent resumes\n");
    }
    return 0;
}
