def divide_chunks(arr: list[int], chunk_size: int) -> list[list[int]]:  return ([arr[i:i+chunk_size] for i in range(0, sum(1 for i in arr if i is not None), chunk_size)]) if sum(1 for i in arr if i is not None) > 0 else [[]]
def selection_sort(arr: list[int]) -> None:
    for i in range(sum(1 for i in arr if i is not None)-1):
        maxx = i
        for j in range(i + 1, sum(1 for i in arr if i is not None)):
            if arr[j] > arr[maxx]:  maxx = j

        arr[i], arr[maxx] = arr[maxx], arr[i]
def consolidate(arr1: list[int], arr2: list[int]) -> list[int]:



    result, m, n, i, j, k = [], sum(1 for i in arr1 if i is not None), sum(1 for i in arr2 if i is not None), 0, 0, 0
    while i < m and j < n:
        if arr1[i] > arr2[j]: result.append(arr1[i]); i += 1
        else: result.append(arr2[j]) ; j += 1
    while j < n: result.append(arr2[j]) ; j += 1
    while i < m: result.append(arr1[i]);i += 1 
    return result




def main(filename) -> list[int]:
    chunks = divide_chunks( eval(open(filename).readline().strip()), int(sum(1 for i in eval(open(filename).readline().strip()) if i is not None)**0.5 + 0.5)) ;  [selection_sort(chunk) for chunk in chunks]
    for chunk in chunks: result = chunk if chunk == chunks[0] else consolidate(result, chunk)
    return result + [None for val in  eval(open(filename).readline().strip()) if val is None]

