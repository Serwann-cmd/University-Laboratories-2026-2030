n, m = map(int, input().split())
row = list(map(int, input().split()))
minsr = sum(row) / m
for i in range(1, n):
    row = list(map(int, input().split()))
    a = sum(row) / m
    if a < minsr:
        minsr = a
print(f"{minsr:.2f}") 
