def IsEmpty(queue):
    """
    Checks if the queue is empty.

    Args:
        queue (list): The queue to check.

    Returns:
        bool: True if the queue is empty, False otherwise.
    """

    return queue == []

def EnQueue(queue, item, priority):
    """
    Adds or updates an item with the specified priority in the queue.

    Args:
        queue (list): A list of (item, priority) tuples.
        item (any): The item to add or update.
        priority (int): The item's priority.

    Returns:
        None
    """

    for index, (existing_item, _) in enumerate(queue): queue[index] = (item, priority) if existing_item == item else queue[index] ; return None
    queue.append((item, priority))


def DeQueue(queue):
    """
    Removes and returns the key with the minimum priority.

    Args:
        queue (list): A list of (key, priority) tuples.

    Returns:
        any: The key with the minimum priority.
    """

    # WRITE YOUR CODE HERE

    min_index , min_priority = 0 , queue[0][1]
    for i in range(1, len(queue)): min_priority , min_index = (queue[i][1] , i) if queue[i][1] < min_priority else (min_priority , min_index)
    return queue.pop(min_index)[0] 


#############################################################################
# Let's test your code... Run your code file and check manually whether the #
# code is running as expected...                                            #
#############################################################################
if __name__ == "__main__":
    queue = []
    EnQueue(queue,'A',1)
    EnQueue(queue,'B',2)
    EnQueue(queue,'C',3)
    EnQueue(queue,'D',4)
    EnQueue(queue,'E',5)
    EnQueue(queue,'F',6)
    EnQueue(queue,'G',7)
    print(queue)            # Should print: [('A', 1), ('B', 2), ('C', 3), ('D', 4), ('E', 5), ('F', 6), ('G', 7)]
    print(DeQueue(queue))   # Should print: A
    print(queue)            # Should print: [('B', 2), ('C', 3), ('D', 4), ('E', 5), ('F', 6), ('G', 7)]
    print(DeQueue(queue))   # Should print: B
    print(queue)            # Should print: [('C', 3), ('D', 4), ('E', 5), ('F', 6), ('G', 7)]

    print('-------------------------------------------------------------------')

    queue = []
    EnQueue(queue, 'A', 10)
    EnQueue(queue, 'B', 2)
    EnQueue(queue, 'C', 5)
    
    print(queue)            # Should print: [('A', 10), ('B', 2), ('C', 5)]
    print(DeQueue(queue))   # Should print: B
    print(queue)            # Should print: [('A', 10), ('C', 5)]
    print(DeQueue(queue))   # Should print: C
    print(queue)            # Should print: [('A', 10)]

# Testing For all testcases 
# In order to test your function, type the following command on the terminal:
# pytest tests/test_q1.py