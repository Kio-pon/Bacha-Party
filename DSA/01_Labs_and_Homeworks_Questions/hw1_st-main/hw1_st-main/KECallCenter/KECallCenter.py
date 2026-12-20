# DO NOT CHANGE THIS FUNCTION
# Create a basic queue
def create_queue(size: int) -> dict:
    """
    Description: Creates and initializes a basic queue with a specified size.
    Parameters: size - an integer representing the size of the queue.
    Return: A dictionary representing the initialized queue.
    """
    return {
        "data": [None] * size,  # list of elements
        "front": -1,  # index of the first element in the queue
        "rear": -1,  # index of the last element in the queue
        "n": 0,  # number of elements in the queue
        "size": size,  # size of the queue
    }


# DO NOT CHANGE THIS FUNCTION
# Create Agent Priority Queues
def create_agents_queue(categories: list, sizes: list) -> dict:
    """Description: Creates and initializes a dictionary containing keys as call category
                 and value as a priority queue with a specified size.
                 Each element in the queue is a tuple consisting of data and priority.
    Parameters: categories - list of strings containing call categories ,sizes - list of integers containing the respective size of the priority queue.
    Return: A dictionary representing the initialized priority queue.
    """
    return {category: create_queue(size) for category, size in zip(categories, sizes)}


# Create Call Priority Queues
def create_call_queues(categories, size):
    """Description: Creates and initializes a dictionary containing keys as call categories
                 and value as a priority queue with a specified size.
                 Each element in the queue is a tuple consisting of data and priority.
    Parameters: categories - list of strings containing call categories ,size - integer containing the respective size of the priority queue.
    Return: A dictionary representing the initialized priority queue.
    """
    return {category: create_queue(size) for category in categories}


# Check if the queue is full
def is_full(queue: dict) -> bool:
    """
    Description: Checks if the given queue is full (reached its maximum capacity).
    Parameters: queue - a dictionary representing the queue.
    Return: True if the queue is full, False otherwise.
    """
    return queue['n'] == queue['size']


# Check if the queue is empty
def is_empty(queue: dict) -> bool:
    """
    Description: Checks if the given queue is empty (contains no elements).
    Parameters: queue - a dictionary representing the queue.
    Return: True if the queue is empty, False otherwise.
    """
    return queue['n']==0

# Add an element to the rear of the queue
def enqueue(queue: dict, item):
    """
    Description: Adds an element with the value 'val' to the rear of the queue.
    Parameters: queue - a dictionary representing the queue, val - the value to be added to the queue.
    """
    # Check if the queue is full; if yes, do not add the item.
    if is_full(queue):
        print('Queue is full')
        return

    # If the queue is empty, initialize the front pointer.
    if is_empty(queue):
        queue['front'] = 0

    size = queue['size']

    # Calculate the next rear position in a circular manner and insert the item.
    queue['rear'] = (queue['rear'] + 1) % size
    queue['data'][queue['rear']] = item

    queue['n'] += 1


# Remove and return the element from the front of the queue
def dequeue(queue: dict):
    """
    Description: Removes and returns the element from the front of the queue.
    Parameters: queue - a dictionary representing the queue.
    Return: The element from the front of the queue.
    """
    if is_empty(queue):
        print('Queue is empty')
        return
    
    front = queue['front']
    size = queue['size']
    item = queue['data'][front]

    # Clear the position of the dequeued element
    queue['data'][front] = None
    queue['n'] -= 1

    # If the queue becomes empty, reset front and rear pointers
    if queue['n'] == 0:
        queue['front'] = -1
        queue['rear'] = -1
    else:
        queue['front'] = (front + 1) % size
    return item

# Return the element at the front of the queue without removing it
def peek(queue: dict):
    """
    Description: Returns the element at the front of the queue without removing it.
    Parameters: queue - a dictionary representing the queue.
    Return: The element at the front of the queue.
    """
    return queue["data"][queue["front"]]

# NEW: Helper function to get the minimum priority in a queue
def get_min_priority(queue: dict):
    # Check if the queue exists and is not empty
    if not queue or is_empty(queue):
        return None

    # Retrieve current queue parameters
    front = queue["front"]
    size = queue["size"]
    n = queue["n"]

    # Initialize the minimum priority using the first element's priority
    min_priority = queue["data"][front][0]

    # Iterate through the rest of the elements in the circular queue
    for i in range(1, n):

        idx = (front + i) % size

        # Retrieve the current element's priority
        curr_priority = queue["data"][idx][0]

        # Update the minimum priority if a lower value is found
        if curr_priority < min_priority:
            min_priority = curr_priority

    return min_priority

# Add an element with priority to the priority queue
def enqueue_priority(priority_queue: dict, item, priority: int):
    """
    Description: Adds an element with the value 'val' and the specified priority to the priority queue.
    Parameters: queue - a dictionary representing the priority queue, val - the value to be added to the queue,
                priority - the priority of the element.
    """
    # Simply enqueue the tuple without ordering by priority.
    enqueue(priority_queue, (priority, item))





