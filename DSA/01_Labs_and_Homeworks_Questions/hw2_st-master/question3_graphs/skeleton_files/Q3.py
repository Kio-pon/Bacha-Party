from Q2 import *

def list_of_incident_edges(G, wh):
    """
        Retrieves the list of edges incident to a given warehouse in the supply chain graph.
        
        Parameters:
        G (dict): The supply chain graph represented as an adjacency map.
        wh (str): The alphanumeric warehouse ID for which incident edges are being retrieved.
        
        Returns:
        list: A list of tuples representing incident edges.
    """
    e = []
    for k in G:
        if wh in k:
            return [(k[0], i[0], i[1][0], i[1][1], i[1][2]) for i in G[k]]
    return e

def is_connected(graph, warehouse_o, warehouse_i):
    """
        Checks if there is a direct connection between two warehouses in the supply chain graph.
        
        Parameters:
        graph (dict): The supply chain graph represented as an adjacency map.
        warehouse_o (str): The alphanumeric warehouse ID of the origin vertex.
        warehouse_i (str): The alphanumeric warehouse ID of the destination vertex.
        
        Returns:
        bool: True if there is a direct connection, False otherwise.
    """
    if warehouse_o == warehouse_i: return False
    e = list_of_incident_edges(graph, warehouse_o)
    return any(d[1] == warehouse_i for d in e)

def if_disconnected(graph, warehouse_o, warehouse_i):
    """
        Finds the fastest alternate shipping route between two warehouses.
        
        Parameters:
        graph (dict): The supply chain graph represented as an adjacency map.
        warehouse_o (str): The alphanumeric warehouse ID of the origin vertex.
        warehouse_i (str): The alphanumeric warehouse ID of the destination vertex.
        
        Returns:
        tuple or None or int: Fastest alternate edge, None if warehouses don't exist, -1 if no alternate exists.
    """
    if sum(1 for k in graph if warehouse_o in k) == 0: return None
    if not is_connected(graph, warehouse_o, warehouse_i): return None
    
    e = list_of_incident_edges(graph, warehouse_o)
    m = next((d[4] for d in e if d[1] == warehouse_i), None)
    
    a = None
    t = float('inf')
    
    for d in e:
        if d[1] != warehouse_i and d[4] == m and d[2] < t:
            t = d[2]
            a = d
            
    return a if a else -1

def main():
    G = create_supply_chain('supply_chain.csv')
    print(is_connected(G, "W1", "W11"))
    print(is_connected(G, "W1", "W15"))
    print(is_connected(G, "W1", "W1"))
    print(is_connected(G, "W1", "W24"))
    print(if_disconnected(G, "W15", "W5"))
    print(if_disconnected(G, "W24", "W5"))
    print(if_disconnected(G, "W1", "W11"))

if __name__ == "__main__":
    main()
