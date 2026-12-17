from collections import deque

courses = {    
    "Python Basics": ["Advanced Python"],    
    "Advanced Python": ["Machine Learning"],   
    "SQL": ["Data Analytics"],    
    "Machine Learning": []
}

def bfs(courses):
    visited={"Python Basics"}
    queue=deque(["Python Basics"])

    while queue:
        c=queue.popleft()
        print(c,end=" ")
        for n in courses.get(c):
            if n not in visited:
                visited.add(n)
                queue.append(n)

bfs(courses)