# Tip: Import and use created Stack functions from q1. (from q1 import *)
from q1 import *

def balanced_braces(s):
    st = Initialize(len(s))
    matching_brace = {')': '(', '}': '{', ']': '['}

    for char in s:
        if char in matching_brace.values():
            push(st, char)
        elif char in matching_brace and (is_empty(st) or pop(st) != matching_brace[char]):
                return False

    return is_empty(st)

#############################################################################
# Let's test your code on visible test cases... Run your code file and      #
# check manually whether the code is running as expected...                 #
#############################################################################
if __name__ == "__main__":
    print(balanced_braces("()"))                    # Should print: True
    print(balanced_braces("())"))                   # Should print: False
    print(balanced_braces("{()}"))                  # Should print: True
    print(balanced_braces("{)({"))                  # Should print: False
    print(balanced_braces("{()}[]()"))              # Should print: True
    print(balanced_braces("{[}]"))                  # Should print: False
    print(balanced_braces("()()()([{])}({{[]}})"))  # Should print: False

    ##################################################################
    # YOU CAN DO FURTHER CUSTOM TESTING BELOW ....                   #
    ##################################################################

# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest test_q3.py
