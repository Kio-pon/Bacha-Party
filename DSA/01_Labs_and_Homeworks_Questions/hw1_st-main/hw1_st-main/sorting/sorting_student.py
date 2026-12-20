def initialize_matrix(n: int) -> list[list[int]]:
    """
    A  function that takes an integer n as an argument and returns a 2D array of size n x n with each cell containing None values.
    """
    # Create a 2D list of size n x n filled with None values using list comprehension
    return [[None for _ in range(n)] for _ in range(n)]


def length(arr: list[int]) -> int:
    """
    A function that takes a single-dimensional array, arr, as an argument and returns the count of valid data items in it, i.e., the non-None values.
    """

    # Count the number of non-None values in the array
    count = 0
    for i in arr:
        if i is not None:
            count+=1
    return count



def divide_chunks(arr: list[int], chunk_size: int) -> list[list[int]]:
    """
    A fruitful function that takes an array and chunk size as arguments and divides the array into chunks of size k.
    """

    # a recursive fucntion which Creates a single chunk of specified size starting from given index
    def chunk_maker(index : int , need : int):
        # check if index is less than length of array and need is greater than 0
        if index < length(arr) and need > 0:

            # build up a chunk
            incomplete_chunks , next_index = chunk_maker(index + 1 , need - 1 )
            return ([arr[index]] + incomplete_chunks , next_index)
        

        return ([] , index) # base case return empty list when need is less than 0 or index is greater than length of array
    
    # a recursive function which Combines all chunks into a list of lists
    def chunk_combiner(index : int):
        if index < length(arr):

            # make one complete chunk
            complete_chunk , index = chunk_maker(index , chunk_size)

            # combine the chunks and return
            return [complete_chunk] + chunk_combiner(index)
        
        return [[]] # base case return empty nested list when index is greater than length of array
    
    # call the function with index 0
    return chunk_combiner(0)



def selection_sort(arr: list[int]) -> None:
    """
    A void function that takes an array and sorts it in descending order using the selection sort algorithm.
    """
    size = length(arr)
    # Iterate through array
    for i in range(size-1):
        # Find index of maximum element in unsorted portion
        maxx = i
        for j in range(i + 1, size):
            if arr[j] > arr[maxx]:
                maxx = j
        # Swap current element with maximum element
        arr[i], arr[maxx] = arr[maxx], arr[i]


def consolidate(arr1: list[int], arr2: list[int]) -> list[int]:
    """
    A fruitful function that combines two sorted arrays into one sorted array in descending order.
    """
    # Initialize result array and pointers
    result = []
    m, n = length(arr1), length(arr2)
    i = j = k = 0

    # Merge arrays using two pointers technique
    while i < m and j < n:

        # Compare elements and add the larger one to the result array
        if arr1[i] > arr2[j]:
            result.append(arr1[i])
            i += 1
        else:
            result.append(arr2[j])
            j += 1

    # Add remaining elements from either array
    while j < n:
        result.append(arr2[j])
        j += 1
    while i < m:
        result.append(arr1[i])
        i += 1 

    return result


def fusion_sort(arr: list[int]) -> list[int]:
    """
    Implements fusion sort algorithm in descending order.
    """
    import math

    # Calculate matrix size as ceiling of square root of array length
    matrix_size = math.ceil(math.sqrt(length(arr)))

    # make chunks of the array
    chunks = divide_chunks(arr,matrix_size) 
    
    # sort each chunk
    [selection_sort(chunk) for chunk in chunks]
    
    # consolidate the chunks
    for chunk in chunks:
        if chunk == chunks[0]:
            result = chunk
        else:
            result = consolidate(result, chunk)       

    # Add the None values to the result
    [result.append(val) for val in arr if val is None]

    return result 


def main(filename) -> list[int]:
    """
    - Take input from the given filename one line at a time
    - Apply fusion sorting algorithm to get the sorted arrays and returns the output, sorted array.
    """
    with open(filename, 'r') as file:
        
        # Read the  file and use eval to convert the string into list
        n = eval(file.readline().strip())

    return fusion_sort(n)

if __name__ == "__main__":
    main("Inputs/sorting02.txt")
