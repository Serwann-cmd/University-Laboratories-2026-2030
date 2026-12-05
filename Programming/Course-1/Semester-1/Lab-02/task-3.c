#include <stdio.h>

int main() {

    int n, i, tlen, mlen, index;
    int  a[1000];

    scanf("%d", &n);
    index = 0;
    tlen = 0;
    mlen = 0;

    for (int i = 0; i < n; i++) {

        scanf("%d", &a[i]);

    }

    for (int i = 0; i < n; i++) {

        if (a[i] == 1) {

            tlen++;

            if (tlen >= mlen) {

                mlen = tlen;
                index = (i - tlen) + 1;

            }

        } else {

            tlen = 0;

        }

    }
    printf("%d %d", index, mlen);

    return 0;

}
