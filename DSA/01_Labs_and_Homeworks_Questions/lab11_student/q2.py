from helper_functions import *
from q1 import create_directed_graph, displayGraph
import math

def create_airport_graph():
    """Create an adjacency list representation of the airport graph.

    Returns
    -------
        The adjacency list representation of the airport graph
    """

    # WRITE YOUR CODE HERE
    Vertices = ['Dallas', 'Austin', 'Washington', 'Denver', 'Atlanta', 'Chicago', 'Houston']
    Edges = [('Dallas', 'Austin', 200), ('Dallas', 'Denver', 780), ('Dallas', 'Chicago', 900),
             ('Austin', 'Dallas', 200), ('Austin', 'Houston', 160), ('Washington', 'Dallas', 1300),
             ('Washington', 'Atlanta', 600), ('Denver', 'Atlanta', 1400), ('Denver', 'Chicago', 1000),
             ('Atlanta', 'Washington', 600), ('Atlanta', 'Houston', 800), ('Chicago', 'Denver', 1000),
             ('Houston', 'Atlanta', 800)]
    G = {}
    for v in Vertices:
        G[v] = []

    for u, v, w in Edges:
        G[u].append((v, w))
    return G


def max_inbound_outbound_airport(G) -> tuple[str, str]:
    """
    Finds the airport with the highest number of inbound and outbound flights.

    Args:
        G (dict): The adjacency list representation of the graph.

    Returns:
        tuple[str, str]: A tuple containing:
            - The airport with the maximum inbound flights.
            - The airport with the maximum outbound flights.
    """

    # WRITE YOUR CODE HERE
    inbound = {}
    outbound = {}
    for node, neighbors in G.items():
        for n in neighbors:
            if n[0] in inbound:
                inbound[n[0]] += 1
            else:
                inbound[n[0]] = 1
            if node in outbound:
                outbound[node] += 1
            else:
                outbound[node] = 1
    max_inbound = max(inbound, key=inbound.get)
    max_outbound = max(outbound, key=outbound.get)
    
    return (max_inbound, max_outbound)

#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    print("GRAPH")
    G = create_airport_graph()

    displayGraph(G)
    '''
    SHOULD PRINT:
    {
        'Dallas': [('Austin', 200), ('Denver', 780), ('Chicago', 900)], 
        'Austin': [('Dallas', 200), ('Houston', 160)], 
        'Washington': [('Dallas', 1300), ('Atlanta', 600)], 
        'Denver': [('Atlanta', 1400), ('Chicago', 1000)], 
        'Atlanta': [('Washington', 600), ('Houston', 800)], 
        'Chicago': [('Denver', 1000)], 
        'Houston': [('Atlanta', 800)]
    }
    '''

    max_inbound, max_outbound = max_inbound_outbound_airport(G)
    print("MAXIMUM IN-BOUND:", max_inbound)     #   SHOULD PRINT: Atlanta

    print("MAXIMUM OUT-BOUND:", max_outbound)   #   SHOULD PRINT: Dallas


# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q2.py