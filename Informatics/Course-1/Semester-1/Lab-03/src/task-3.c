#include <stdio.h>

int main() {
    unsigned long long x, t, top;
    scanf("%llu", &x);

    t = x;
    top = 1;

    do {
        top = top * 2;
        t = t / 2;
    } while (t != 0);

    top = top / 2;
    top = top + (top == 0);

    while (top >= 1) {
        printf("%llu", x / top);
        x = x % top;
        top = top / 2;
    }
    printf("\n");
    return 0;
}
