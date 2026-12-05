#include <stdio.h>

int main() {
    int n, k, tlen, i, mlen, sum, j;
    int a[1000];

    scanf("%d %d", &n, &k);
    tlen = 0;
    mlen = 0;

    for (i = 0; i < n; i++) {

        scanf("%d", &a[i]);
        
    }

    for (i = 0; i < n; i++) { 

        sum = 0;
        
        for (j = i; j < n; j++) {

            sum = sum + a[j];
            
            if (sum <= k) {

                tlen = (j - i) + 1;

                if (tlen > mlen) {

                    mlen = tlen;

                }
            }

        }
    }

    printf("%d\n", mlen);
    return 0;
}
