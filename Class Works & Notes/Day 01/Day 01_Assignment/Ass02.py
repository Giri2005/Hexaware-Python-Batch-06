learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 92}
]

def sort_by_score(learners):
    for i in range(1,len(learners)):
        key = learners[i]
        j=i-1
        while j>=0 and learners[j]["score"]<key["score"]:
            learners[j+1] = learners[j]
            j -= 1
        learners[j+1] = key
    return learners

sorted_list = sort_by_score(learners)
for learner in sorted_list:
    print(learner)