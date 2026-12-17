scores = [10, 20, 30, 40, 50, 60, 70]
target = 90

def find_pair_two_pointer(arr, target_sum):
    left = 0
    right = len(arr) - 1

    while left < right:
        current_sum = arr[left] + arr[right]
        if current_sum == target_sum:
            return (left, right), (arr[left], arr[right])
        elif current_sum < target_sum:
            left += 1
        else:
            right -= 1
    return None

indices, values = find_pair_two_pointer(scores, target)
print(f"Target {target} found at indices {indices} with scores {values}")
