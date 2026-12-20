def change_colors(grid, index_list, color):
    for row, col in index_list:
        grid[row][col] = color
    return grid

# Example usage:
grid = [
    ['red', 'blue', 'green'],
    ['yellow', 'purple', 'orange'],
    ['black', 'white', 'grey']
]

index_list = [(0, 1), (2, 2)]
color = 'pink'
print(grid)
updated_grid = change_colors(grid, index_list, color)
print(updated_grid)
