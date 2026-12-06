import sys
import math
data = []
for line in sys.stdin:
    data.extend(map(int, line.split()))
    if len(data) >= 1 + 3 * data[0]:
        break
if not data:
    sys.exit()
n = data[0]
if len(data) != 1 + 3 * n:
    print(-1)
    sys.exit()
p = data[1 : n+1]
a = data[n+1 : 2*n+1]
b = data[2*n+1 : 3*n+1]
for i in range(n):
    if not (2 <= p[i] <= 100 and 0 <= a[i] < p[i] and 0 <= b[i] < p[i]):
        print(-1)
        sys.exit()
    for j in range(i):
        if math.gcd(p[i], p[j]) != 1:
            print(-1)
            sys.exit()
def find_val(r):
    x = 0
    step = 1
    for i in range(n):
        while x % p[i] != r[i]:
            x += step
        step *= p[i]
    return x
val_a = find_val(a)
val_b = find_val(b)
total = val_a + val_b
P = 1
for x in p:
    P *= x
if total < P:
    print(total)
else:
    print(-1)
