learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 88}
]

def find_top_two(learners):
    if not learners:
        return []
    elif len(learners) == 1:
        return [learners[0]]

    f=None
    s=None

    for l in learners:

        if f==None or l["score"]>f["score"]:
            s=f
            f=l
        elif s==None or l["score"]>s["score"]:
            s=l
    return [f,s]

top_two = find_top_two(learners)
print(top_two)