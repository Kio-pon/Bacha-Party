from Q12 import *

def _process_graph(g, comp_func):
    """Helper function to process graph and find extremum based on comparison function"""
    if len(g) == 0: return -1
    v, w = next(iter(g))
    for i in g:
        if comp_func(i[1], v):
            v, w = i[1], i[0]
    return (w, v)

def find_best_warehouse(graph):
    """
    Identifies the best-performing warehouse based on the highest transit trust factor.
    
    Parameters:
    graph (dict): The supply chain graph represented as an adjacency list.
    
    Returns:
    tuple: The warehouse with the highest transit trust factor. If empty, returns -1.
    """
    return _process_graph(graph, lambda x, y: x > y)

def find_worst_warehouse(graph):
    """
    Identifies the worst-performing warehouse based on the lowest transit trust factor.
    
    Parameters:
    graph (dict): The supply chain graph represented as an adjacency list.
    
    Returns:
    tuple: The warehouse with the lowest transit trust factor. If empty, returns -1.
    """
    return _process_graph(graph, lambda x, y: x < y)

def main():
    G = create_supply_chain('supply_chain.csv')
    print(find_best_warehouse(G))
    """
    Expected Output: ('W10', 94.39)
    """
    
    print(find_worst_warehouse(G))
    """ 
    Expected Output: ('W11', 70.81)
    """

if __name__ == "__main__":
    main()
