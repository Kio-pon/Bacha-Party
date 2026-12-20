from Q7 import *

def check_exists(g, w):
    """Check if warehouse exists in graph"""
    return search_warehouse(g, w)

def check_link(g, o, i):
    """Check if direct link exists between warehouses"""
    return is_connected(g, o, i)

def find_and_remove(g, o, i):
    """Find and remove connection between warehouses"""
    for n in g:
        if o in n:
            for e in g[n]:
                if i in e:
                    g[n].remove(e)
                    return True
    return False

def remove_supply_link(graph, warehouse_o, warehouse_i):
    """
    Removes a supply link between two warehouses in the supply chain graph.

    Parameters:
    graph (dict): The supply chain graph represented as an adjacency map.
    warehouse_o (str): The alphanumeric warehouse ID of the origin warehouse.
    warehouse_i (str): The alphanumeric warehouse ID of the destination warehouse.

    Returns:
    None
    """
    if not check_exists(graph, warehouse_o):
        print(f"{warehouse_o} is not in the supply chain")
    elif not check_exists(graph, warehouse_i):
        print(f"{warehouse_i} is not in the supply chain")
    elif not check_link(graph, warehouse_o, warehouse_i):
        print(f"{warehouse_i} is not linked to {warehouse_o}")
    else:
        find_and_remove(graph, warehouse_o, warehouse_i)
        print('Supply link removed successfully')

def main():
    G = create_supply_chain('supply_chain.csv')
    remove_supply_link(G, "W1", "W11")
    remove_supply_link(G, "W1", "W5")
    remove_supply_link(G, "W24", "W11")
      
if __name__ == "__main__":
    main()
