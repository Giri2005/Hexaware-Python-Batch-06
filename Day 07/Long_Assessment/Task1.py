learners = [
    {"id": 101, "name": "Amit", "score": 85},
    {"id": 102, "name": "Bhavi", "score": 72},
    {"id": 103, "name": "Ravi", "score": 90},
    {"id": 104, "name": "Neha", "score": 65},
    {"id": 105, "name": "Karan", "score": 85}
]

# 1. Linear Search for learner ID 103
search_id = 103
found = False

for learner in learners:
    if learner["id"] == search_id:
        print("Learner found:", learner)
        found = True
        break

if not found:
    print("Learner not found")

# 2. Sort learners by score in descending order (Manual Bubble Sort without sorted() or lambda)
sorted_learners = list(learners)
n = len(sorted_learners)

for i in range(n):
    for j in range(0, n - i - 1):
        if sorted_learners[j]["score"] < sorted_learners[j + 1]["score"]:
            sorted_learners[j], sorted_learners[j + 1] = sorted_learners[j + 1], sorted_learners[j]

print("\nLearners sorted by score:")
for learner in sorted_learners:
    print(learner)

# 3. Find duplicate scores using set
scores = [learner["score"] for learner in learners]

seen = set()
duplicates = set()

for score in scores:
    if score in seen:
        duplicates.add(score)
    else:
        seen.add(score)

print("\nDuplicate scores:", duplicates)

# 4. Calculate average assessment score
total = sum(scores)
average = total / len(scores)

print("\nAverage score:", average)
