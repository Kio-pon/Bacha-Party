from helper_functions import *


def create_airport_graph():
    """Create an adjacency list representation of the airport graph.

    Returns
    -------
        The adjacency list representation of the airport graph
    """
    # Build and return the graph as specified
    G = {
        'Dallas': [('Austin', 200), ('Denver', 780), ('Chicago', 900)],
        'Austin': [('Dallas', 200), ('Houston', 160)],
        'Washington': [('Dallas', 1300), ('Atlanta', 600)],
        'Denver': [('Atlanta', 1400), ('Chicago', 1000)],
        'Atlanta': [('Washington', 600), ('Houston', 800)],
        'Chicago': [('Denver', 1000)],
        'Houston': [('Atlanta', 800)]
    }
    return G


def one_way_connection(G):
    """Obtain the list of one-way connections in the graph.

    Parameters
    ----------
    G :
        The adjacency list representation of the graph.

    Returns
    -------
        The list of one-way connections in the graph.
    """
    one_way_connections = []
    for source in G:
        for destination, _ in G[source]:
            is_one_way = True
            for neighbor, _ in G.get(destination, []):
                if neighbor == source:
                    is_one_way = False
                    break
            if is_one_way:
                one_way_connections.append((source, destination))
    return one_way_connections


def nearest_airport(G, A):
    """Find the nearest airport to a given airport.

    Parameters
    ----------
    G :
        The adjacency list representation of the graph.
    A :
        The airport for which the nearest airport is to be found.

    Returns
    -------
        The nearest airport to the given airport.
    """
    return getNearestNeighbor(G, A)


def not_more_than_one_intermediate(G, node):
    """Find the airports connected to a given airport with not more than one
    intermediate airport.

    Parameters
    ----------
    G :
        The adjacency list representation of the graph.
    node :
        The airport for which the connected airports are to be found.

    Returns
    -------
        The airports connected to the given airport with not more than one intermediate
        airport.
    """
    # no repeats
    lst = set()

    for src in G:
        if src == node:
            continue
     
        for dest, _ in G[src]:
            if dest == node:
                lst.add(src)
                break
    print(lst)
    # Check for airports that can reach the target node through one intermediate airport
    for neighbour in listOfNodes(G):
        for neighbour2 in getNeighbours(G, neighbour):
            for destination_airport in getNeighbours(G, neighbour2):
                if destination_airport != node or neighbour2 == node or  neighbour == node or neighbour in lst: continue
                lst.add(neighbour)
                    
    return list(lst)


def alien_attack(G):
    """Aliens have attacked, remove Washington, add a path from Atlanta to Dallas and
    return the updated graph.

    Parameters
    ----------
    G :
        The adjacency list representation of the graph.

    Returns
    -------
        The updated adjacency list representation of the graph.
    """
    removeNode(G, "Washington")
    
    G["Atlanta"].append(("Dallas", 1700))
    G["Dallas"].append(("Atlanta", 1700))
    
    return G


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
    {'Dallas': [('Austin', 200), ('Denver', 780), ('Chicago', 900)], 'Austin': [('Dallas', 200), ('Houston', 160)], 
    'Washington': [('Dallas', 1300), ('Atlanta', 600)], 'Denver': [('Atlanta', 1400), ('Chicago', 1000)], 
    'Atlanta': [('Washington', 600), ('Houston', 800)], 'Chicago': [('Denver', 1000)], 'Houston': [('Atlanta', 800)]}
    '''

    print()
    print("ONE WAY CONNECTION")
    print(one_way_connection(G))
    '''
    SHOULD PRINT:
    [('Dallas', 'Denver'), ('Dallas', 'Chicago'), ('Austin', 'Houston'), ('Washington', 'Dallas'), ('Denver', 'Atlanta')]
    '''

    print()
    print("NEAREST AIRPORT")
    for i in listOfNodes(G):
        print(i,":", nearest_airport(G, i))
    '''
    SHOULD PRINT:
    Dallas : Austin
    Austin : Houston
    Washington : Atlanta
    Denver : Chicago
    Atlanta : Washington
    Chicago : Denver
    Houston : Atlanta
    '''

    print()
    print("CONNECTED WITH NOT MORE THAN ONE INTERMEDIATE AIRPORT")
    print("Dallas :", not_more_than_one_intermediate(G, "Dallas"))
    '''
    SHOULD PRINT:
    Dallas : ['Austin', 'Washington', 'Atlanta']
    '''

    print()
    print("REMOVING WASHINGTON, ADDING PATH FROM ATLANTA TO DALLAS AND DISPLAYING A GRAPH")
    G = alien_attack(G)
    displayGraph(G)
    '''
    SHOULD PRINT:
    {
        'Dallas': [('Austin', 200), ('Denver', 780), ('Chicago', 900), ('Atlanta', 1700)], 
        'Austin': [('Dallas', 200), ('Houston', 160)], 
        'Denver': [('Atlanta', 1400), ('Chicago', 1000)], 
        'Atlanta': [('Houston', 800), ('Dallas', 1700)], 
        'Chicago': [('Denver', 1000)], 
        'Houston': [('Atlanta', 800)]
    }
    '''

# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q2.py