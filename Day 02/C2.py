learner_ids = [101, 102, 103, 101, 104, 102, 105]

def find_dup(l_ids):
    seen=set()
    dup=set()

    for l in l_ids:
        if l in seen:
            dup.add(l)
        else:
            seen.add(l)
    return dup

print(find_dup(learner_ids))