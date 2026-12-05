#include <stdio.h>
int main() {
    int n, i;
    double a[1000];
    scanf("%d", &n);
    for (i = 0; i < n; i++) {
        scanf("%lf", &a[i]);
    }
    for (i = 1; i < n; i++) {
        if (a[i] < a[i - 1]) {
            printf("%d", i);
            return 0;
        }
    }
    printf("0\n");
    return 0;
}
