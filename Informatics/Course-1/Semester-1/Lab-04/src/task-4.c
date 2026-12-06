#include <stdio.h>
#include <string.h>

int main() {
    long long n, m;
    char s[30];
    scanf("%lld %lld %s", &n, &m, s);

    long long len = strlen(s);
    long long val = 0;
    
    for (int i = 0; i < len; i++) {
        val = val * 2 + (s[i] - '0');
    }
    
    long long step = 1LL << len;
    long long start = val;
    
    if (len > 1 && s[0] == '0') {
        start = step;
    }

    long long cnt_m = 0;
    if (m >= start) {
        cnt_m = (m - start) / step + 1;
    }

    long long cnt_n = 0;
    if (n - 1 >= start) {
        cnt_n = ((n - 1) - start) / step + 1;
    }

    printf("%lld\n", cnt_m - cnt_n);

    return 0;
}
