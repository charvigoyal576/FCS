#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main()
{
    int *arr;
    int n = 5, i;

    printf("Program break before malloc : %p\n", sbrk(0));
    arr = (int *)malloc(n * sizeof(int));
    if (arr == NULL) {
        printf("Memory allocation failed\n");
        return 1;
    }
    printf("Memory allocated at address : %p\n", (void *)arr);
    for (i = 0; i < n; i++)
        arr[i] = (i + 1) * 10;
    for (i = 0; i < n; i++)
        printf("arr[%d] = %d (address %p)\n", i, arr[i], (void *)&arr[i]);
    printf("Program break after malloc  : %p\n", sbrk(0));
    free(arr);
    printf("Memory released using free()\n");
    return 0;
}
