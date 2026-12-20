# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# FOUR DIFFERENT FAILURE SHAPES FROM ONE BROKEN FILE. Each one looks
# different in the traceback, and each one means something different.
#
#   assert 20 == 20.0        -> passes! int 20 and float 20.0 are EQUAL in
#                               Python. Value, not type. Use  type(x) is float
#                               if the type itself matters.
#   assert 15 == 20.0        -> a wrong ANSWER. Logic bug. Nothing crashed.
#   ZeroDivisionError        -> a CRASH. Your code never considered the
#                               empty list.
#   assert 0 == None         -> a wrong answer of the WRONG KIND. Whenever
#                               you see 0 where you expected something else,
#                               suspect a counter or accumulator that was
#                               initialised to 0 and never updated.
#
#     pytest 06_lab_format/test_q2.py -v --tb=short


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import hashlib

import pytest

from q2 import *  # noqa: F403

average_testcases = [
    # Visible Testcases
    ([10, 20, 30], 20.0, True),
    ([50], 50.0, True),
    ([1, 2], 1.5, True),        # average is NOT a whole number - watch this one
    ([], 0, True),              # the empty list. Always test the empty case.

    # Hidden Testcase
    ([7, 8, 9, 10], "cc6f2aa507f6a1f7de2db7e09ddef04282962c09cb6c6d659f0fa9aa07ac3b6c", False),
]

highest_testcases = [
    # Visible Testcases
    ([10, 20, 30], 30, True),
    ([5], 5, True),
    ([-5, -3, -9], -3, True),   # ALL NEGATIVE. This is the edge case that bites.
    ([], None, True),

    # Hidden Testcase
    ([-100, -200], "b96b3036632771349308fbbe5d7a3f3f762c9e8f3eedd5785b13ff322e05fd9d", False),
]


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def hashcode(n) -> str:
    return hashlib.sha256(str(n).encode("utf-8")).hexdigest()


@pytest.mark.parametrize("marks,result,testcase", average_testcases)
def test_q2_average(marks, result, testcase):
    if testcase is True:
        assert average_marks(marks) == result          # noqa: F405
    else:
        assert hashcode(average_marks(marks)) == result  # noqa: F405


@pytest.mark.parametrize("marks,result,testcase", highest_testcases)
def test_q2_highest(marks, result, testcase):
    if testcase is True:
        assert highest_mark(marks) == result           # noqa: F405
    else:
        assert hashcode(highest_mark(marks)) == result  # noqa: F405


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# THE THREE BUGS TO FIND (do not look until you have run it):
#   1. range(1, len(marks))   skips position 0. Iteration almost always
#      starts at 0. Better still: do not use range at all, use  for m in marks.
#   2. //   is FLOOR division: it throws the decimals away. 3//2 is 1, not 1.5.
#      The question asked for a float, so use  /  .
#   3. biggest = 0   assumes every number is positive. Start from the FIRST
#      ITEM of the list instead, and handle the empty list separately.
#
# Fix q2.py, then:   pytest 06_lab_format --lf
#
# ONE MORE THING ABOUT TEST NAMES
# -------------------------------
# With -v you see names like:
#       test_q2_average[marks0-20.0-True]
#       test_q2_average[marks3-0-True]
# pytest cannot squeeze a whole LIST into a test name, so it numbers them
# instead: marks0 is the FIRST row of the list, marks1 the second, and so on,
# COUNTING FROM 0. So marks3 above is the 4th row, the empty list [].
# Simple values (numbers, strings, True/False) still show their real value.
