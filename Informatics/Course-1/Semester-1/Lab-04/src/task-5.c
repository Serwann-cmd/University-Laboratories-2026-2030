#include <stdio.h>

int main() {
    long long x;
    int n;
    scanf("%lld %d", &x, &n);

    if (n < 1 || n > 32 || x < -1000000000 || x > 1000000000) {
        printf("ошибка\n");
        return 0;
    }

    long long lim = 1LL << (n - 1);
    
    if (x < -lim || x > lim - 1) {
        printf("ошибка\n");
        return 0;
    }

    if (x < 0) {
        x = (1LL << n) + x;
    }

    for (int i = n - 1; i >= 0; i--) {
        printf("%d", (x >> i) & 1);
    }
    printf("\n");

    return 0;
}
