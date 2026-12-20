from Q8 import *

def find_wh(g, w):
    """Find warehouse in graph and return its key"""
    for k in g:
        if w in k:
            return k
    return None

def connected_links(g, w):
    """Find all links connected to a warehouse"""
    l = []
    for s in g:
        for d in g[s]:
            if w in s or w in d:
                l.append((s, d))
    return l

def remove_warehouse(graph, warehouse):
    """
    Removes a warehouses from the supply chain graph, along with its connected supply links.

    If the specified warehouse does not exist in the graph, the function prints an error message. 
    Otherwise, removes the warehouse passed as argument, and all its connections from the graph,
    and the function prints a success message, as specified in the example below.

    Parameters:
    graph (dict): The supply chain graph represented as an adjacency map.
    warehouse (str): The alphanumeric warehouse ID of the warehouse to be removed.
    
    Returns:
    None
    """
    k = find_wh(graph, warehouse)
    if not k:
        print(warehouse, 'is not in the supply chain')
        return
        
    # Remove all connected links
    for s, d in connected_links(graph, warehouse):
        remove_supply_link(graph, s[0], d[0])
    
    # Remove warehouse
    if k in graph:
        del graph[k]
    print(warehouse, 'is successfully removed from the supply chain')


def main():
    G = create_supply_chain('supply_chain.csv')
    remove_warehouse(G, "W1")
    remove_warehouse(G, "W24")

if __name__ == "__main__":
    main()
