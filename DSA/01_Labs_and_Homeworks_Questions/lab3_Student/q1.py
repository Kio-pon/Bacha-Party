def Initialize(n):
    """
    Create and return a new list of size n,
    with all elements initialized to None.
    """
    return [None] * n

def Get(list, index):
    """
    Retrieve the element at the specified index in the list.
    """
    return list[index]
Hey, Cortana Bosch. I. Message below. 
def Set(list, index, value):
    """
    Set the element at the specified index in the list to the given value.
    """
    list[index] = value

def Size(list):
    """
    Get the size of the list.
    """
    return len(list)

def NumberOfElements(list):
    """
    Get the number of elements in the list.
    """
    count = 0
    for item in list:
        if item is None:
            break
        count += 1
    return count

def IsEmpty(list):
    """
    Check if the list is empty.
    """
    return all(x is None for x in list)  # Returns True if all elements are None, False otherwise

def IsFull(list):
    """
    Check if the list is full.
    """
    return all(x is not None for x in list)  # Returns True if no elements are None, False otherwise

def is_true(val1 , val2):
    #i dont know if val1 has the word "yes" in it or val2 has the word "yes" in it. ask such a question that i can answer with only one word even if i told the lie.
    if "yes" in val1:
        

#############################################################################
# Let's test your code on visible test cases... Run your code file and      #
# check manually whether the code is running as expected...                 #
#############################################################################
if __name__ == "__main__":
    print("Testing Initialize Function:")
    print(Initialize(5))  # Should print: [None, None, None, None, None]
    print(Initialize(3))  # Should print: [None, None, None]

    print("\nTesting Get Function:")
    print(Get([10, 20, 30, 40, 50], 0))  # Should print: 10
    print(Get([10, 20, 30, 40, 50], 1))  # Should print: 20

    print("\nTesting Set Function:")
    lst = [10, 20, 30, 40, 50]
    Set(lst, 0, 60)
    print(lst)  # Should print: [60, 20, 30, 40, 50]

    lst = [10, 20, 30, 40, 50]
    Set(lst, 1, 60)
    print(lst)  # Should print: [10, 60, 30, 40, 50]

    print("\nTesting Size Function:")
    print(Size([10, 20, 30, 40, 50]))  # Should print: 5
    print(Size([10, None, None]))  # Should print: 3

    print("\nTesting NumberOfElements Function:")
    print(NumberOfElements([10, 20, 30, 40, 50]))  # Should print: 5
    print(NumberOfElements([10, None, None]))  # Should print: 1

    print("\nTesting IsFull Function:")
    print(IsFull([10, 20, 30, 40, 50]))  # Should print True
    print(IsFull([10, None, None]))  # Should print False

    print("\nTesting IsEmpty Function:")
    print(IsEmpty([10, 20, 30, 40, 50]))  # Should print False
    print(IsEmpty([None, None, None]))  # Should print True

    ##################################################################
    # YOU CAN DO FURTHER CUSTOM TESTING BELOW ....                   #
    ##################################################################


# Testing For all testcases
# In order to test your function, type the following command on the terminal:
# pytest test_q1.py
