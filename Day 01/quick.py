def quick_sort(arr):
    if len(arr)<=1:
        return arr
    pivot=arr[-1]

    left=[x for x in arr[:-1] if x<=pivot]
    right=[x for x in arr[:-1] if x>pivot]

    return quick_sort(left)+[pivot]+quick_sort(right)

nums=[8,9,3,5,6,1]
print(quick_sort(nums))