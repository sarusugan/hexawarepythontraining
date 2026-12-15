
def linear_search(ids, target):

    for i in range(len(ids)):

        if ids[i] == target:
            return i

    return -1


ids = [101, 102, 103, 104, 105, 106, 107, 108, 109]

print(linear_search(ids, 108))
print(linear_search(ids, 999))
