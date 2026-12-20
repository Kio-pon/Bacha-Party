# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# WHAT TO DO WHEN THE TRACEBACK HAS MORE THAN ONE FRAME.
#
# Run:    pytest 02_traceback_anatomy/test_nested_traceback.py
#
# The failure here is NOT in the test. The test calls a function, which
# calls another function, which calls a third one, and the crash happens
# deep down. pytest shows you the WHOLE CHAIN, separated by dashed lines:
#
#       def test_checkout_crashes_deep_down():
#   >       assert checkout([100.5, 199.5], "0.15") == 345.0
#   test_nested_traceback.py:38:
#   _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
#   test_nested_traceback.py:34: in checkout
#       return total_with_tax(subtotal, rate)
#   test_nested_traceback.py:28: in total_with_tax
#       return amount + tax_for(amount, rate)
#   _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
#
#   amount = 300.0, rate = '0.15'          <-- THE VALUES AT THE MOMENT OF DEATH
#
#       def tax_for(amount, rate):
#   >       return amount * rate
#   E       TypeError: can't multiply sequence by non-int of type 'float'
#
#   test_nested_traceback.py:24: TypeError
#
#
# READ IT TOP TO BOTTOM AS A STORY:
#   "the test called checkout(), which called total_with_tax(),
#    which called tax_for(), and THAT is where it died."
#
#   the LAST frame  = WHERE it crashed
#   the frames above = HOW you got there
#
# BUT: the bug is usually NOT in the last frame. The last frame is the
# victim. Look at the line   amount = 300.0, rate = '0.15'   - pytest is
# handing you the smoking gun. rate has QUOTES around it. It is a STRING.
# So the real bug is whoever passed a string in. Walk back up the frames
# until you find who did that.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import pytest


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def tax_for(amount, rate):
    return amount * rate


def total_with_tax(amount, rate):
    return amount + tax_for(amount, rate)


def checkout(items, rate):
    subtotal = sum(items)
    # BUG: rate arrives as the string "0.15", not the number 0.15
    return total_with_tax(subtotal, rate)


def test_checkout_crashes_deep_down():
    assert checkout([100.5, 199.5], "0.15") == 345.0


def test_same_bug_but_we_expect_it():
    # pytest.raises says: "I EXPECT this to blow up, and with THIS error."
    #   it blows up that way   -> test PASSES
    #   it does not blow up    -> test FAILS
    # Use this when the CORRECT behaviour is to raise an error.
    with pytest.raises(TypeError):
        checkout([100.5, 199.5], "0.15")


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected result: 1 passed, 1 failed.
#
# Now try these three and compare how much you get shown:
#     pytest 02_traceback_anatomy/test_nested_traceback.py --tb=long
#     pytest 02_traceback_anatomy/test_nested_traceback.py --tb=short
#     pytest 02_traceback_anatomy/test_nested_traceback.py --tb=line
#
# --tb=long  (default) every frame, every local value
# --tb=short just the file:line of each frame - best for a long chain
# --tb=line  ONE line per failure - best when 40 tests are red at once
