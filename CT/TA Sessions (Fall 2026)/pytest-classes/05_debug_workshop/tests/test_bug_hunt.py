# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# BUG HUNT. Five scripts in ../student_code are broken. They are written in
# exactly your PW2 format: hardcoded variables at the top, print at the end.
#
# Every script PASSES the three rows in its own comment table. Every script
# is still WRONG. The tests below try inputs the table never tried.
#
# THAT IS THE WHOLE POINT OF AUTOMATED TESTING:
# testing by hand means testing the three cases you already thought of.
#
# HOW TO WORK:
#     pytest 05_debug_workshop -x --tb=short
#         -x     = stop at the first failure, so you fix ONE bug at a time
#     ...fix the script...
#     pytest 05_debug_workshop --lf
#         --lf   = only re-run what failed. Your feedback loop is now 1 second.
#
# Do them in order: q1, q4, q6, q7, q10.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import pytest

CODE = "05_debug_workshop/student_code"


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------

# ===== BUG 1: q1 - the condition ignores half the inputs =================
# The rule: CRIT when x + y is more than 20.
@pytest.mark.parametrize(
    "x, y, expected",
    [
        (6, 17, "CRIT"),        # 23 > 20
        (10, 10, "NO CRIT"),    # 20 is not MORE than 20 - boundary!
        (7, 12, "NO CRIT"),     # 19
        (25, 1, "CRIT"),        # 26
        (3, 3, "NO CRIT"),      # 6
    ],
)
def test_q1_crit(run_pw, x, y, expected):
    assert run_pw(f"{CODE}/q1.py", x=x, y=y) == expected


# ===== BUG 2: q4 - the wrong kind of division ============================
# HINT: run the failing case in your head. 5 // 10 is 0. 12 // 3 is 4.
# Both sides get flattened to whole numbers, so the comparison is garbage.
# The traceback here says  assert '-1' == '1'  - a one-character bug.
@pytest.mark.parametrize(
    "d1, d2, p1, p2, expected",
    [
        (7, 2, 7, 2, "0"),
        (10, 3, 5, 12, "-1"),
        (12, 3, 2, 9, "-1"),
        (4, 8, 2, 2, "1"),
    ],
)
def test_q4_better_deal(run_pw, d1, d2, p1, p2, expected):
    assert run_pw(f"{CODE}/q4.py", d1=d1, d2=d2, p1=p1, p2=p2) == expected


# ===== BUG 3: q6 - the script prints NOTHING for some inputs =============
# When an if/elif chain has no else, some inputs fall off the end and
# nothing happens at all. The traceback shows:
#       assert '' == 'Pickup Allowed'
# Empty quotes on the left = your program printed nothing. That is a
# missing branch, not a wrong answer.
@pytest.mark.parametrize(
    "d, a, b, expected",
    [
        (4, 5, 6, "Too Early"),
        (9, 2, 21, "Pickup Allowed"),
        (30, 2, 21, "Too Late"),
        (5, 5, 10, "Pickup Allowed"),    # d is exactly the FIRST day
        (10, 5, 10, "Pickup Allowed"),   # d is exactly the LAST day
    ],
)
def test_q6_pickup_window(run_pw, d, a, b, expected):
    assert run_pw(f"{CODE}/q6.py", d=d, a=a, b=b) == expected


# ===== BUG 4: q7 - input() gives you a STRING, always ====================
# This is the most common crash in the entire course.
# The script CRASHES rather than giving a wrong answer, so the failure
# shows the script's own traceback:
#       TypeError: '<' not supported between instances of 'str' and 'int'
# Translation: you compared "1312" (text) with 1500 (a number).
# input() ALWAYS returns text. You must wrap it: float(input()) or int(input()).
@pytest.mark.parametrize(
    "typed, expected",
    [
        ("1312", "2624.0"),
        ("2300", "5054.0"),
        ("1899", "4260.02"),
    ],
)
def test_q7_shipment_total(run_pw, typed, expected):
    assert run_pw(f"{CODE}/q7.py", stdin=typed) == expected


# ===== BUG 5: q10 - a copy-paste slip ====================================
# The counting block is right twice and wrong once. Nothing crashes,
# nothing looks odd - one variable name is simply the wrong one.
# Read the three if/elif blocks side by side and spot the odd one out.
@pytest.mark.parametrize(
    "ra, wa, ca, rb, wb, cb, expected",
    [
        (34, 5, 6, 23, 5, 6, "A"),
        (123, 14, 5, 323, 1, 6, "B"),
        (199, 14, 16, 199, 13, 17, "TIE"),
        (1, 1, 1, 9, 9, 9, "B"),
    ],
)
def test_q10_who_wins(run_pw, ra, wa, ca, rb, wb, cb, expected):
    out = run_pw(f"{CODE}/q10.py", ra=ra, wa=wa, ca=ca, rb=rb, wb=wb, cb=cb)
    assert out == expected


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected BEFORE you fix anything:  several failures across all five.
# Expected AFTER you fix everything: 21 passed.
#
# READING PARAMETRIZED TEST NAMES
# -------------------------------
# Run with -v and you will see names like:
#       test_q1_crit[10-10-NO CRIT]  FAILED
# The bit in [square brackets] is the ROW of the table that failed,
# in the order you listed the parameters. So that one is x=10, y=10,
# expected "NO CRIT". You instantly know WHICH input broke it.
#
# To re-run only that one case:
#       pytest "05_debug_workshop/tests/test_bug_hunt.py::test_q1_crit[10-10-NO CRIT]"
#
# Or more simply, filter by the text:
#       pytest 05_debug_workshop -k "q1"
