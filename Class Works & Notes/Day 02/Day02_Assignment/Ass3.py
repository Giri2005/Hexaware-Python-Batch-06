from collections import deque

adj_list = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

print("Adjacency List:")
for course, prereqs in adj_list.items():
    print(f"  {course}: {prereqs}")

courses = list(adj_list.keys())
n = len(courses)
adj_matrix = [[0] * n for _ in range(n)]

for i, course in enumerate(courses):
    for neighbor in adj_list[course]:
        j = courses.index(neighbor)
        adj_matrix[i][j] = 1

print("\nAdjacency Matrix:")
print("Courses order:", courses)
for row in adj_matrix:
    print(" ", row)

def bfs(graph, start):
    visited = set([start])
    queue = deque([start])
    order = []

    while queue:
        node = queue.popleft()
        order.append(node)
        for neighbor in graph[node]:
            if neighbor not in visited:
                visited.add(neighbor)
                queue.append(neighbor)
    return order

print("\nBFS from 'Python Basics':", bfs(adj_list, "Python Basics"))

def dfs(graph, node, visited=None, order=None):
    if visited is None:
        visited = set()
    if order is None:
        order = []

    visited.add(node)
    order.append(node)

    for neighbor in graph[node]:
        if neighbor not in visited:
            dfs(graph, neighbor, visited, order)
    return order

print("DFS from 'Python Basics':", dfs(adj_list, "Python Basics"))

def bfs_shortest_path(graph, start, goal):
    visited = set([start])
    queue = deque([[start]])

    while queue:
        path = queue.popleft()
        node = path[-1]

        if node == goal:
            return path

        for neighbor in graph[node]:
            if neighbor not in visited:
                visited.add(neighbor)
                new_path = list(path)
                new_path.append(neighbor)
                queue.append(new_path)
    return None

path = bfs_shortest_path(adj_list, "Python Basics", "Machine Learning")
print("BFS Path (Python Basics -> Machine Learning):", " -> ".join(path))
