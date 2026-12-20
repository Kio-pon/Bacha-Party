from Q6 import *

def check_exists(g, w):
    """Check if warehouse exists in graph"""
    return search_warehouse(g, w)

def valid_dest(g, d):
    """Validate destination warehouse exists"""
    return search_warehouse(g, d)

def add_warehouse(graph, warehouse_o, tr_trust, warehouse_i, weight):
    """
    Adds a new warehouse to the supply chain graph, having one new link with an existing warehouse.

    If the warehouse already exists in the graph, it prints an error message.
    If the destination warehouse, i.e., warehouse_i does not exist, the new warehouse cannot be added, so it 
    prints an error message accordingly.
    Otherwise, it creates a new entry for the warehouse with the given transit trust percentage 
    and an initial connection to another warehouse, and prints a success message, as shown in the example below.

    Parameters:
    graph (dict): The supply chain graph represented as an adjacency map.
    warehouse_o (str): The alphanumeric warehouse ID of the new warehouse to be added.
    tr_trust (float): The transit trust percentage of the new warehouse.
    warehouse_i (str): The alphanumeric warehouse ID of the connecting warehouse to the new one.
    weight (tuple): A tuple (Shipment Time, Shipment Cost, Shipping Method) representing the weight of the edge.

    Returns:
    None
    """
    if check_exists(graph, warehouse_o):
        print('The warehouse already exists')
    elif not valid_dest(graph, warehouse_i):
        print('The destination warehouse does not exist')
    else:
        graph[(warehouse_o, tr_trust)] = (warehouse_i, weight)
        print('The warehouse was added successfully')

def main():
    g = create_supply_chain('supply_chain.csv')
    add_warehouse(g, "W21", 100.0, "W1", (3, 129.96, "Ground"))
    add_warehouse(g, "W11", 100.00, "W1", (4, 99.96, "Air"))
    add_warehouse(g, "W24", 100.00, "W25", (4, 99.96, "Sea"))

if __name__ == "__main__":
    main()
