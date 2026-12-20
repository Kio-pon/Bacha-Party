from Helper_Functions import *

def BFS(G, root):
    """
    Performs BFS on graph G starting from node s.

    Parameters
    ----------
    G : dict
        A directed graph represented as an adjacency list.
    s : node
        The starting node for BFS.

    Returns
    -------
    list
        A list of nodes in the order they were visited.
    """
    # Initialize queue and visited list
    # THIS IS THE START
    # THIS IS THE START
    print()
    print()
    print()
    
    # THIS IS THE START
    
    queue = []
    visited = []
    
    # 1. Mark the starting vertex as visited and make it the current vertex
    visited.append(root)
    current_vertex = root
    print(f"root: {root}")
    print(f"Current vertex: {current_vertex}")
    
    # 2. Enqueue all neighbors of the starting vertex
    for neighbor, _ in G[current_vertex]:
        queue.append(neighbor)
    
    print(f"Initial queue: {queue}")
    print(f"Initial visited: {visited}")
    print()
    
    # 5. Repeat steps 3-4 until queue becomes empty and all vertices are visited
    while queue:
        # 3. Process neighbors of current vertex
        # Dequeue front element
        front = queue.pop(0)
        print(f"Dequeued: {front}")
        print(f"Queue after dequeue: {queue}")
        
        # Check if already visited
        if front in visited:
            print(f"{front} already visited, continuing...")
        else:
            # If not visited, mark as visited
            visited.append(front)
            print(f"Marked {front} as visited")
            
            # Enqueue all neighbors of this vertex
            for neighbor, _ in G[front]:
                queue.append(neighbor)
            print(f"Updated queue: {queue}")
            
            # Update the current vertex
            current_vertex = front
            print(f"Current vertex updated to: {current_vertex}")
        
        print(f"Visited: {visited}")
        print()
        
    print(f"Final visited order: {visited}")
    print()
    
    return visited

#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    G = {
        1: [(2, 1), (3, 1)],
        2: [(1, 1), (4, 1)],
        3: [(1, 1), (4, 1)],
        4: [(2, 1), (3, 1), (5, 1)],
        5: [(4, 1), (6, 1), (7, 1)],
        6: [(5, 1), (7, 1)],
        7: [(5, 1), (6, 1)]
    }
    print(BFS(G, 6))    # SHOULD PRINT:     ['s', 1, 2, 3, 4, 5, 6, 7]

    G = {
            'BOS': [('JFK', 1), ('MIA', 1), ('SFO', 1)], 
            'ORD': [('MIA', 1), ('DFW', 1)], 
            'JFK': [('BOS', 1), ('SFO', 1), ('MIA', 1), ('DFW', 1)], 
            'DFW': [('ORD', 1), ('SFO', 1), ('LAX', 1)], 
            'MIA': [('DFW', 1), ('LAX', 1)], 
            'SFO': [('LAX', 1)], 
            'LAX': [('ORD', 1)] 
        }
    print(BFS(G, 'BOS'))    # SHOULD PRINT:   ['BOS', 'JFK', 'MIA', 'SFO', 'DFW', 'LAX', 'ORD']  
    print(BFS(G, 'MIA'))    # SHOULD PRINT:   ['MIA', 'DFW', 'LAX', 'ORD', 'SFO']
    print(BFS(G, 'JFK'))    # SHOULD PRINT:   ['JFK', 'BOS', 'SFO', 'MIA', 'DFW', 'LAX', 'ORD']


# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q3.py