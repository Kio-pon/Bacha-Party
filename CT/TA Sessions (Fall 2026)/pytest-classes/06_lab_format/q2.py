# -----------------------------------------
# WHAT THIS FILE IS
# -----------------------------------------
# Lab format again - but THIS SOLUTION IS WRONG. Two bugs, both classics.
# Do not read ahead. Run the tests and let them tell you.
#
#     pytest 06_lab_format/test_q2.py -v --tb=short


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def average_marks(marks):
    """
    Returns the average of a list of marks, as a float.
    An empty list has an average of 0.

    Parameters:
    marks (list): a list of numbers

    Returns:
    float: the average
    """

    # WRITE YOUR CODE HERE
    total = 0
    for i in range(1, len(marks)):
        total = total + marks[i]
    return total // len(marks)


def highest_mark(marks):
    """
    Returns the biggest number in the list. An empty list returns None.

    Parameters:
    marks (list): a list of numbers

    Returns:
    the largest number, or None
    """

    # WRITE YOUR CODE HERE
    biggest = 0
    for m in marks:
        if m > biggest:
            biggest = m
    return biggest


#############################################################################
# Let's test your code on visible test cases... Run your code file and      #
# check manually whether the code is running as expected...                 #
#############################################################################
if __name__ == "__main__":
    print(average_marks([10, 20, 30]))      # Should print: 20.0
    print(average_marks([50]))              # Should print: 50.0
    print(average_marks([]))                # Should print: 0
    print(highest_mark([10, 20, 30]))       # Should print: 30
    print(highest_mark([-5, -3, -9]))       # Should print: -3
    print(highest_mark([]))                 # Should print: None


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
#     pytest 06_lab_format/test_q2.py
