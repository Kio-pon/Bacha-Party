from helper_functions import *
def q_2():    
    """
    Creates a bst with given keys. See manual for keys.

    Args:
      None

    Returns:
        dict: The resulting bst after inserting all keys
    """
    
    keywords = ["begin", "do", "else", "end", "if", "then", "while"]
    
    # Initialize an empty BST
    bst = {}
    
    # Insert each keyword into the BST
    for keyword in keywords:
        bst = insert_key(bst, keyword)
    
    return bst

def insert_key(bst, key):
    if not bst:
        return {'value': key, 'left': {}, 'right': {}}
    
    if key < bst['value']:
        bst['left'] = insert_key(bst['left'], key)
    elif key > bst['value']:
        bst['right'] = insert_key(bst['right'], key)
    
    return bst


#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    q_2()
    ''' Should print:
    {'value': 'begin', 'left': {}, 'right': {'value': 'do', 'left': {}, 'right': {'value': 'else', 'left': {}, 
    'right': {'value': 'end', 'left': {}, 'right': {'value': 'if', 'left': {}, 
    'right': {'value': 'then', 'left': {}, 'right': {'value': 'while', 'left': {}, 'right': {}}}}}}}}
    '''


# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q2.py