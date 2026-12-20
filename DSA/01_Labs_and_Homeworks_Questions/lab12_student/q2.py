from Helper_Functions import *
from q1 import *


#############################################################################

def check_cycles(G, lst):
    '''
    Returns True if the list of nodes forms a directed cycle in G.

    Parameters
    ----------
    G : dict
        Directed graph as an adjacency list.
    lst : list
        List of nodes to check for a cycle.

    Returns
    -------
    bool
        True if lst forms a directed cycle, False otherwise."
    '''
    # if len(lst) < 2:
    #     return False
    
    # # Perform DFS to check if lst forms a cycle
    # for i in range(len(lst) - 1):
    #     neighbors = getNeighbors(G, lst[i])
    #     if lst[i + 1] not in neighbors:
    #         return False
    
    # # Finally, check if the last node connects back to the first node
    # if lst[0] in getNeighbors(G, lst[-1]):
    #     return True
    
    # return False

# this or this 

    node_stack = Initialize(len(G))
    start_node = lst[0]
    path_index = 0
    push(node_stack, start_node)
    visited_nodes = []
    visited_nodes.append(start_node)

    while not is_empty(node_stack):
        current_node = pop(node_stack)
        if current_node not in visited_nodes:
            visited_nodes.append(current_node)

        for neighbor_tuple in G[current_node]:
            neighbor_node = neighbor_tuple[0]
            if neighbor_node not in visited_nodes and path_index + 1 <= len(lst) - 1 and lst[path_index + 1] == neighbor_node:
                push(node_stack, neighbor_node)
                path_index += 1

    last_node_neighbors = getNeighbors(G, visited_nodes[-1])
    if lst[0] in last_node_neighbors:
        return True
    return False



  

#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    G = {
            'Dallas': [('Austin', 200), ('Denver', 780), ('Chicago', 900)], 
            'Austin': [('Dallas', 200), ('Houston', 160)], 
            'Washington': [('Dallas', 1300), ('Atlanta', 600)], 
            'Denver': [('Atlanta', 1400), ('Chicago', 1000)], 
            'Atlanta': [('Washington', 600), ('Houston', 800)], 
            'Chicago': [('Denver', 1000)], 
            'Houston': [('Atlanta', 800)]
        }
    
    print(check_cycles(G, ['Dallas','Denver','Atlanta','Washington']))  # SHOULD PRINT:     True


    G = {
            'BOS': [('JFK', 1), ('MIA', 1), ('SFO', 1)], 
            'ORD': [('MIA', 1), ('DFW', 1)], 
            'JFK': [('BOS', 1), ('SFO', 1), ('MIA', 1), ('DFW', 1)], 
            'DFW': [('ORD', 1), ('SFO', 1), ('LAX', 1)], 
            'MIA': [('DFW', 1), ('LAX', 1)], 
            'SFO': [('LAX', 1)], 'LAX': [('ORD', 1)] 
        }
    print(check_cycles(G, ['BOS', 'MIA', 'JFK']))   # SHOULD PRINT :    False
    print(check_cycles(G, ['JFK','MIA','DFW']))     # SHOULD PRINT :    False


# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q2.py