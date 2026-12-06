x, n, m = input().split()
x = float(x)
n = int(n)
m = int(m)

k = n - m - 1
sign = '1' if x < 0 else '0'
x = abs(x)
p = 0

if x != 0:
    
    while x >= 1:
        
        x /= 2
        p += 1
    while x < 0.5:
        
        x *= 2
        p -= 1

mantissa = ''
for i in range(m):
    
    x *= 2
    
    if x >= 1:
        
        mantissa += '1'
        x -= 1
        
    else:
        
        mantissa += '0'

order = format(p & ((1 << k) - 1), f'0{k}b')
print(sign, mantissa, order)
