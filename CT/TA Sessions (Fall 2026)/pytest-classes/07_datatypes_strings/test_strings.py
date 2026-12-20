# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# STRINGS: indexing, slicing, the methods you will actually use, and what
# each string bug looks like in a pytest traceback.
#
# Run:   pytest 07_datatypes_strings/test_strings.py -v
#
# THE MOST IMPORTANT PYTEST FEATURE FOR STRINGS
# ---------------------------------------------
# When two strings differ, pytest prints a DIFF, not just the two values:
#
#   E       AssertionError: assert 'Hello World' == 'Hello world'
#   E         - Hello world
#   E         ?       ^
#   E         + Hello World
#   E         ?       ^
#
#   -  is the EXPECTED (right-hand side)
#   +  is what you GOT   (left-hand side)
#   ^  points at the exact character that differs
#
# So when two strings look identical to your eye, look for the ^ marker.
# It is usually a capital letter, a space, or a missing full stop.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import pytest

NAME = "Karachi"


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------

# ===== indexing: counting starts at ZERO =================================
def test_indexing():
    assert NAME[0] == "K"       # FIRST character is [0], not [1]
    assert NAME[1] == "a"
    assert NAME[-1] == "i"      # NEGATIVE counts from the END
    assert NAME[-2] == "h"
    assert len(NAME) == 7
    assert NAME[len(NAME) - 1] == "i"   # the last one is at len - 1


def test_index_out_of_range():
    # "Karachi" has 7 characters, at positions 0 to 6. There is no [7].
    with pytest.raises(IndexError):
        NAME[7]


def test_empty_string_has_no_characters():
    # THE bug behind half of all IndexErrors in this course.
    # An empty string is not "a string containing nothing at position 0".
    # It has NO positions at all.
    empty = ""
    assert len(empty) == 0
    with pytest.raises(IndexError):
        empty[0]


# ===== slicing: [start:stop] - stop is NOT included ======================
def test_slicing():
    assert NAME[0:3] == "Kar"   # positions 0,1,2 - NOT 3
    assert NAME[:3] == "Kar"    # leaving out the start means "from 0"
    assert NAME[3:] == "achi"   # leaving out the stop means "to the end"
    assert NAME[:] == "Karachi"
    assert NAME[::-1] == "ihcaraK"   # step of -1 REVERSES it
    assert NAME[:-1] == "Karach"     # everything except the last character


def test_slicing_never_crashes():
    # Compare with indexing: NAME[100] raises IndexError, but slicing
    # past the end just gives you what is there. No error.
    assert NAME[100:200] == ""
    assert NAME[0:100] == "Karachi"


# ===== the methods you will use ==========================================
def test_case_methods():
    assert "karachi".upper() == "KARACHI"
    assert "KARACHI".lower() == "karachi"
    assert "karachi".capitalize() == "Karachi"
    # Strings are IMMUTABLE: .upper() returns a NEW string, it does not
    # change the original. This catches everybody once.
    word = "hello"
    word.upper()                # the result is thrown away!
    assert word == "hello"      # still lower case
    word = word.upper()         # you must ASSIGN it back
    assert word == "HELLO"


def test_strip_and_split_and_join():
    assert "  spaces  ".strip() == "spaces"
    assert "a,b,c".split(",") == ["a", "b", "c"]
    assert "ali raza khan".split() == ["ali", "raza", "khan"]
    assert "-".join(["a", "b", "c"]) == "a-b-c"
    # split() with no argument handles DOUBLE spaces; split(" ") does not.
    assert "ali  raza".split() == ["ali", "raza"]
    assert "ali  raza".split(" ") == ["ali", "", "raza"]   # note the empty one


def test_in_and_replace_and_find():
    assert "rac" in NAME
    assert "xyz" not in NAME
    assert NAME.replace("a", "A") == "KArAchi"
    assert NAME.find("a") == 1
    assert NAME.find("zzz") == -1        # find returns -1 when not found
    assert NAME.count("a") == 2
    assert NAME.startswith("Kar")
    assert NAME.endswith("chi")


def test_building_a_string_in_a_loop():
    result = ""
    for letter in "abc":
        result = result + letter.upper()
    assert result == "ABC"


# ===== the failures ======================================================
def test_capital_letter_difference():
    # FAILS ON PURPOSE. Look for the ^ marker in the output.
    assert "Hello World" == "Hello world"


def test_trailing_space_difference():
    # FAILS ON PURPOSE. The two look IDENTICAL on screen. They are not.
    # This is why .strip() exists, and why your assignment output is
    # marked wrong when it "looks right".
    assert "answer " == "answer"


def test_number_that_is_really_a_string():
    # FAILS ON PURPOSE. Quotes on one side only = type problem.
    assert "42" == 42


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected: 3 failed, 9 passed. All three failures are deliberate -
# they are the three string bugs you will meet again and again.
#
#     pytest 07_datatypes_strings/test_strings.py -v
#     pytest 07_datatypes_strings/test_strings.py::test_slicing
#     pytest 07_datatypes_strings -k "slic or index"
