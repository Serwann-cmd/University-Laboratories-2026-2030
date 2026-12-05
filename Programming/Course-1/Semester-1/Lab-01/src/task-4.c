#include <stdio.h>

int main() {
    int x, index = 0, min_index = 0;
    int min_val;
    scanf("%d", &x);
    if (x == 0) {
        printf("0\n");
        return 0;
    }
    min_val = x;
    min_index = 0;
    index = 1;
    while (1) {
        scanf("%d", &x);
        if (x == 0) break;

        if (x < min_val) {
            min_val = x;
            min_index = index;
        }

        index++;
    }
    printf("%d\n", min_index);
    return 0;
}
