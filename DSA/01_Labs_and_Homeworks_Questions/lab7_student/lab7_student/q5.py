def finding_multiple(lst, item):
    """
    Finds all indices of an item in a sorted list using binary and linear search.
    
    Args:
    lst (list): Sorted list of items.
    item (any): Item to search for.
    
    Returns:
    list: Indices of the item, or an empty list if not found.
    """

    # WRITE YOUR CODE HERE
    first , last , ans  , mid = 0 , len(lst) -1 , [], 0
    while first <= last:
        mid = (first + last)//2
        if lst[mid]== item : break
        elif lst[mid] < item:  first = mid +1 
        elif lst[mid] > item: last = mid -1 
    forward , backward = mid+1 , mid
    while forward < len(lst) and lst[forward] == item: ans.append(forward) ; forward += 1
    while backward >= 0 and lst[backward] == item: ans.append(backward);backward -= 1
    return ans

#############################################################################
# Let's test your code on visible test cases... Run your code file and      #
# check manually whether the code is running as expected...                 #
#############################################################################
if __name__ == "__main__":
    print(sorted(finding_multiple([0, 1, 2, 8, 13, 17, 17, 17, 17, 19, 32, 42], 17)))
    # Shoud print: [5, 6, 7, 8]

    print(sorted(finding_multiple([0, 1, 2, 8, 13, 17, 17, 17, 17, 19, 32, 42], 34)))
    # Should print: []
     
    print(sorted(finding_multiple([0, 1, 2, 8, 13, 17, 17, 17, 17, 19, 32, 42], 19)))
    # Should print: [9] 

    ##################################################################
    # YOU CAN DO FURTHER CUSTOM TESTING BELOW ....                   #
    ##################################################################


    

# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest test_q5.py