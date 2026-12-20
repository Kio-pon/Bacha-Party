import math

def addNodes(G, nodes) -> None:
    """Add nodes to the graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    nodes :
        A list of nodes to be added to the graph
    """

    # WRITE YOUR CODE HERE
    for node in nodes:
        if node not in G: G[node] = []



def addEdges(G, edges, directed: bool = False) -> None:
    """Add edges to the graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    edges :
        A list of edges to be added to the graph
    directed : bool, optional
        A boolean value to determine if the graph is directed or not, by default False
    """

    # WRITE YOUR CODE HERE
    for edge in edges:
        node1, node2, weight = edge
    
            
        G[node1].append((node2, weight))
        
        if not directed :  G[node2].append((node1, weight))


def listOfNodes(G):
    """Get the list of nodes in a graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary

    Returns
    -------
        A list of nodes in the graph
    """

    # WRITE YOUR CODE HERE
    return [node for node in G]


def listOfEdges(G, directed: bool = False):
    """Get the list of edges in a graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    directed : bool, optional
        A boolean value to determine if the graph is directed or not, by default False

    Returns
    -------
        A list of edges in the graph
    """
    
    # Initialize an empty list to store edges
    edges_list = []
    
    # Iterate through each node and its neighbors in the graph
    for node, neighbors in G.items():
        for neighbor, weight in neighbors:
            # For directed graphs, add all edges
            # For undirected graphs, add edge only if it hasn't been added in reverse direction
            if directed:
                edges_list.append((node, neighbor, weight))
            else:
                # Check if the reverse edge is already in the list to avoid duplicates
                reverse_edge = (neighbor, node, weight)
                if reverse_edge not in edges_list:
                    edges_list.append((node, neighbor, weight))
  
    return edges_list

def getNeighbours(G, node):
    """Get the neighbours of a node in a graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    node :
        The node whose neighbours are

    Returns
    -------
        A list of neighbours of the node
    """

    # WRITE YOUR CODE HERE
    return [neighbour for neighbour, weight in G[node]]


def getNearestNeighbor(G, node):
    """Get the nearest neighbor of a node in a graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    node :
        The node whose nearest neighbor

    Returns
    -------
        The nearest neighbor of the node
    """

    # WRITE YOUR CODE HERE
    nearest_neighbor, min_weight = math.inf, math.inf
    for neighbor, weight in G[node]: min_weight, nearest_neighbor = (weight, neighbor) if weight < min_weight else (min_weight, nearest_neighbor)
    return nearest_neighbor


def removeNode(G, node) -> None:
    """Remove a node from the graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    node :
        The node to be removed from the graph
    """

    # WRITE YOUR CODE HERE
    if node in G:  del G[node]
    for neighbor in G:   G[neighbor] = [(dest, weight) for dest, weight in G[neighbor] if dest != node]
    


def removeNodes(G, nodes) -> None:
    """Remove nodes from the graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    nodes :
        A list of nodes to be removed from the graph
    """

    # WRITE YOUR CODE HERE
    [removeNode(G, node) for node in nodes]


def displayGraph(G) -> None:
    """Display the graph in a human-readable format

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    """

    # WRITE YOUR CODE HERE
    print(G)


#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
# Visible Testcases are available in main_helper_functions.py               #
#############################################################################

if __name__ == "__main__":
    import main_helper_functions
    main_helper_functions.main()

# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_helperfunctions.py