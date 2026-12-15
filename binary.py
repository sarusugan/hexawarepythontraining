
def binary_search(ids, target):

    low = 0
    high = len(ids) - 1

    while low <= high:

        mid = (low + high) // 2

        if ids[mid] == target:
            return mid

        elif ids[mid] < target:
            low = mid + 1

        else:
            high = mid - 1

    return -1


ids = [101, 102, 103, 104, 105,
       106, 107, 108, 109]

print(binary_search(ids, 108))
print(binary_search(ids, 999))
