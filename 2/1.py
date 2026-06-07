morse = [
    (1,1),(3,1),(2,2),(2,1),(1,0),(3,1),(1,2),(4,0),(2,0),(1,3),
    (2,1),(3,1),(0,2),(1,1),(0,3),(3,1),(1,3),(2,1),(3,0),(0,1),
    (2,1),(3,1),(1,2),(2,2),(1,3),(2,2)
]

words = input().split()
unique = set()

for w in words:
    dots = dashes = 0
    for ch in w:
        idx = ord(ch) - ord('a')
        dots += morse[idx][0]
        dashes += morse[idx][1]
    unique.add((dots, dashes))

print(len(unique))
