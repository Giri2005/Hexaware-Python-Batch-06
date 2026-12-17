def max_three_day_attendance(attendance, k):
    window_sum = sum(attendance[:k])
    max_sum = window_sum

    for i in range(k, len(attendance)):
        window_sum += attendance[i] - attendance[i - k]
        max_sum = max(max_sum, window_sum)

    return max_sum

attendance = [20, 18, 22, 19, 21, 25, 23]
print("Max 3-day attendance:", max_three_day_attendance(attendance,3))
