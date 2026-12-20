from Helper_Functions import *
# This file contains helper functions for:
# 1. ListADT
# 2. Stacks
# 3. Queues
# 4. GraphADT

# -------------------------ListADT-------------------------
def DFS(G,s):
    """
    Performs DFS on graph G starting from node s.

    Parameters
    ----------
    G : dict
        A directed graph as an adjacency list.
    s : any
        The starting node for the DFS traversal.

    Returns
    -------
    list
        A list of nodes in the order they were visited.
    """
    # Initialize a list to keep track of visited nodes
    visited = []
    # Initialize a stack using helper function
    stack = Initialize(len(G))
    
    # Mark the starting vertex as visited and make it the current vertex
    visited.append(s)
    
    # Push all its neighbors on the stack, in the given order
    for neighbor in G[s]:
        push(stack, neighbor[0])
    
    # Continue until the stack is empty
    while not is_empty(stack):
        # Pop the top element from the stack
        node = pop(stack)
        
        # Check if it is already visited or not
        if node not in visited:
            # Mark it as visited, and it becomes the current node
            visited.append(node)
            
            # Push all its neighbors on the stack, in the given order
            for neighbor in G[node]:
                push(stack, neighbor[0])
    
    # Return the list of visited nodes in DFS order
    return visited


#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    G = {
        1: [(3, 1), (2, 1)],
        2: [(4, 1), (1, 1)],
        3: [(4, 1), (1, 1)],
        4: [(5, 1), (3, 1), (2, 1)],
        5: [(7, 1), (6, 1), (4, 1)],
        6: [(7, 1), (5, 1)],
        7: [(6, 1), (5, 1)]
    }
    print(DFS(G, 6))
    # Should print: [0, 2, 4, 5, 1, 3]

    print(DFS(G, 1))
    # Should print: [1, 3, 5, 4, 2]

    G = {
            'BOS': [('JFK', 1), ('MIA', 1), ('SFO', 1)], 
            'ORD': [('MIA', 1), ('DFW', 1)], 
            'JFK': [('BOS', 1), ('SFO', 1), ('MIA', 1), ('DFW', 1)], 
            'DFW': [('ORD', 1), ('SFO', 1), ('LAX', 1)], 
            'MIA': [('DFW', 1), ('LAX', 1)], 
            'SFO': [('LAX', 1)], 
            'LAX': [('ORD', 1)] 
    }
    print(DFS(G, "BOS"))
    # SHOULD PRINT: ['BOS', 'SFO', 'LAX', 'ORD', 'DFW', 'MIA', 'JFK']

    print(DFS(G, "MIA")) 
    # SHOULD PRINT: ['MIA', 'LAX', 'ORD', 'DFW', 'SFO']

# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q1.pyclear
