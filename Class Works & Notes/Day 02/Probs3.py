def rolling_average(scores, k=3):
    window_sum = sum(scores[:k])
    averages = [round(window_sum / k, 2)]

    for i in range(k, len(scores)):
        window_sum += scores[i] - scores[i - k]
        averages.append(round(window_sum / k, 2))

    return averages

scores = [70, 80, 90, 60, 85, 95]
print("Rolling averages:", rolling_average(scores))
