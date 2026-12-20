from Q3 import *

def get_supply_route_details(graph, warehouse_o, warehouse_i, option):
     """
     Retrieves specific details about the supply route between two warehouses.
     
     Parameters:
     graph (dict): Supply chain graph as adjacency map
     warehouse_o (str): Origin warehouse ID
     warehouse_i (str): Destination warehouse ID
     option (str): Detail to retrieve - "time", "cost", or "mode"
     
     Returns: The requested detail or None/(-1) if not applicable
     """
     o = {'time': 2, 'cost': 3, 'mode': 4}
     
     # Early return if origin warehouse doesn't exist or option invalid
     if warehouse_o not in [v.split('-')[0] for v in graph.keys()] or option not in o:
          return None
     
     # Check for connection and return detail if exists
     for e in list_of_incident_edges(graph, warehouse_o):
          if e[1] == warehouse_i:
               return e[o[option]]
     
     return -1

def main():
     g = create_supply_chain('supply_chain.csv')
     
     for w, o in [("W1", "W11", "time"), ("W1", "W11", "cost"), 
                    ("W1", "W11", "mode"), ("W1", "W13", "time"), 
                    ("W34", "W14", "cost")]:
          print(get_supply_route_details(g, w, o))

if __name__ == "__main__":
     main()
