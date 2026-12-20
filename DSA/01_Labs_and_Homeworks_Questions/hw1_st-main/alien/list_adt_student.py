def create_list(size):
    """
    Creates a deque-like data structure with a fixed-size list.

    Parameters:
    - size: The fixed size of the deque.

    Returns:
    A dictionary representing the deque:
    {
        'size': size,    # Fixed size of the deque
        'data': [None] * size,    # List to store elements
        'n': 0,    # Number of elements in the deque
        'i': 0    # Index for circular storage of elements
    }
    """
    return { 'size': size, 'data': [None] * size, 'n': 0 , 'i':0}


def is_empty(listADT):
    """
    Checks if the deque is empty.

    Parameters:
    - listADT: The deque data structure.

    Returns:
    True if the deque is empty, False otherwise.
    """

    return listADT['n'] == 0

def is_full(listADT):
    """
    Checks if the deque is full.

    Parameters:
    - listADT: The deque data structure.

    Returns:
    True if the deque is full, False otherwise.
    """
    return listADT['n'] == listADT['size']
    


def get(i, listADT):
    """
    Gets the element at the specified index in the deque.

    Parameters:
    - i: The index of the element to retrieve.
    - listADT: The deque data structure.

    Returns:
    The element at the specified index.
    """
    # Fixed: Accessing the element from 'data' list instead of the dict itself.
    return listADT["data"][i]


def set(i, e, listADT):
    """
    Sets the element at the specified index in the deque.

    Parameters:
    - i: The index of the element to set.
    - e: The element to be set.
    - listADT: The deque data structure.
    """
    # Fixed: Setting element in the 'data' list.
    listADT["data"][i] = e


def length(listADT):
    """
    Gets the number of elements in the deque.

    Parameters:
    - listADT: The deque data structure.

    Returns:
    The number of elements in the deque.

    """
    return listADT['n']

    def add(i, e, listADT):
        """
        Adds an element at the specified index in the deque.

        Parameters:
        - i: The index at which to add the element.
        - e: The element to be added.
        - listADT: The deque data structure.
        """
        if is_full(listADT):
            return "List is full"
        
        if i < 0 or i > listADT["n"]:
            return "Invalid index"
        
        # Shift elements to the right to make space for the new element
        for j in range(listADT["n"], i, -1):
            listADT["data"][j % listADT["size"]] = listADT["data"][(j - 1) % listADT["size"]]
        
        # Insert the new element
        listADT["data"][i % listADT["size"]] = e
        listADT["n"] += 1


    def remove(i, listADT):
        """
        Removes the element at the specified index in the deque.

        Parameters:
        - i: The index of the element to remove.
        - listADT: The deque data structure.
        """
        if is_empty(listADT):
            return "List is empty"
        
        if i < 0 or i >= listADT["n"]:
            return "Invalid index"
        
        # Store the element to be removed
        elem = listADT["data"][i % listADT["size"]]
        
        # Shift elements to the left to fill the gap
        for j in range(i, listADT["n"] - 1):
            listADT["data"][j % listADT["size"]] = listADT["data"][(j + 1) % listADT["size"]]
        
        # Clear the last element slot
        listADT["data"][(listADT["i"] + listADT["n"] - 1) % listADT["size"]] = None
        listADT["n"] -= 1
        return elem


    def insert_last(e, listADT):
        """
        Inserts an element at the last position in the deque.

        Parameters:
        - e: The element to be inserted.
        - listADT: The deque data structure.
        """
        if is_full(listADT):
            return "List is full"
        
        # Insert element at the end using circular indexing
        listADT["data"][(listADT["i"] + listADT["n"]) % listADT["size"]] = e
        listADT["n"] += 1


    def remove_last(listADT):
        """
        Removes the last element from the deque.

        Parameters:
        - listADT: The deque data structure.
        """
        if is_empty(listADT):
            return "List is empty"
        
        # Calculate the index of the last element
        last_index = (listADT["i"] + listADT["n"] - 1) % listADT["size"]
        
        # Remove the last element
        listADT["data"][last_index] = None
        listADT["n"] -= 1


    def insert_first(e, listADT):
        """
        Inserts an element at the first position in the deque.

        Parameters:
        - e: The element to be inserted.
        - listADT: The deque data structure.
        """
        if is_full(listADT):
            return "List is full"
        
        # Insert element at the start of the deque
        listADT["i"] = (listADT["i"] - 1) % listADT["size"]
        listADT["data"][listADT["i"]] = e
        listADT["n"] += 1


    def remove_first(listADT):
        """
        Removes the first element from the deque.

        Parameters:
        - listADT: The deque data structure.
        """
        if is_empty(listADT):
            return "List is empty"
        
        # Remove the first element by clearing its slot
        listADT["data"][listADT["i"]] = None
        
        # Update the start index
        listADT["i"] = (listADT["i"] + 1) % listADT["size"]
        listADT["n"] -= 1


    def get_first(listADT):
        """
        Gets the first element from the deque.

        Parameters:
        - listADT: The deque data structure.

        Returns:
        The first element in the deque.
        """
        if is_empty(listADT):
            return "List is empty"
        
        # Return the first element using the circular index 'i'
        return listADT["data"][listADT["i"]]


    def get_last(listADT):
        """
        Gets the last element from the deque.

        Parameters:
        - listADT: The deque data structure.

        Returns:
        The last element in the deque.
        """
        if is_empty(listADT):
            return "List is empty"
        
        # Return the last element using circular indexing
        return listADT["data"][(listADT["i"] + listADT["n"] - 1) % listADT["size"]]
