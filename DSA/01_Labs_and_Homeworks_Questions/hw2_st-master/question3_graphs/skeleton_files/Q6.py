from Q4 import *

def is_wh_in_graph(g, w):
    """Helper to check if warehouse exists in keys or as a destination"""
    return w in g or any(w == c[0] for k in g for c in g[k])

def search_warehouse(graph, wh):
    """
    Checks if a warehouse exists in the supply chain graph.

    Parameters:
    graph (dict): The supply chain graph represented as an adjacency map.
    wh (str): The alphanumeric warehouse ID to search for.

    Returns:
    bool: True if the warehouse exists in the graph, False otherwise.
    """
    return is_wh_in_graph(graph, wh)

def find_conn_index(g, o, i):
    """Helper to find index of connection if it exists"""
    if o not in g:
        return -1
    for idx, c in enumerate(g[o]):
        if c[0] == i:
            return idx
    return -2

def add_supply_link(graph, warehouse_o, warehouse_i, weight):
    """
    Adds or updates a supply link between two warehouses in the supply chain graph.

    Parameters:
    graph (dict): The supply chain graph represented as an adjacency map.
    warehouse_o (str): The alphanumeric warehouse ID of the origin warehouse.
    warehouse_i (str): The alphanumeric warehouse ID of the destination warehouse.
    weight (tuple): A tuple (Shipment Time, Shipment Cost, Shipping Method) representing the weight of the edge.

    Returns:
    None
    """
    if not is_wh_in_graph(graph, warehouse_o):
        print(f"{warehouse_o} not in the supply chain")
        return
    
    idx = find_conn_index(graph, warehouse_o, warehouse_i)
    
    if idx >= 0:
        # Connection exists, update it
        graph[warehouse_o][idx] = (warehouse_i, weight)
        print("Supply link updated successfully")
    elif idx == -2:
        # Origin exists but no connection to destination
        graph[warehouse_o].append((warehouse_i, weight))
        print("Supply link added successfully")

def main():
    G = create_supply_chain('supply_chain.csv')
    add_supply_link(G, "W1", "W5", (2, 50, "Ground"))
    """
    Expected Output:
    Supply link added successfully
    """
    
    add_supply_link(G, "W1", "W11", (3, 40, "Sea"))
    """
    Expected Output:
    Supply link updated successfully
    """
    
    add_supply_link(G, "W24", "W11", (3, 33.33, "Air"))
    """
    Expected Output:
    W24 is not in the supply chain
    """
    
if __name__ == "__main__":
    main()
