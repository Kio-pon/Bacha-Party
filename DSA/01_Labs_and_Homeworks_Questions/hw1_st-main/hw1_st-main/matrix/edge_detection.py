import matplotlib.pyplot as plt   # (OPTIONAL) Uncomment this if you have installed matplotlib.


def init_matrix(rows: int, cols: int) -> list[list[int]]:
    """
    Creates a 2D array (matrix) based on the input rows and columns.

    Parameter(s):
    - rows (int): Specifies the rows of the 2D array to be created.
    - cols (int): Specifies the columns of the 2D array to be created.

    Returns:
    - 2D array (int): This is the 2D array that is created using the input rows and cols.
    """
    # Creating a 2D array (matrix) based on the input rows and columns.
    return [[0 for j in range(cols)] for i in range(rows)]


def detect_edges(
    image: list[list[int]], filter: list[list[int]], stride: int
) -> list[list[int]]:
    """
    Detects edges in the input image by convolving the image with the filter.

    Parameter(s):
    - image (2D array): This is the input image that will be processed.
    - filter (2D array): This is the filter that will be used to process the input image.
    - stride (int): Provides the offset for the filter during the convolution process.

    Returns:
    - processed_image (2D array): This is the processed image obtained after performing convolution (will contain edges).
    """
    # Padding the image with zeros.
    pad = len(filter) // 2
    padded_image = init_matrix(len(image) + 2 * pad, len(image[0]) + 2 * pad)
    for i in range(len(image)):
        for j in range(len(image[0])):
            padded_image[i + pad][j + pad] = image[i][j]


    # Implementing convolution of image with filter.
    processed_image = init_matrix(len(image), len(image[0]))
    for i in range(0, len(processed_image), 1):
        for j in range(0, len(processed_image[0]), stride):
            total = 0
            for k in range(len(filter)):
                for l in range(len(filter[0])):
                    total += padded_image[i + k][j + l] * filter[k][l]
            processed_image[i][j] = total

    return processed_image

# (OPTIONAL) This function visualizes the input and output (processed) images side by side using matplotlib.
def visualize_images_together(image1, image2):
    fig, axes = plt.subplots(1, 2, figsize=(10, 5))

    axes[0].imshow(image1, cmap='gray')
    axes[0].set_title('Original Image')
    axes[0].axis('off')

    axes[1].imshow(image2, cmap='gray')
    axes[1].set_title('Processed Image')
    axes[1].axis('off')

    plt.show()


def main(file_name: str) -> list[list[int]]:
    """
    Extracts all input from the input text file.
        - stride
        - image_row, image_col
        - image
        - filter_size
        - vertical_filter
        - horizontal_filter
    Calls detect_edges(...) to perform convolution of image with vertical and horizontal filters.
    Sums the two processed images to obtain the final processed image.
    (Optional) Visualizes the original and processed images side by side using matplotlib.

    Parameter(s):
    - file_name (string): Path to input text file.

    Returns:
    - final_processed_image (2D array): Obtained after adding the two intermediate processed images.
    """
    # Extracting all input from the input text file.
    with open (file_name) as f :
        lines = f.readlines()

    input = []
    for line in lines :
        token = line.strip().split()
        input.append(token) # add the each line to the input list
    
    # Extracting the stride, image row & col, filter size from the input.
    stride = int(input[0][0])
    image_row, image_col = int(input[1][0]), int(input[1][1])
    filter_size = int(input[2 + image_row][0])
    
    # Extracting the image from the input.
    image = init_matrix(image_row, image_col)
    for i in range(image_row):
        for j in range(image_col):
            image[i][j] = int(input[2 + i][j])

    # Extracting the vertical and horizontal filters from the input.
    filter_vertical = init_matrix(filter_size, filter_size)
    filter_horizontal = init_matrix(filter_size, filter_size)
    for i in range(filter_size):
        filter_vertical[i] = list(map(int, input[3 + image_row + i]))
    for i in range(filter_size):
        filter_horizontal[i] = list(map(int, input[3 + image_row + filter_size + i]))

    # Performing convolution of image with vertical and horizontal filters.
    processed_image_vertical = detect_edges(image, filter_vertical, stride)
    processed_image_horizontal = detect_edges(image, filter_horizontal, stride)

    # Summing the two processed images to obtain the final processed image.
    final_processed_image = init_matrix(len(processed_image_vertical), len(processed_image_vertical[0]))    
    for i in range(len(processed_image_vertical)):
        for j in range(len(processed_image_vertical[0])):
            final_processed_image[i][j] = abs(processed_image_vertical[i][j]) + abs(processed_image_horizontal[i][j])
    visualize_images_together(image, final_processed_image)  
    return final_processed_image

# Initiates the program by calling main function.
if __name__ == "__main__":
    main("./optional_inputs/flower2.txt")
