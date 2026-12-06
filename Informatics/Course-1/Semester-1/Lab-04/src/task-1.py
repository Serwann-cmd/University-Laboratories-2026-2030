x, k, m = input().split()
k = int(k)
m = int(m)
if '.' in x:
    left, right = x.split('.')
else:
    left = x
    right = ""
int10 = int(left, k) if left else 0
frac10 = int(right, k) if right else 0
den = k ** len(right) if right else 1
ans = ""
t = int10
if t == 0:
    ans = "0"
while t > 0:
    ans = str(t % m) + ans
    t = t // m
if len(right) > 0:
    count = 0
    while (m ** count) < (k ** len(right)):
        count += 1
    ans += "."
    t = frac10
    for i in range(count):
        t = t * m
        ans += str(t // den)
        t = t % den
print(ans)
