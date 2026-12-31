learner_ids = [101, 102, 103, 104, 102, 105, 103, 106]

seen = set()
duplicates = set()

for lid in learner_ids:
    if lid in seen:
        duplicates.add(lid)
    else:
        seen.add(lid)

print("Duplicate Learner IDs:", duplicates)

learners = {
    101: "Amit",
    102: "Neha",
    103: "Raj",
    104: "Priya",
    105: "Karan",
    106: "Ananya"
}
print("Initial Learners Dictionary:", learners)

learner_name = learners.get(104, "Learner not found")
print(f"Search ID: {learner_name}")

if 102 in learners:
    learners[102] = "Neha Sharma"
    print(f"Updated ID: {learners[102]}")
else:
    print("ID Not found for update.")

print("Updated Learners Dictionary:", learners)