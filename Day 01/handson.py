#Problem 01
learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"}
]
def search_learner(learners,l_id):
    for l in learners:
        if l["id"]==l_id:
            return l
    return None

print(search_learner(learners, 103))
print(search_learner(learners, 105))
print(search_learner([], 101))

#Problem 02

learners1 = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85}
]

def sort_learners(learners1):
    for i in range(len(learners1)):
        for j in range(0,len(learners1)-i-1):
            if learners1[j]["score"]<learners1[j+1]["score"]:
                learners[j],learners[j+1]=learners[j+1],learners[j]
    return learners

print(sort_learners(learners1))