courses_list={
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

courses_matrix = [
    [ 0, 1, 0, 0, 0 ],  
    [ 0, 0, 0, 1, 0 ],  
    [ 0, 0, 0, 0, 1 ],  
    [ 0, 0, 0, 0, 0 ],  
    [ 0, 0, 0, 0, 0 ]   
]

print("Connected to Python Basics:", courses_list["Python Basics"])

vertices = list(courses_list.keys())
print("All vertices:", vertices)

for r in courses_matrix:
    print(r)