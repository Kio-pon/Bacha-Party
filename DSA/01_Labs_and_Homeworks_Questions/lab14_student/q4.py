from HelperFunctions import *
from q2 import GetShortestPath

def GetShortestDistanceBetweenCities(source, destination):
    """
    Computes the shortest path between two cities using Dijkstra's algorithm.

    Reads the adjacency matrix from `connections.csv` and returns the shortest 
    path from `source` to `destination` as a list of tuples (start_city, end_city, distance), 
    or -1 if no path exists.

    Args:
        source (str): The starting city.
        destination (str): The destination city.


    Returns:
        list or int: Shortest path as a list of tuples (start_city, end_city, distance), 
                     or -1 if no path exists.
    """

    # Read the connections.csv file and create a graph
    import csv
    
    graph = {}
    with open('connections.csv', mode='r') as infile:
        reader = csv.reader(infile)
        
        # Get the list of cities from the header row
        cities = next(reader)[1:]
        
        # Iterate through each row in the CSV
        for row in reader:
            city = row[0]
            graph[city] = []
            
            # Add the connections to the graph
            for i, distance in enumerate(row[1:]):
                if distance != '-1':
                    graph[city].append((cities[i], int(distance)))

    # Call the GetShortestPath function to find the shortest path
    shortest_path = GetShortestPath(graph, source, destination)
    
    # Return the shortest path
    return shortest_path


#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    print(GetShortestDistanceBetweenCities("Islamabad",'Nathiagali'))   
    '''Should print:
    [('Islamabad', 'Murree', 49), ('Murree', 'Nathiagali', 36)]
    '''

    print(GetShortestDistanceBetweenCities('Islamabad', 'Naran'))
    ''' Should print: 
    [('Islamabad', 'Murree', 49), ('Murree', 'Nathiagali', 36), ('Nathiagali', 'Abbottabad', 34), 
     ('Abbottabad', 'Mansehra', 23), ('Mansehra', 'Balakot', 37), ('Balakot', 'Kaghan', 59), 
     ('Kaghan', 'Naran', 22)]
    '''
    
    print(GetShortestDistanceBetweenCities("Islamabad", "Murree"))
    ''' Should print:
    [('Islamabad', 'Murree', 49)]
    '''

# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q4.py