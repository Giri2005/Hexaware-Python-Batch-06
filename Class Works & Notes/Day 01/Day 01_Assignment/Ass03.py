enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java"),
    (105, "Python")
]

def find_duplicate_enrollments(enrollments):
    seen=set()
    dup=set()

    for e in enrollments:
        if e in seen:
            dup.add(e)
        else:
            seen.add(e)
    return dup

duplicates = find_duplicate_enrollments(enrollments)
print(duplicates)