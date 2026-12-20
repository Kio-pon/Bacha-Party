def initialize_matrix(n: int) -> list[list[int]]:   return [[None for _ in range(n)] for _ in range(n)]
def length(arr: list[int]) -> int:  return sum(1 for i in arr if i is not None)
def divide_chunks(arr: list[int], chunk_size: int) -> list[list[int]]:  return ([arr[i:i+chunk_size] for i in range(0, length(arr), chunk_size)]) if length(arr) > 0 else [[]]
def selection_sort(arr: list[int]) -> None:
    for i in range(length(arr)-1):
        maxx = i
        for j in range(i + 1, length(arr)):
            if arr[j] > arr[maxx]:  maxx = j
        arr[i], arr[maxx] = arr[maxx], arr[i]
def consolidate(arr1: list[int], arr2: list[int]) -> list[int]:
    result, m, n, i, j, k = [], length(arr1), length(arr2), 0, 0, 0
    while i < m and j < n:
        if arr1[i] > arr2[j]: result.append(arr1[i]); i += 1
        else: result.append(arr2[j]) ; j += 1
    while j < n: result.append(arr2[j]) ; j += 1
    while i < m: result.append(arr1[i]);i += 1 
    return result
def fusion_sort(arr: list[int]) -> list[int]:
    chunks = divide_chunks(arr, int(length(arr)**0.5 + 0.5)) ;  [selection_sort(chunk) for chunk in chunks]
    for chunk in chunks: result = chunk if chunk == chunks[0] else consolidate(result, chunk)
    return result + [None for val in arr if val is None]
def main(filename) -> list[int]: return fusion_sort( eval(open(filename).readline().strip()))

