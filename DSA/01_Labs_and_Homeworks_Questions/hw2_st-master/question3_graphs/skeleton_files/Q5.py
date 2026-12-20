from Q4 import *
import math 

def get_cheapest_outgoing_supply_route(graph, wh):
    """Finds the cheapest outgoing supply route from a given warehouse."""
    d, f, m = None, False, float('inf')
    
    for s in graph:
        if wh == s[0]:
            f = True
            for t in graph[s]:
                c = get_supply_route_details(graph, wh, t[0], 'cost')
                if c < m:
                    m, d = c, t[0]
    
    return (wh, d) if f and d else None

def get_cheapest_incoming_supply_route(graph, wh):
    """Finds the cheapest incoming supply route for a given warehouse."""
    s, f, m = None, False, float('inf')
    
    for o in graph:
        for t in graph[o]:
            if wh == t[0]:
                f = True
                c = get_supply_route_details(graph, o[0], wh, 'cost')
                if c < m:
                    m, s = c, o[0]
    
    return (s, wh) if f and s else None

def get_expensive_outgoing_supply_route(graph, wh):
    """Finds the most expensive outgoing supply route from a given warehouse."""
    d, f, m = None, False, float('-inf')
    
    for s in graph:
        if wh == s[0]:
            f = True
            for t in graph[s]:
                c = get_supply_route_details(graph, wh, t[0], 'cost')
                if c > m:
                    m, d = c, t[0]
    
    return (wh, d) if f and d else None

def get_expensive_incoming_supply_route(graph, wh):
    """Finds the most expensive incoming supply route for a given warehouse."""
    s, f, m = None, False, float('-inf')
    
    for o in graph:
        for t in graph[o]:
            if wh == t[0]:
                f = True
                c = get_supply_route_details(graph, o[0], wh, 'cost')
                if c > m:
                    m, s = c, o[0]
    
    return (s, wh) if f and s else None

def main():
    G = create_supply_chain('supply_chain.csv')
 
    r = get_cheapest_outgoing_supply_route(G, "W14")
    print(r)
    
    r = get_cheapest_outgoing_supply_route(G, "W24")
    print(r)

    r = get_expensive_outgoing_supply_route(G, "W14")
    print(r)

    r = get_expensive_outgoing_supply_route(G, "W24")
    print(r)

    r = get_cheapest_incoming_supply_route(G, "W14")
    print(r)

    r = get_cheapest_incoming_supply_route(G, "W24")
    print(r)

    r = get_expensive_incoming_supply_route(G, "W14")
    print(r)

    r = get_expensive_incoming_supply_route(G, "W24")
    print(r)

if __name__ == "__main__":
    main()
