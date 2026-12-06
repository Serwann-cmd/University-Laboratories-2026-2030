import math
x, n, m = input().split()
x = float(x)
n = int(n)
m = int(m)
k = n - m - 1
bias = 2 ** (k - 1) - 1

sign = '1' if x < 0 else '0'
x = abs(x)
if x == 0:
    print(sign, '0' * k, '0' * m)
elif math.isinf(x):
    print(sign, '1' * k, '0' * m) 
else:
    p = math.floor(math.log2(x))
    order = p + bias
    mantissa = round((x / 2 ** p - 1) * 2 ** m)

    if mantissa == 2 ** m:
        
        mantissa = 0
        order += 1

    if order >= 2 ** k - 1:
        
        print(sign, '1' * k, '0' * m)
        
    elif order <= 0:
    
        mantissa = round(x / 2 ** (1 - bias) * 2 ** m)
        print(sign, '0' * k, format(mantissa, f'0{m}b'))
        
    else:
        
        print(sign, format(order, f'0{k}b'),
              format(mantissa, f'0{m}b'))
