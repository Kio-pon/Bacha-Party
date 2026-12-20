def search(lst , size):
    p = 0 
    x = 2**p
    fu = binary_search(lst, x, 0, size - 2)
    while fu:
        p += 1
        x = 2**p
        fu = binary_search(lst, x, 0, size - 2)
        if x > lst[size - 2]:
            return False
    return x

def binary_search(lst, x, low, high):
    if low > high:
        return False
    
    mid = (low + high) // 2
    
    if lst[mid] == x:
        return True
    elif lst[mid] < x:
        return binary_search(lst, x, mid + 1, high)
    else:
        return binary_search(lst, x, low, mid - 1)
    
print(search([1, 2, 4 , 8], 5))
