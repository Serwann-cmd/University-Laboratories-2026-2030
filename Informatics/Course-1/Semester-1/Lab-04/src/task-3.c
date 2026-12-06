#include <stdio.h>
#include <string.h>

int main() {
    
    char s[300];
    scanf("%s", s);
    int n = strlen(s);
    char d[300][300];
    int cnt = 0;
    strcpy(d[0], "");
    int i = 0;
    int pairs = 0;
    
    while (i < n) {
        int max_l = 0;
        int max_i = 0;
        
        for (int j = 0; j < cnt; j++) {
            int l = strlen(d[j]);
            if (l > max_l && strncmp(d[j], s + i, l) == 0) {
                max_l = l;
                max_i = j;
            }
        }  
        pairs++;    
        char c = s[i + max_l];
        strcpy(d[cnt], d[max_i]);
        int l = strlen(d[cnt]);
        d[cnt][l] = c;
        d[cnt][l + 1] = '\0';
        cnt++;
        
        i += max_l + 1;
    }
    if (pairs * 2 < n) {
        printf("да\n");
    } else {
        printf("нет\n");
    }
    
    return 0;
}
