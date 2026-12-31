attendance = [
    {"id": 101, "name": "Amit", "present": 18, "total": 20},
    {"id": 102, "name": "Neha", "present": 15, "total": 20},
    {"id": 103, "name": "Raj", "present": 20, "total": 20},
    {"id": 104, "name": "Priya", "present": 12, "total": 20}
]

def calculate_attendance_percentage(attendance):
    results = {}
    for r in attendance:
        name = r["name"]
        present = r["present"]
        total = r["total"]
        if total == 0:
            percentage = 0.0
        else:
            percentage = (present / total) * 100
        results[name] = round(percentage, 2)   
    return results

print(calculate_attendance_percentage(attendance))
