# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# ANATOMY OF A FAILURE BLOCK - the single most useful skill in this class.
#
# Run:    pytest 02_traceback_anatomy/test_shop.py -v
#
# Every failure block has the same FOUR ZONES, always in this order:
#
#   ______________________ test_apply_discount _______________________   (1) WHICH test
#                                                                            the name, boxed
#                                                                            in underscores
#
#       def test_apply_discount():                                       (2) THE CODE
#   >       assert apply_discount(200, 10) == 180                            replayed for you.
#   E       assert 20.0 == 180                                               >  = the line
#   E        +  where 20.0 = apply_discount(200, 10)                             that blew up
#                                                                            E  = the explanation
#
#   test_shop.py:23: AssertionError                                      (3) FILE : LINE : ERRORTYPE
#                                                                            ctrl+click this
#                                                                            in VS Code
#
#   ====================== short test summary info ==================    (4) ONE-LINE RECAP
#   FAILED test_shop.py::test_apply_discount - assert 20.0 == 180            of every failure
#
#
# HOW TO READ IT WHEN YOU ARE IN A HURRY
# --------------------------------------
# Start at the BOTTOM.
#   the summary line  -> which test broke
#   the FILE:LINE     -> where to click
#   the E lines       -> what actually went wrong
#
#
# THE HABIT THAT SAVES YOU THE MOST TIME
# --------------------------------------
# In   assert actual == expected   pytest prints BOTH sides automatically.
#   LEFT  of == is what your code PRODUCED
#   RIGHT of == is what you WANTED
# You do not need to add print statements. pytest already printed it.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
from shop import line_total, apply_discount, cart_total, cheapest


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def test_line_total():
    # This one PASSES. It is here so you can see a dot sitting next to an F.
    assert line_total(50, 3) == 150


def test_apply_discount():
    # FAILS. Read the two numbers pytest shows you and reason about them:
    # 20.0 is 10% OF 200. We wanted 200 MINUS 10%. Now go fix shop.py.
    assert apply_discount(200, 10) == 180


def test_cart_total():
    # This one PASSES.
    assert cart_total([10, 20, 30]) == 60


def test_cheapest():
    # FAILS. pytest says the answer was 0.
    # There is no 0 anywhere in [40, 15, 90].
    # That single observation points straight at the bug: a variable that
    # started at 0 and never changed.
    assert cheapest([40, 15, 90]) == 15


def test_cheapest_all_negative():
    # PASSES - even though the function is BROKEN.
    #
    # THE LESSON: a passing test does not prove your code is correct.
    # It only proves your code survived the one case you happened to try.
    assert cheapest([-5, -3, -9]) == -9


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected result: 3 passed, 2 failed.
#
# YOUR TURN:
#   1. Fix apply_discount in shop.py so the discount test passes.
#   2. Fix cheapest      in shop.py so BOTH cheapest tests pass.
#   3. Re-run with   pytest 02_traceback_anatomy --lf
#      --lf = "last failed" = only re-run what was red. Fast feedback loop.
