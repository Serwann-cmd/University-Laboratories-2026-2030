x = float(input())

sign = '1' if x < 0 else '0'
x = abs(x)
p = 64

if x != 0:
    
    while x >= 1:
        
        x /= 2
        p += 1
        
    while x < 0.5:
        
        x *= 2
        p -= 1

mantissa = ''
for i in range(23):
    
    x *= 2
    
    if x >= 1:
        
        mantissa += '1'
        x -= 1
        
    else:
        
        mantissa += '0'

order = format(p, '07b')
print(sign, order, mantissa)
