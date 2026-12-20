def initialize_queues(M, N):
    """
    Initializes the priority queue structure using a single array Q divided into N segments.

    Parameters:
    M (int): Total size of the queue Q.
    N (int): Number of priority queues (segments).

    Returns:
    tuple: A tuple (Q, F, R)
        Q (list): Main array of size M initialized with None.
        F (list): List of front indices for each priority queue.
        R (list): List of rear indices for each priority queue.
    """

    # WRITE YOUR CODE HERE
    pass


def insert_job(Q, F, R, job, priority, M, N):
    """
    Inserts a job into the appropriate priority queue.

    Parameters:
    Q (list): The main job queue.
    F (list): The front pointers for each queue.
    R (list): The rear pointers for each queue.
    job (str): The job identifier to insert (e.g., "R1", "O2").
    priority (int): The priority level (1 to N).
    M (int): Total size of Q.
    N (int): Total number of priority queues.

    Returns:
    None
    """

    # WRITE YOUR CODE HERE
    pass


def delete_job(Q, F, R, M, N):
    """
    Deletes one job from the highest priority non-empty queue.

    Parameters:
    Q (list): The main job queue.
    F (list): The front pointers for each queue.
    R (list): The rear pointers for each queue.
    N (int): Total number of priority queues.

    Returns:
    None
    """

    # WRITE YOUR CODE HERE
    pass


def main(filename):
    """
    Main function to read input from a file and simulate the priority queue operations.

    Input file format:
    - First line: M N Op (space-separated integers)
      where M = total size, N = number of queues, Op = number of operations
    - Next Op lines:
      INSERT <job_id> <priority>
      or
      DELETE

    Parameters:
    filename (str): Path to the input file.

    Returns:
    tuple: Final state of the system as (Q, F, R)
    """

    # WRITE YOUR CODE HERE
    pass


print(main('inputs/input1.txt'))