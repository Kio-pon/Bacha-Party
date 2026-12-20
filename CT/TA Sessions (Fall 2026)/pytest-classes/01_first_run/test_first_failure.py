# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# The same idea as test_calculator.py, but ONE test fails ON PURPOSE.
# This is the file we read together, line by line.
#
# Run it on its own:
#     pytest 01_first_run/test_first_failure.py
#
# Find these five things in the output:
#   1. the HEADER line       platform, python version, pytest version, rootdir
#   2. the PROGRESS line     test_first_failure.py ..F.
#                            .  = passed      F = failed
#                            read it left to right, in run order
#   3. the FAILURES section  the test name inside a box of underscores
#   4. the FAILING LINE      marked with  >  , explained by the  E  lines
#   5. the SHORT SUMMARY     one line per failure, plus the red counts


# -----------------------------------------
# VARIABLES
# -----------------------------------------
from calculator import add, grade


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def test_addition_works():
    assert add(1, 1) == 2


def test_grade_for_ninety():
    assert grade(90) == "A"


def test_this_one_is_wrong():
    # The programmer THOUGHT 89 was an A. It is not.
    # pytest will show you the value it actually got AND the one you wanted.
    assert grade(90) == "A"


def test_runs_after_the_failure():
    # Proof that a failing test does NOT stop the other tests from running.
    assert add(5, 5) == 10


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected result: 3 passed, 1 failed.
#
# QUESTION FOR THE CLASS:
#   Whose fault is the failure - the test, or the code?
#   Here the CODE is right and the TEST is wrong. A red F does not
#   automatically mean your program is broken. It means the two of them
#   disagree, and your job is to work out which one is lying.
