import pytest
from cross_correlation import main, normalized_cross_correlation


def _read_input(file_name: str):
    with open(file_name, "r") as f:
        lines = f.readlines()

    idx = 0
    image_rows, image_cols = map(int, lines[idx].split())
    idx += 1

    image = []
    for _ in range(image_rows):
        image.append(list(map(int, lines[idx].split())))
        idx += 1

    patch_rows, patch_cols = map(int, lines[idx].split())
    idx += 1

    patch = []
    for _ in range(patch_rows):
        patch.append(list(map(int, lines[idx].split())))
        idx += 1

    return image, patch


def _best_match(correlation_map):
    best_row = 0
    best_col = 0
    best_value = correlation_map[0][0]
    for r in range(len(correlation_map)):
        for c in range(len(correlation_map[0])):
            if correlation_map[r][c] > best_value:
                best_value = correlation_map[r][c]
                best_row = r
                best_col = c
    return best_row, best_col, best_value


matrix_testcases = [
    ("inputs_ncc/test1.txt", (1, 1, 1.0)),
    ("inputs_ncc/test2.txt", (1, 1, 1.0)),
    ("inputs_ncc/test3.txt", (0, 0, 1.0)),
    ("inputs_ncc/test4.txt", (0, 1, 1.0)),
    ("inputs_ncc/test5.txt", (0, 0, 1.0)),
    ("inputs_ncc/test6.txt", (0, 0, 1.0)),
    ("inputs_ncc/test9.txt", (2, 3, 1.0)),
    ("inputs_ncc/test10.txt", (2, 2, 0.948939941717606)),
]


@pytest.mark.parametrize("filename, expected", matrix_testcases)
def test_ncc_best_match(filename, expected):
    image, patch = _read_input(filename)
    corr = normalized_cross_correlation(image, patch)
    best_row, best_col, best_value = _best_match(corr)
    exp_row, exp_col, exp_val = expected
    assert best_row == exp_row
    assert best_col == exp_col
    assert best_value == pytest.approx(exp_val, rel=1e-6, abs=1e-6)


def test_main_output(capsys):
    filename = "inputs_ncc/test1.txt"
    main(filename)
    captured = capsys.readouterr().out
    assert "Best matching location:" in captured
    assert "Row: 1 Column: 1" in captured
