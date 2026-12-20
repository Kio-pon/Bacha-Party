# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# THE COMMAND-LINE FLAGS. This file exists so you have something to point
# the flags AT. Some tests pass, some fail, some are slow, some print.
#
# Work through the "TEST YOUR PROGRAM" block at the bottom - it is the lab.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import time
import pytest


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------

# --- tests with MATHS in the name, for practising -k ---------------------
def test_maths_addition():
    assert 2 + 2 == 4


def test_maths_multiplication():
    assert 3 * 4 == 12


def test_maths_division_is_wrong():
    # FAILS on purpose. Note: / always gives a float in Python 3.
    assert 10 / 3 == 3


# --- tests with STRING in the name, for practising -k --------------------
def test_string_upper():
    assert "karachi".upper() == "KARACHI"


def test_string_length_is_wrong():
    # FAILS on purpose. Count the letters.
    assert len("pytest") == 5


# --- a test that PRINTS, for practising -s -------------------------------
def test_with_print_statements():
    # By default pytest SWALLOWS print output from PASSING tests.
    # Run with -s and you will see these appear.
    print("STEP 1: starting")
    value = 10 * 5
    print("STEP 2: value is", value)
    assert value == 50
    print("STEP 3: done")


def test_print_from_a_failing_test():
    # When a test FAILS, pytest shows its prints automatically, in a
    # section called "Captured stdout call". You do not need -s for this.
    print("about to divide")
    result = 10 / 4
    print("result was", result)
    assert result == 3


# --- slow tests, for practising --durations and markers ------------------
@pytest.mark.slow
def test_slow_one():
    time.sleep(0.6)
    assert True


@pytest.mark.slow
def test_slow_two():
    time.sleep(0.4)
    assert True


# --- skip and xfail ------------------------------------------------------
@pytest.mark.skip(reason="we have not covered file handling yet")
def test_not_ready_yet():
    # s in the progress line. The test is not run at all.
    assert open("nothing.txt")


@pytest.mark.skipif(not hasattr(str, "removeprefix"), reason="needs Python 3.9+")
def test_only_on_new_python():
    # Runs only if the condition allows it. Useful for version differences.
    assert "PW2_q1".removeprefix("PW2_") == "q1"


@pytest.mark.xfail(reason="known bug, ticket #42, do not let it fail the build")
def test_known_broken():
    # x in the progress line = "expected to fail, and it did". Not a problem.
    # If it ever PASSES you get XPASS, which means someone fixed it.
    assert 1 == 2


# --- parametrize: one test, many inputs ----------------------------------
# THIS IS THE BIG ONE FOR YOUR ASSIGNMENTS.
# Your PW files have an Input/Output table at the top. parametrize IS that
# table, written in code. Each row becomes its own separate test, with its
# own pass/fail, and its own name in the output.
@pytest.mark.parametrize(
    "marks, expected",
    [
        (95, "A"),
        (90, "A"),
        (85, "B"),
        (70, "C"),
        (69, "F"),
        (0, "F"),
    ],
)
def test_grade_table(marks, expected):
    if marks >= 90:
        result = "A"
    elif marks >= 80:
        result = "B"
    elif marks >= 70:
        result = "C"
    else:
        result = "F"
    assert result == expected


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# THE FLAGS LAB. Run each command. Look at what CHANGED. That is the lesson.
#
#  HOW MUCH OUTPUT DO I WANT?
#   1.  pytest 04_flags_lab                    the default
#   2.  pytest 04_flags_lab -v                 one line per test WITH ITS NAME
#   3.  pytest 04_flags_lab -q                 quiet - just dots and counts
#   4.  pytest 04_flags_lab --tb=short         shorter tracebacks
#   5.  pytest 04_flags_lab --tb=line          ONE line per failure
#   6.  pytest 04_flags_lab --tb=no            no tracebacks at all, counts only
#
#  WHICH TESTS DO I WANT TO RUN?
#   7.  pytest 04_flags_lab/test_flags_playground.py             one file
#   8.  pytest 04_flags_lab/test_flags_playground.py::test_maths_addition
#                                                                ONE test
#                                                                (:: means "inside")
#   9.  pytest 04_flags_lab -k "maths"         every test with maths in the name
#  10.  pytest 04_flags_lab -k "string or slow"
#  11.  pytest 04_flags_lab -k "maths and not wrong"
#  12.  pytest 04_flags_lab -m slow            tests MARKED slow (not the name)
#  13.  pytest 04_flags_lab -m "not slow"      everything except the slow ones
#
#  I ONLY CARE ABOUT WHAT IS BROKEN
#  14.  pytest 04_flags_lab -x                 STOP at the first failure
#  15.  pytest 04_flags_lab --maxfail=2        stop after 2 failures
#  16.  pytest 04_flags_lab --lf               only re-run LAST FAILED
#  17.  pytest 04_flags_lab --ff               run failures FIRST, then the rest
#
#  I WANT TO SEE WHAT MY CODE IS DOING
#  18.  pytest 04_flags_lab -s                 show print() from passing tests
#  19.  pytest 04_flags_lab -l                 show local variable values
#  20.  pytest 04_flags_lab -rA                give a reason for EVERY result
#                                              (why was that one skipped?)
#
#  WHAT IS EVEN IN HERE?
#  21.  pytest 04_flags_lab --collect-only     list tests WITHOUT running them
#  22.  pytest 04_flags_lab --durations=3      the 3 slowest tests
#
#  THE COMBINATION YOU WILL ACTUALLY LIVE IN
#  23.  pytest -x -q --tb=short
#       "stop at the first problem, keep it short, show me enough to fix it"
#
#  READING THE PROGRESS LINE
#       .  passed        F  failed         E  error (crashed before/outside)
#       s  skipped       x  xfailed        X  xpassed
