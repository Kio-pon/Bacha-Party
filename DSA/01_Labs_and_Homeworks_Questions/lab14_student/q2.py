from HelperFunctions import *
from q1 import *

def GetShortestPath(graph, source, destination):
    """
    Finds the shortest path from source to destination using Dijkstra's algorithm.

    Args:
        graph (dict): A dictionary of nodes and their neighbors with edge weights.
        source (any): The starting node.
        destination (any): The target node.

    Returns:
        list: A list of (prev_node, node, weight) tuples representing the shortest path, or -1 if no path exists.
    """

    # WRITE YOUR CODE HERE
    
    # Initialize empty dictionaries to store distances and previous nodes
    # Initialize dictionaries to store distances and previous nodes
    distances = {node: float('inf') for node in graph}
    distances[source] = 0
    previous = {node: None for node in graph}
    
    # Priority queue to keep track of nodes to visit
    unvisited = list(graph.keys())
    
    while unvisited:
        # Find node with minimum distance
        min_distance = float('inf')
        current = None
        for node in unvisited:
            if distances[node] < min_distance:
                min_distance = distances[node]
                current = node
        
        # If we reached the destination or there's no path
        if current == destination or current == None:
            break
            
        # Remove current node from unvisited set
        unvisited.remove(current)
        
        # Check all neighbors of current node
        for neighbor, weight in graph[current]:
            # Calculate alternative distance
            alt_distance = distances[current] + weight
            
            # If we found a better path, update
            if alt_distance < distances[neighbor]:
                distances[neighbor] = alt_distance
                previous[neighbor] = current
    
    # If there's no path to destination
    if distances[destination] == float('inf') or previous[destination] is None:
        return -1
    
    # Reconstruct the path
    path = []
    current = destination
    
    while current != source:
        prev = previous[current]
        # Find the weight from prev to current
        weight = next(w for n, w in graph[prev] if n == current)
        path.append((prev, current, weight))
        current = prev
    
    # Return the path in correct order
  
    return path[::-1]
            


#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    graph = {
        'A': [('D', 2), ('E', 6), ('B', 7)], 
        'B': [('C', 3), ('A', 7)], 
        'C': [('B', 3), ('D', 2), ('G', 2)], 
        'D': [('A', 2), ('C', 2), ('F', 8)], 
        'E': [('A', 6), ('F', 9)], 
        'F': [('D', 8), ('E', 9), ('G', 4)], 
        'G': [('C', 2), ('F', 4)]
    }

    print(GetShortestPath(graph, 'A', 'G'))
    ''' Should print:
    [('A', 'D', 2), ('D', 'C', 2), ('C', 'G', 2)]
    '''

    print(GetShortestPath(graph, 'A', 'C'))
    ''' Should print:
    [('A', 'D', 2), ('D', 'C', 2)]
    '''

    print(GetShortestPath(graph, 'A', 'D'))
    ''' Should print:
    [('A', 'D', 2)]
    '''


# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q2.py