learners = {
    101: "Amit",
    102: "Bala",
    103: "Cibi",
    104: "Deva",
    105: "Elango"
}

def search(id):
    if id in learners:
        return True
    return False

def update(id,name):
    if id in learners:
        print(learners[id],"Updated to",name)
        learners[id]=name
    else:
        print("Id Not Found")
    

Reg_learners=[101, 102, 103, 101, 104, 105, 103, 102]

def duplicates():
    dup=set()
    seen=set()

    for l in Reg_learners:
        if l in seen:
            dup.add(l)
        else:
            seen.add(l)
    return dup

#Operations
print(search(103))
update(103,"Cibi Narayanan")
print(duplicates())
