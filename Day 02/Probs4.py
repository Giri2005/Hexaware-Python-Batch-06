def longest_streak(attendance):
    curr=0
    max_st=0

    for a in attendance:
        if a==1:
            curr+=1
            max_st=max(curr,max_st)
        else:
            curr=0
    return max_st

attendance = [1, 1, 0, 1, 1, 1, 0, 1]
print(longest_streak(attendance))