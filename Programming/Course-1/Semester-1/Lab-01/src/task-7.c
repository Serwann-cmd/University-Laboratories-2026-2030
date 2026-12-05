#include <stdio.h>

int main() {
    int n, i, x, prev, cur, count = 0;
    scanf("%d", &n);

    scanf("%d", &x);
    prev = (x > 0) ? 1 : -1;

    for (i = 1; i < n; i++) {
        scanf("%d", &x);
        cur = (x > 0) ? 1 : -1;
        if (cur != prev) count++;
        prev = cur;
    }

    printf("%d\n", count);
    return 0;
}
