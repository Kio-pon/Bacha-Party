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
    for i in nodes:
        G[i]=[]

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
    for e in edges:
        G[e[0]].append(e[1:])
    if directed==False:
        G[e[1]].append((e[0],e[2]))
    return G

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
    return list(G.keys())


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
    lst=[]
    # WRITE YOUR CODE HERE
    for k,v in G.items():
        for i in v:
            if directed==False and (i[0],k,i[1]) not in lst:
                lst.append((k,i[0],i[1]))
            elif directed==True:
                lst.append((k,i[0],i[1]))
            # if directed==False and (i[0],k,i[1]) not in lst:
            #     lst.append((i[0],k,i[1]))
    return lst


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
    lst=G[node]
    new_lst=[]
    for i in lst:
        new_lst.append(i[0])
    return new_lst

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
    lst=G[node]
    lowest=math.inf
    ans=math.inf
    for i in lst:
        if i[1]<lowest:
            lowest=i[1]
            ans=i[0]
    return ans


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
    if node in G:
        del G[node]
    
    for i in G:
        for j in G[i]:
            if j[0]==node:
                # print(j)
                # lst1.remove(j)
                G[i].remove(j)
    return G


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
    for node in nodes:
        removeNode(G, node)
    return G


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