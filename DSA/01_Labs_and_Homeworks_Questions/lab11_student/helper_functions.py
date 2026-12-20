import csv

###########################################################################################
############################# PASTE YOUR LAB10 FUNCTIONS HERE #############################





##############################################################################################
############################# COMPLETE YOUR LAB11 FUNCTIONS HERE #############################


def in_out_degree(G):
    """In and out degree of a directed graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary

    Returns
    -------
        A dictionary containing the in and out degree of each node
    """

    # WRITE YOUR CODE HERE
    
    dicti = {}
    for node in G:
        lst = []
        out = len(G[node])
        [lst.append(n[0]) if node == n[0] else None for nodes in G for n in G[nodes] ]
        tup = (len(lst), out)
        dicti[node] = tup
    return dicti
def degree(G):
    """Degree of a directed graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary

    Returns
    -------
        A dictionary containing the degree of each node
    """

    # WRITE YOUR CODE HERE
    dicti = {}
    for node , neighbors in G.items():
        degree = len(neighbors)
        dicti[node] = degree
    return dicti


def getInNeighbors(G, node):
    """In neighbors of a node in a directed graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    node :
        The node whose in neighbors

    Returns
    -------
        A list of in neighbors of the node
    """

    # WRITE YOUR CODE HERE
    lst = []
    [lst.append(nodes) for nodes in G for n in G[nodes] if node == n[0] ]
    return lst


def getOutNeighbors(G, node):
    """Out neighbors of a node in a directed graph

    Parameters
    ----------
    G :
        A graph represented as a dictionary
    node :
        The node whose out neighbors

    Returns
    -------
        A list of out neighbors of the node
    """

    # WRITE YOUR CODE HERE
    lst = []
    [lst.append(n[0]) for n in G[node]]
    return lst


def isNeighbor(G, node1, node2):
    """Returns True if Node2 is a neighbor of Node1 in a directed graph G.

    Parameters
    ----------
    G : dict
        A directed graph as an adjacency list.
    Node1 : any
        The node to check outgoing edges from.
    Node2 : any
        The node to check as a neighbor of Node1.

    Returns
    -------
    bool
        True if there is an edge from Node1 to Node2, False otherwise.
    """

    # WRITE YOUR CODE HERE
    return node2 in getOutNeighbors(G, node1)


def initialize_matrix(rows, cols):
    """Initialize a matrix with -1

    Parameters
    ----------
    rows : int
        number of rows
    cols : int
        number of columns

    Returns
    -------
    list[list[int]]
        A matrix with -1
    """
    # WRITE YOUR CODE HERE
    return [[-1 for j in range(cols)] for i in range(rows)]


def adjlst_to_adj_matrix(G):
    """Convert adjacency list to adjacency matrix

    Parameters
    ----------
    G :
        A graph represented as a dictionary

    Returns
    -------
        An adjacency matrix of the graph
    """

    # WRITE YOUR CODE HERE
    nodes = list(G.keys()) 
    n = len(nodes)
    
    node_index = {node: i for i, node in enumerate(nodes)}

    adj_matrix = [[-1] * n for _ in range(n)]

    for node, edges in G.items():
        for neighbor, weight in edges:
            adj_matrix[node_index[node]][node_index[neighbor]] = weight

    return adj_matrix

def csv_to_adj_list(filename: str):
    """Convert CSV to adjacency list

    Parameters
    ----------
    filename : str
        The name of the CSV file

    Returns
    -------
        A graph represented as a dictionary
    """

    # WRITE YOUR CODE HERE
    graph = {}
    
    with open(filename, 'r') as file:
        csv_reader = csv.reader(file)

        cities = next(csv_reader)[1:]

        for city in cities:  graph[city] = []

        for row in csv_reader:
            source_city = row[0]

            if source_city in graph:
                for col_index, distance in enumerate(row[1:]):
                    if distance != '-1' and distance != '0':
                        destination_city = cities[col_index]
                        graph[source_city].append((destination_city, int(distance)))
                        
            
    return graph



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
# pytest tests/test_helper_functions.py