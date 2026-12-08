#include <stdio.h>
#include <unistd.h>

int main()
{
    void *start = sbrk(0);
    void *p = sbrk(4096);
    void *end = sbrk(0);

    printf("Initial break : %p\n", start);
    printf("Returned value: %p\n", p);
    printf("New break     : %p\n", end);
    printf("Increase      : %ld bytes\n", (long)((char *)end - (char *)start));
    return 0;
}
