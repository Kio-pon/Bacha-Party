# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# HOW TO READ A REAL LAB TEST FILE - including the hidden testcases that
# print a wall of hex and make everyone panic.
#
# The shape is always the same:
#   * a LIST of testcases, each one a tuple
#   * the last item in the tuple is True (visible) or False (hidden)
#   * @pytest.mark.parametrize turns EACH ROW into its OWN test
#   * visible  -> compares real values, so a failure is readable
#   * hidden   -> compares SHA-256 fingerprints, so you cannot read the answer
#
# WHEN A HIDDEN TESTCASE FAILS YOU SEE:
#     E  assert '4e07408562...' == '9f76b7b5f2...'
# That looks useless. It is not. It tells you THREE things:
#   1. your function ran without crashing (or you'd see a TypeError instead)
#   2. it returned the WRONG VALUE for an input you cannot see
#   3. so go back to the VISIBLE cases and find an EDGE CASE they missed -
#      empty input, zero, negative, capital letters, one single item
# Hidden cases almost always test an edge the visible ones skipped.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import hashlib

import pytest

from q1 import *  # noqa: F403

q1_testcases = [
    # Visible Testcases
    ("hello", 2, True),
    ("KARACHI", 3, True),
    ("rhythm", 0, True),
    ("", 0, True),

    # Hidden Testcases
    ("AEIOUaeiou", "4a44dc15364204a80fe80e9039455cc1608281820fe2b24f1e5233ade6af1dd5", False),
    ("Programming Fundamentals", "7902699be42c8a8e46fbbb4501726517e86b22c56a189f7625a6da49081b2451", False),
]


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def hashcode(n) -> str:
    return hashlib.sha256(str(n).encode("utf-8")).hexdigest()


@pytest.mark.parametrize("text,result,testcase", q1_testcases)
def test_q1(text, result, testcase):
    if testcase is True:
        assert count_vowels(text) == result          # noqa: F405
    else:
        assert hashcode(count_vowels(text)) == result  # noqa: F405


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
#     pytest 06_lab_format/test_q1.py -v
#
# Look at the test NAMES in -v output:
#     test_q1[hello-2-True]      PASSED
#     test_q1[KARACHI-3-True]    PASSED
#     test_q1[AEIOUaeiou-6b51...-False]  FAILED
#
# The [brackets] hold the ROW of the testcase list. One parametrize,
# six independent tests, six independent pass/fail results.
#
# To run one single row:
#     pytest "06_lab_format/test_q1.py::test_q1[rhythm-0-True]"
# To run only the visible ones:
#     pytest 06_lab_format/test_q1.py -k "True"
# To run only the hidden ones:
#     pytest 06_lab_format/test_q1.py -k "False"
