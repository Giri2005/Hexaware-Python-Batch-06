coins=[10,5,1]
tar=28
for c in coins:
    count=tar//c
    tar=tar%c
    print(tar,":",count)