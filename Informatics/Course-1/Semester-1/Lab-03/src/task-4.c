#include <stdio.h>
#include <math.h>

int main() {
    unsigned long n, i, w, len, t;

    scanf("%lu", &n);

    len = (unsigned long)fmax(ceil(log(n) / log(3)), 1.0);
    w = (unsigned long)pow(3, len - 1);

    for (i = 0; i < n; i++) {
        t = i;
        while (w >= 1) {
            printf("%lu", t / w);
            t = t % w;
            w = w / 3;
        }
        printf(" ");
        w = (unsigned long)pow(3, len - 1);
    }
    printf("\n");
    
    return 0;
}
