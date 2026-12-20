# Tip: Import and use created Stack functions from q1. (from q1 import *)
from q1 import *

def Infix_to_Postfix(expression):
    op_stack=Initialize(len(expression))
    string=""
    lst=expression.split(" ")
    """
    Converts an infix expression to a postfix expression.

    Parameters:
    expression (str): The input infix expression as a string.

    Returns:
    str: The corresponding postfix expression as a string.

    Note:
        1. Only Stack ADT Operations are to be used in your implementation:
            ( Initialize() , push() , pop() , top() and is_empty() ).
        2. Use Stack ADT operations on the Stack only.
        3. Infix to Postfix Conversion Simulator: 
            https://raj457036.github.io/Simple-Tools/prefixAndPostfixConvertor.html
    """
    
    # WRITE YOUR CODE HERE
    for char in lst:
        if char == '(':
            push(op_stack, char)  # Push opening parenthesis onto the stack
        elif char.isalnum():
            string += " " + char  # Append operands to the result string
        elif char in "+-":
            # Handle operators + and - with precedence
            while not is_empty(op_stack) and top(op_stack) in "*/+-":
                string += " " + pop(op_stack)  # Pop higher or equal precedence operators
            push(op_stack, char)  # Push the current operator onto the stack
        elif char in "*/":
            # Handle operators * and / with precedence
            while not is_empty(op_stack) and top(op_stack) in "*/":
                string += " " + pop(op_stack)  # Pop higher or equal precedence operators
            push(op_stack, char)  # Push the current operator onto the stack
        elif char == ')':
            # Pop operators from the stack until an opening parenthesis is encountered
            while top(op_stack) != "(":
                string += " " + pop(op_stack)
            pop(op_stack)  # Remove the opening parenthesis from the stack

    # Pop any remaining operators from the stack and append to the result
    while not is_empty(op_stack):
        string += " " + pop(op_stack)

    return string.strip()  # Return the final postfix expression




#############################################################################
# Let's test your code on visible test cases... Run your code file and      #
# check manually whether the code is running as expected...                 #
#############################################################################
if __name__ == "__main__":
    print(Infix_to_Postfix("( A + B ) * ( C + D )"))
    # Should print "A B + C D + *"

    print(Infix_to_Postfix("A * B + C * D"))
    # Should print "A B * C D * +"

    print(Infix_to_Postfix("A * B + C"))
    # Should print "A B * C +"

    print(Infix_to_Postfix("A * ( B + C )"))
    # Should print "A B C + *"

    print(Infix_to_Postfix("( A + B ) * C - ( D - E ) * ( F + G )"))
    # Should print "A B + C * D E - F G + * -"

    print(Infix_to_Postfix("( ( ( A + B ) * C ) - ( ( D - E ) * ( F + G ) ) )"))
    # Should print: "A B + C * D E - F G + * -"

    print(Infix_to_Postfix("( P + Q ) * ( M - N )"))
    # Should print: "P Q + M N - *"

    print(Infix_to_Postfix("A + B * C + D"))

    print(Infix_to_Postfix("a + b * c - ( d / e + f * g * h )"))
    ##################################################################
    # YOU CAN DO FURTHER CUSTOM TESTING BELOW ....                   #
    ##################################################################




# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest test_q5.py