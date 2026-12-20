from Q9 import *
from stack import *

def count_all_supply_chain_connections(graph, warehouse_o, warehouse_i):
    """
    Finds the count of all connections between the origin and the destination warehouses using DFS.

    Parameters:
    graph (dict): The supply chain graph represented as an adjacency map.
    warehouse_o (str): The alphanumeric warehouse ID of the origin vertex.
    warehouse_i (str): The alphanumeric warehouse ID of the destination vertex.

    Returns:
    int: The count of all paths connecting the two warehouses. 
    If there is no such warehouse in the graph, it returns None
    If both warehouse_o and warehouse_i refer to the same warehouse, then the count should be 0
    """
    
    def find_neighbors(g, v):
        """Extract all neighbors of a vertex from the graph"""
        n = []
        for e in g:
            if v in e:
                for nb in g[e]:
                    n.append(nb[0])
        return n
    
    def explore(c, t, p, r):
        """Recursive DFS helper"""
        if c == t:
            r[0] += 1
            return
            
        p.append(c)
        for n in find_neighbors(g, c):
            if n not in p:
                explore(n, t, p.copy(), r)
        p.pop()

    # Initial validation
    if not search_warehouse(graph, warehouse_o) or not search_warehouse(graph, warehouse_i):
        return None
    if warehouse_o == warehouse_i:
        return 0
    
    g = graph
    r = [0]  # result counter
    explore(warehouse_o, warehouse_i, [], r)
    return r[0]

def main():
    G = create_supply_chain('supply_chain.csv')
    print(count_all_supply_chain_connections(G, "W4", "W10"))
    """ Expected Output: 17345 """

    print(count_all_supply_chain_connections(G, "W1", "W11"))
    """ Expected Output: 82892 """
    
    print(count_all_supply_chain_connections(G, "W4", "W4"))
    """ Expected Output: 0 """
    
    print(count_all_supply_chain_connections(G, "W24", "W10"))
    """ Expected Output: None """

if __name__ == "__main__":
    main()