# Remove and return the element with the minimum priority from the priority queue
def dequeue_priority(priority_queue: dict):
    """
    Description: Removes and returns the element with the minimum priority from the priority queue.
    Parameters: queue - a dictionary representing the priority queue.
    Return: The element with the minimum priority from the priority queue.
    """
    if is_empty(priority_queue):
        print('Queue is empty')
        return

    n = priority_queue["n"]
    front = priority_queue["front"]
    size = priority_queue["size"]

    # Find index of element with minimum priority
    min_index = front
    min_priority = priority_queue["data"][front][0]
    for i in range(1, n):
        idx = (front + i) % size
        if priority_queue["data"][idx][0] < min_priority:
            min_priority = priority_queue["data"][idx][0]
            min_index = idx

    # Retrieve the element to return
    min_elem = priority_queue["data"][min_index]

    # Shift elements from min_index to rear
    cur = min_index
    while cur != priority_queue["rear"]:
        nxt = (cur + 1) % size
        priority_queue["data"][cur] = priority_queue["data"][nxt]
        cur = nxt

    # Clear the last element and update the rear pointer
    priority_queue["data"][priority_queue["rear"]] = None
    priority_queue["n"] -= 1

    if priority_queue["n"] == 0:
        priority_queue["front"] = -1
        priority_queue["rear"] = -1
    else:
        priority_queue["rear"] = (priority_queue["rear"] - 1 + size) % size

    return min_elem[1]

# Return the element with the minimum priority from the priority queue without removing it
def peek_priority(priority_queue: dict):
    """
    Description: Returns the element with the minimum priority from the priority queue without removing it.
    Parameters: queue - a dictionary representing the priority queue.
    Return: The element with the minimum priority from the priority queue.
    """
    # Check if the priority queue is empty; if yes, output a message and return None.
    if is_empty(priority_queue):
        print('Queue is empty')
        return None
    # Retrieve the current number of elements, the front index, and the total size of the queue.
    n = priority_queue["n"]
    front = priority_queue["front"]
    size = priority_queue["size"]
    
    # Initialize the minimum element with the element at the front of the queue.
    min_elem = priority_queue["data"][front]
    
    # Iterate through the rest of the elements in the circular queue.
    for i in range(1, n):
        # Calculate the current index using circular arithmetic.
        idx = (front + i) % size
        # If the current element's priority is lower than the current minimum's priority, update min_elem.
        if priority_queue["data"][idx][0] < min_elem[0]:
            min_elem = priority_queue["data"][idx]
    
    # Return the item component (ignoring the priority) of the element with the lowest priority.
    return min_elem[1]


def handle_calls(call_queues, agent_queues, call_log):
    """
    Description: Simulates a call center scenario where calls are processed by agents based on their availability and call type.
    Type: Function
    Parameters: call_queues - a dictionary representing the call queue one for each call category,
                agent_queues - a dictionary representing the agent priority queues one for each call category.
                call_log - a dictionary representing the call logs as they are processed.
    Return: None , Modifies the call_log in place
    """
    # Simulation parameters
    Simulation = True
    currentTime = 0

    while Simulation:
        # provide your implementation here
        # Go through each  category.
        for cat in call_queues:

            # Get the list of calls and available agents for this category.
            calls, agents = call_queues[cat], agent_queues[cat]

            # While both an agent is free and a call is waiting.
            while (get_min_priority(agents) is not None and get_min_priority(agents) <= currentTime and not is_empty(calls) and get_min_priority(calls) is not None and get_min_priority(calls) <= currentTime and not is_empty(agents)):

            # Dequeue one call and one agent.
                call, agent = dequeue_priority(calls), dequeue_priority(agents)

                # Extract information from the call.
                arrival_time, customer_name, call_duration = call[0:3]

                finish_time = currentTime + call_duration
                delay = currentTime - arrival_time

                # save the call in the log.
                enqueue(call_log, (customer_name, cat, agent, arrival_time + delay, finish_time, delay))

                # Put the agent back with a new time.
                enqueue_priority(agents, agent, finish_time)

        # Increase the simulation clock.
        currentTime += 1

        # Continue simulation if there are remaining calls.
        Simulation = any(not is_empty(queue) for queue in call_queues.values())


# Main simulation function
def simulate_call_center(filename):
    """Description: Main Simulation function to read input data from a file, initialize agent and call queues, simulate call processing using CallSimulator, and return the call log data.
    Parameters: filename - the name of the file containing input data.
    Return: A list representing the call log data.
    """

    # Read input data from the file
    # First line contains the list of agents separated by spaces
    # Second line contains the number of calls to be processed
    # Populate the call queue with call details from the remaining lines contain the call details (start time, caller name, call duration) separated by spaces

    # provide your implementation here

    # Read the file
    with open(filename) as f:
        lines = f.readlines()
   
    # Get the categories and agents
    categories =  lines[0].strip().split()
    agents = [int(x) for x in lines[1].strip().split()]

    # Get the agents for each category
    agents_groups = [line.strip().split() for line in lines[2:5]]

    # Create the agent queues
    agent_queues = create_agents_queue(categories, agents)
    for category, group in zip(categories, agents_groups):
        for agent in group:
            enqueue_priority(agent_queues[category], agent, 0)
    
    # Get the number of calls
    num_calls = int(lines[5].strip())

    # Create the call queues
    call_queues = create_call_queues(categories, num_calls)

    # Add the calls to the queues
    for i in range(num_calls):
        complain = lines[6+i].strip().split()
        complain = [int(x) if x.isnumeric() else x for x in complain]
        enqueue_priority(call_queues[complain[3]] , complain , complain[0])

    # Create the call log
    call_log = create_queue(num_calls)

    # Simulate call processing using CallSimulator
    handle_calls(call_queues, agent_queues, call_log)

    # Return the call log data as a list
    return call_log["data"]


