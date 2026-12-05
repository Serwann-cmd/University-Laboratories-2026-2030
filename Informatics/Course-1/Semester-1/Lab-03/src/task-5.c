#include <stdio.h>

int main() {
    unsigned long long x, y, d, c;
    int n, i;

    scanf("%llu %llu %d", &x, &y, &n);

    d = x ^ y;
    c = 0;

    for (i = n - 1; i >= 0; i--) {
        printf("%llu", (d >> i) & 1);
    }
    printf("\n");

    for (i = 0; i < n; i++) {
        c = c + (d % 2);
        d = d / 2;
    }

    printf("%llu\n", c);
    return 0;
}
