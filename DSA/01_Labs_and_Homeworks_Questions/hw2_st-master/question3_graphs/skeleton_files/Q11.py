from Q10 import *

def e(g, w, o):
    """Calculate metric for warehouse"""
    m = {"time": 0, "cost": 1}
    t, c = 0, 0
    for k in g:
        if w in k:
            i = m[o]
            t = sum([s[1][i] for s in g[k]])
            c = len(g[k])
            return t / c

def f(w, a, g, o):
    """Check if warehouse exceeds threshold"""
    v = e(g, w, o)
    return v > a if v else False

def find_bottlenecks(graph, threshold, option):
    """
    Identifies warehouses that are causing bottlenecks in the supply chain.

    Parameters:
    graph (dict): The supply chain graph represented as an adjacency map.
    threshold (float): The threshold value for identifying bottlenecks.
    option (str): Either "time" for Shipment Time or "cost" for Shipment Cost.

    Returns:
    list: A list of warehouse IDs that are causing bottlenecks.
    """
    r = []
    for k in graph:
        w = k[0]
        if w not in r and f(w, threshold, graph, option):
            r.append(w)
    return sorted(r)

def main():
    G = create_supply_chain('supply_chain.csv')
    print(find_bottlenecks(G, 5, "time"))
    print(find_bottlenecks(G, 20, "time"))
    print(find_bottlenecks(G, 330.00, "cost"))
    print(find_bottlenecks(G, 1500.00, "cost"))

if __name__ == "__main__":
    main()
