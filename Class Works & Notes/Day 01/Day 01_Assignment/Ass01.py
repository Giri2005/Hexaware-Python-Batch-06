learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"},
    {"id": 105, "name": "Karan", "course": "Python"}
]

def search_by_course(learners, course_name):
    for l in learners:
        if l["course"]==course_name:
            print(l)

course_name="Python"
search_by_course(learners, course_name)