# import matplotlib.pyplot as plt   # (OPTIONAL) Uncomment if matplotlib is installed
# from matplotlib import gridspec   # (OPTIONAL) Uncomment if matplotlib is installed

# (OPTIONAL) Quick visualization helper for students:
# Uncomment the imports above, then paste this into main() after correlation_map is computed.
#
#     fig = plt.figure(figsize=(10, 4))
#     gs = gridspec.GridSpec(1, 3, width_ratios=[2, 1, 2])
#     ax1 = fig.add_subplot(gs[0, 0])
#     ax2 = fig.add_subplot(gs[0, 1])
#     ax3 = fig.add_subplot(gs[0, 2])
#     ax1.imshow(image, cmap="gray")
#     ax1.set_title("Input Image")
#     ax1.axis("off")
#     ax2.imshow(patch, cmap="gray")
#     ax2.set_title("Patch")
#     ax2.axis("off")
#     ax3.imshow(correlation_map, cmap="viridis")
#     ax3.set_title("Correlation Map")
#     ax3.axis("off")
#     plt.tight_layout()
#     plt.show()


def init_matrix(rows: int, cols: int) -> list[list[float]]:
    """
    Creates a 2D array (matrix) initialized with zeros.

    Parameter(s):
    - rows (int): Number of rows
    - cols (int): Number of columns

    Returns:
    - 2D array (float): Matrix of size rows x cols initialized to 0.0
    """
    return [[0.0 for _ in range(cols)] for _ in range(rows)]


def normalized_cross_correlation(
    image: list[list[int]],
    patch: list[list[int]]
) -> list[list[float]]:
    """
    Computes the correlation map between an image and a patch using
    normalized cross-correlation.

    Parameter(s):
    - image (2D array): Input grayscale image
    - patch (2D array): Patch to be matched

    Returns:
    - correlation_map (2D array): Similarity scores for each valid patch position
    """

    image_rows = len(image)
    image_cols = len(image[0])

    patch_rows = len(patch)
    patch_cols = len(patch[0])

    # Dimensions of the correlation map
    out_rows = image_rows - patch_rows + 1
    out_cols = image_cols - patch_cols + 1

    correlation_map = init_matrix(out_rows, out_cols)

    # ==================================================
    # TODO 1: Compute the mean of the patch
    # ==================================================
    # Hint: Add all pixel values in the patch and divide
    #       by (patch_rows * patch_cols)
    # Note: Use the same patch size for every region mean you compute.
    patch_mean = 0.0
    # YOUR CODE HERE

    # ==================================================
    # TODO 2: Slide the patch over the image
    # ==================================================
    # Hint: Use two loops:
    #       - r for rows of correlation_map
    #       - c for columns of correlation_map
    # Example (2x2 patch):
    #   image indices are image[r+i][c+j] for i,j in {0,1}
    for r in range(out_rows):
        for c in range(out_cols):

            # ==============================================
            # TODO 3: Compute mean of current image region
            # ==============================================
            region_mean = 0.0
            # YOUR CODE HERE

            # ==============================================
            # TODO 4: Compute normalized similarity score
            # ==============================================
            # Use zero-mean values:
            #   numerator = sum( (I - mean_I) * (P - mean_P) )
            #   denom_image = sum( (I - mean_I)^2 )
            #   denom_patch = sum( (P - mean_P)^2 )
            # If denom is 0 (constant patch/region), score should be 0.0.
            numerator = 0.0
            denom_image = 0.0
            denom_patch = 0.0

            # Hint: Use two loops over patch dimensions
            #       Access image pixels using image[r+i][c+j]
            # YOUR CODE HERE

            # ==============================================
            # TODO 5: Store final correlation value
            # ==============================================
            if denom_image == 0 or denom_patch == 0:
                correlation_map[r][c] = 0.0
            else:
                correlation_map[r][c] = numerator / (
                    (denom_image ** 0.5) * (denom_patch ** 0.5)
                )

    return correlation_map


def main(file_name: str) -> None:
    """
    Reads the input image and patch from a text file,
    computes the correlation map,
    and prints the location of the best matching patch.
    """

    with open(file_name, 'r') as f:
        lines = f.readlines()

    idx = 0

    # Read image dimensions
    image_rows, image_cols = map(int, lines[idx].split())
    idx += 1

    # Read image
    image = []
    for _ in range(image_rows):
        image.append(list(map(int, lines[idx].split())))
        idx += 1

    # Read patch dimensions
    patch_rows, patch_cols = map(int, lines[idx].split())
    idx += 1

    # Read patch
    patch = []
    for _ in range(patch_rows):
        patch.append(list(map(int, lines[idx].split())))
        idx += 1

    # Compute correlation map
    correlation_map = normalized_cross_correlation(image, patch)

    # ==================================================
    # TODO 6: Find the location of the best match
    # ==================================================
    best_row = 0
    best_col = 0
    best_value = correlation_map[0][0]

    # YOUR CODE HERE

    print("Best matching location:")
    print("Row:", best_row, "Column:", best_col)
    print("Correlation score:", best_value)


# Initiates the program
if __name__ == "__main__":
    main("./inputs_ncc/test1.txt")
