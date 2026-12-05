#include <stdio.h>

int main() {
    long long x1, y1, x2, y2;
    scanf("%lld %lld %lld %lld", &x1, &y1, &x2, &y2);

    long long left = (x1 < x2) ? x1 : x2;
    long long right = (x1 > x2) ? x1 : x2;
    long long bottom = (y1 < y2) ? y1 : y2;
    long long top = (y1 > y2) ? y1 : y2;

    if (right <= 0 || top <= 0) {
        printf("0\n");
        return 0;
    }

    if (left < 0) left = 0;
    if (bottom < 0) bottom = 0;

    printf("%lld\n", (right - left) * (top - bottom));
    return 0;
}
