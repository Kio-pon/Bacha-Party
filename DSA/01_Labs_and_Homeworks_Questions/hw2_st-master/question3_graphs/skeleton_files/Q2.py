from Q1 import *


def get_warehouse_connections(graph, wh, option):
    """
    Retrieves a list of connected warehouses based on the given option.

    This function finds all the warehouses that are directly connected to or from 
    the given warehouse in the supply chain graph.

    Parameters:
    graph (dict): The supply chain graph created in Q1, represented as an adjacency map.
    wh (str): The alphanumeric warehouse ID for which connections are being retrieved.
    option (str): A character indicating the type of connections to retrieve:
        - "o" for outbound supply (warehouses receiving shipments from `wh`).
        - "i" for inbound supply (warehouses sending shipments to `wh`).
        - "b" for both inbound and outbound connections (for repeating values, keep only a single reference).

    Returns:
    list: A list of unique warehouse IDs that are connected to the given warehouse.
          If there are no connections, the function returns an empty list.
    """
    o = []
    i = []
    
    # Find warehouse vertex
    v = None
    for k in graph:
        if k[0] == wh:
            v = k
            break
    
    # Return empty list if warehouse not found
    if not v:
        return []
    
    result = []
    
    # Get outbound connections
    if option in ['o', 'b'] and v in graph:
        result = [dest[0] for dest in graph[v]]
    
    # Get inbound connections
    if option in ['i', 'b']:
        inbound = []
        for source, destinations in graph.items():
            if source[0] != wh:  # Skip self-connections
                for dest in destinations:
                    if dest[0] == wh:
                        inbound.append(source[0])
                        break  # Once we find a connection, no need to check more destinations
        
        if option == 'i':
            result = inbound
        elif option == 'b':
            # Add inbound connections that aren't already in result
            result.extend([x for x in inbound if x not in result])
    
    return result


def get_number_of_warehouse_connections(graph, wh, option):
    """
    Computes the number of unique warehouse connections based on the given option.

    This function finds the total number of unique warehouses connected to or from 
    the given warehouse in the supply chain graph.

    Parameters:
    graph (dict): The supply chain graph created in Q1, represented as an adjacency map.
    wh (str): The alphanumeric warehouse ID for which the number of connections is being calculated.
    option (str): A character indicating the type of connections to count:
        - "o" for outbound supply (warehouses receiving shipments from `wh`).
        - "i" for inbound supply (warehouses sending shipments to `wh`).
        - "b" for both inbound and outbound connections (for repeating values, keep only a single reference).

    Returns:
    int: The number of unique warehouses connected to the given warehouse.
         If there are no connections or the warehouse does not exist, the function returns 0.
    """
    return len(get_warehouse_connections(graph, wh, option))


def main():
    G = create_supply_chain('supply_chain.csv')
    f = get_warehouse_connections(G, "W1", 'o')
    print(f)
    f = get_warehouse_connections(G, "W1", 'i')
    print(f)
    f = get_warehouse_connections(G, "W1", 'b')
    print(f)
    f = get_warehouse_connections(G, "W24", 'o')
    print(f)
    f = get_warehouse_connections(G, "W24", 'i')
    print(f)
    f = get_warehouse_connections(G, "W24", 'b')
    print(f)
    l = get_number_of_warehouse_connections(G, "W1", 'b')
    print(l)
    l = get_number_of_warehouse_connections(G, "W24", 'b')
    print(l)


if __name__ == "__main__":
    main()
