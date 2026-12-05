#include <stdio.h>

int main() {
    int n, i, x;
    int a = 0, b = 0, c = 0;

    scanf("%d", &n);
    for (i = 0; i < n; i++) {
        scanf("%d", &x);
        if (x == 1) a++;
        else if (x == 2) b++;
        else if (x == 3) c++;
    }

    printf("%d\n%d\n%d\n", a, b, c);
    return 0;
}
