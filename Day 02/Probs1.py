def find_pair(scores):
    l=0
    r=len(scores)-1

    while l<=r:
        curr=scores[l]+scores[r]
        if curr==70:
            print("Pair Found:",scores[l],scores[r])
            return True
        elif curr<70:
            l+=1
        else:
            r-=1
    return False

scores = [10,20,30,40,50,60]
find_pair(scores)
