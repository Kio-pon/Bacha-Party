from stack import create_stack, push, pop, is_empty


def read_input_file(file_name: str):
    """
    Reads the input text file and constructs the input stack.

    The file contains one symbol per line.
    Symbols are read from top to bottom and pushed as read.
    Therefore, the last line of the file becomes the top of the stack.

    Parameter:
    - file_name (string): Path to input text file.

    Returns:
    - input_stack (dict): Stack populated with input symbols.
    """
    input_stack = create_stack()

    # TODO:
    # - Open the file
    # - Read line by line
    # - Strip whitespace
    # - Push each symbol onto input_stack

    return input_stack


def normalize_stream(input_stack, buffer_stack):
    """
    Normalizes a stream of symbols using stack-based logic.

    Parameters:
    - input_stack: Stack containing input symbols (top processed first)
    - buffer_stack: Empty stack used to store completed blocks

    Returns:
    - A string representing the normalized stream, where blocks are
      separated by a single space.
    """

    # Indicates whether the system is frozen
    frozen = False

    # Stack representing the current block being built
    current_block = create_stack()

    # --------------------
    # Process input symbols
    # --------------------
    while not is_empty(input_stack):
        symbol = pop(input_stack)

        # TODO:
        # If symbol is a data symbol (A–Z),
        # push it onto current_block

        # TODO:
        # If symbol is a control symbol (X, Y, Z):
        #   1. End the current block if it is non-empty
        #   2. Apply the control operation according to the rules
        #   3. Update frozen state if needed
        pass

    # --------------------
    # Finalize last block
    # --------------------
    # TODO:
    # If current_block is non-empty, push it onto buffer_stack
    pass

    # --------------------
    # Build output
    # --------------------
    # TODO:
    # Pop blocks from buffer_stack.
    # For each block, pop all symbols and append them to the output.
    # Separate blocks using a single space.
    pass


def main(file_name: str) -> None:
    """
    Extracts all input from the input text file and performs stream normalization.

    Workflow:
    - Reads the input file and constructs the input stack
    - Creates an empty buffer stack
    - Calls normalize_stream(...) to process the stream
    - Prints the final normalized output

    Parameter(s):
    - file_name (string): Path to input text file.

    Returns:
    - None
    """

    input_stack = read_input_file(file_name)
    buffer_stack = create_stack()

    normalized_output = normalize_stream(input_stack, buffer_stack)
    return normalized_output


# Initiates the program by calling main function.
if __name__ == "__main__":
    print(main('./inputs/test1.txt'))
