def binary_search(arr,target):
    low=0
    high=len(arr)-1
 
    while low<=high:
        mid=(low+high)//2
        if arr[mid]==target:
            return mid
        elif arr[mid]<target:
            low=mid+1
        else:
            high=mid-1
    return-1
 
 
numbers =[10,20,30,40,50,60,70]
 
target=50

res=binary_search(numbers,target)
if res!=-1:
    print("Element found at:",res)
else:
    print("Element not found")