x = float(input())

sign = '1' if x < 0 else '0'
x = abs(x)
p = 64

if x != 0:
    
    while x >= 1:
        
        x /= 16
        p += 1
        
    while x < 1 / 16:
        
        x *= 16
        p -= 1

if x == 0:
    
    print('0' * 32)
    
else:
    
    mantissa = format(int(x * (2 ** 24)), '024b')
    order = format(p, '07b')
    print(sign, order, mantissa[:4], mantissa[4:8], mantissa[8:12],
          mantissa[12:16], mantissa[16:20], mantissa[20:24])
