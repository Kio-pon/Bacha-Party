from Q11 import *

def e(g):
    """Count edges in graph"""
    c = 0
    for i in g:
        c += len(g[i])
    return c

def v(g):
    """Count vertices in graph"""
    return len(g)

def is_dir(g):
    """Check if graph is directed"""
    for i in g:
        for j in g[i]:
            if i not in g.get(j, []):
                return True
    return False

def calc_d(g, e, v):
    """Calculate density based on graph type"""
    if is_dir(g):
        return e / (v * (v - 1))
    return 2 * e / (v * (v - 1))

def get_type(d):
    """Determine graph type based on density"""
    if d == 0: return f"{d}\nDisconnected Graph"
    if d == 1: return f"{d}\nFully Connected Graph"
    if d < 0.5: return f"{d}\nRelatively Sparse Graph"
    return f"{d}\nRelatively Dense Graph"

def graph_density(graph):
    """
    Calculates the graph density and categorizes the connectivity of the supply chain.
    
    Parameters:
    graph (dict): The supply chain graph represented as an adjacency map.

    Returns:
    None: Prints the calculated graph density and connectivity category.
    """
    n = v(graph)
    m = e(graph)
    d = calc_d(graph, m, n)
    print(get_type(d))

def main():
    G = create_supply_chain('supply_chain.csv')
    graph_density(G)

    """ Expected Output: 
    0.22105263157894736
    Relatively Sparse Graph
    """

if __name__ == "__main__":
    main()
