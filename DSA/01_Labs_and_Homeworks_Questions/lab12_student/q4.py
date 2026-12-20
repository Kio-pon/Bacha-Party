from Helper_Functions import *

def nodes_of_level(G,level):
    """
    Returns a list of nodes on the given level in the graph G.

    Parameters
    ----------
    G : dict
        A directed graph represented as an adjacency list.
    level : int
        The level in the graph to find the nodes for.

    Returns
    -------
    list
        A list of nodes that are on the given level.
    """
    
    # Initialize queue and visited list
    level_nodes = []
    queue = Initialize(len(G))
    start_node = list(G.keys())[0]
    enQueue(queue, (0, start_node))
    visited = [(0, start_node)]

    while not is_empty(queue):
        current_level, current_node = deQueue(queue)
        for neighbor, _ in G[current_node]:
            if (current_level + 1, neighbor) not in visited:
                enQueue(queue, (current_level + 1, neighbor))
                visited.append((current_level + 1, neighbor))

    for node_level, node in visited:
        if node_level == level:
            level_nodes.append(node)
    return level_nodes

  # Return an empty list if no nodes are found at the given level  

#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    G = {
            's': [(1, 1), (2, 1)],
            1: [(3, 1), (4, 1), (5, 1)],
            2: [(6, 1)],
            3: [],
            4: [],
            5: [],
            6: [(7, 1)],
            7: []
    }

    print(sorted(nodes_of_level(G, 1)))     # SHOULD PRINT: [1, 2]

    print(sorted(nodes_of_level(G, 2)))     # SHOULD PRINT: [3, 4, 5, 6]

    print(sorted(nodes_of_level(G, 3)))     # SHOULD PRINT: [7]

    G = {
            'Dallas': [('Austin', 200), ('Denver', 780), ('Washington', 1300)],
            'Austin': [('Houston', 160), ('Chicago', 900)],
            'Washington': [('Atlanta', 600)],
            'Denver': [],
            'Atlanta': [],
            'Chicago': [],
            'Houston': []
        }
    
    print(sorted(nodes_of_level(G, 1)))     # SHOULD PRINT: ['Austin', 'Denver', 'Washington']

    print(sorted(nodes_of_level(G, 3)))     # SHOULD PRINT: ['Atlanta', 'Chicago', 'Houston']


# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q4.py