attendance = [80, 90, 70, 85, 95, 75, 100]
k = 3

def analyze_attendance_window(data, window_size):
    if len(data) < window_size:
        return None, []

    window_sum = sum(data[:window_size])
    max_sum = window_sum
    averages = [round(window_sum / window_size, 2)]

    for i in range(window_size, len(data)):
        window_sum += data[i] - data[i - window_size]
        
        if window_sum > max_sum:
            max_sum = window_sum
            
        averages.append(round(window_sum / window_size, 2))

    return max_sum, averages

max_total, three_day_averages = analyze_attendance_window(attendance, k)

print("Maximum 3-day total attendance:", max_total)
print("3-day rolling averages:        ", three_day_averages)
