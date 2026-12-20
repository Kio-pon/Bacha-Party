# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# Your very first pytest file: what a test IS, and how pytest finds it.
#
# THREE RULES pytest uses to find your tests:
#   1. the FILE   must be named   test_something.py
#   2. the FUNCTION must be named  test_something()
#   3. the function takes no arguments (unless it asks for a fixture)
#
# There is no "main", no runner, nothing to import from pytest for a
# basic test. You just write `assert`.
#
#   assert <something that should be True>
#
# If it is True  -> test passes, pytest prints a dot .
# If it is False -> test fails,  pytest prints an F and explains why


# -----------------------------------------
# VARIABLES
# -----------------------------------------
# We import the code we want to check. Nothing else is hardcoded.
from calculator import add, subtract, is_adult, grade


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
# Each test is one small question: "given THIS input, do I get THAT output?"
# This is exactly the Input/Output table at the top of your PW files,
# just written in code instead of in a comment.

def test_add_two_positive_numbers():
    assert add(2, 3) == 5


def test_add_negative_numbers():
    assert add(-4, -6) == -10


def test_subtract():
    assert subtract(10, 4) == 6


def test_adult_at_eighteen():
    # Boundary values are where bugs live. Always test the edge.
    assert is_adult(18) is True


def test_child_at_seventeen():
    assert is_adult(17) is False


def test_grade_boundaries():
    # One test can hold several asserts. But if the FIRST one fails,
    # the rest are NEVER run. Remember that when you read the output.
    assert grade(95) == "A"
    assert grade(90) == "A"
    assert grade(89) == "B"
    assert grade(0) == "F"


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
#   pytest 01_first_run                 run everything here
#   pytest 01_first_run -v              one line per test, with its name
#   pytest 01_first_run -q              quiet: just dots and the counts
#
# Expected result: 6 passed.
