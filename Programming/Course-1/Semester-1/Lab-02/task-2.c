#include <stdio.h>

int main() {
    
    int n, i;
    int a[1000];
    int stop = 1000;
    int ok = 1;


    scanf("%d", &n);

    for (i = 0; i < n; i++) {

        scanf("%d", &a[i]);

    }

    if (n > 0 && a[0] < 0) {

        ok = 0;

    } else {

        for (i = 1; i < n; i++) {

            if (a[i] < 0) {

                stop = i;
                break;

            }

        }

        for (i = 1; i < stop; i++) {

            if (a[i] >= a[i - 1]) {

                ok = 0;
                break;

            }

        }

    }

    if (ok == 1) {

        printf("Yes\n");

    } else {

        printf("No\n");

    }

    return 0;
}
