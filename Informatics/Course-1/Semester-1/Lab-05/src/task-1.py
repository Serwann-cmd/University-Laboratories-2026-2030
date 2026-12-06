import struct

x = float(input())

if x > (2**16):
    
    x = float('inf')
    
elif x < -(2**16):
    
    x = float('-inf')

val = struct.unpack('>H', struct.pack('>e', x))[0]

print(format(val, '016b'))
