#include <stdio.h>

int main() {
    int A, B, x, y, z;
    scanf("%d %d %d %d %d", &A, &B, &x, &y, &z);

    if (y * z <= A * B || x * z <= A * B || x * y <= A * B)
        printf("Yes\n");
    else
        printf("No\n");

    return 0;
}
