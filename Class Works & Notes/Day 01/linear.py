def linear(arr,tar):
    for i in range(len(arr)):
        if arr[i]==tar:
            return i
    return -1

nums=[1,2,4,5,7,8]
tar=8
res=linear(nums,tar)
if (res!=-1):
    print("Element found at:",res)
else:
    print("Element not found")