# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# THE ERROR GALLERY.
# Every error below is one you WILL hit in PW assignments. For each one:
#
#   * what the last line of the traceback says
#   * what it ACTUALLY means in plain English
#   * where to look first
#
# Run:    pytest 03_error_gallery -v --tb=short
#
# Every test in here FAILS on purpose. That is the point. Do not fix them
# yet - read them. There is a fixing exercise at the bottom.
#
# THE GOLDEN RULE
# ---------------
# The LAST line of a traceback is the error TYPE and MESSAGE.
# Read that line FIRST, before anything else. It tells you which of the
# categories below you are in, and each category has a different fix.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
# nothing to set up - each test is self-contained


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------

# ===== 1. AssertionError =================================================
# LAST LINE:  E  assert 7 == 8
# MEANS:      Your code RAN FINE. It just produced the wrong answer.
# LOOK AT:    the two values pytest printed. Left = got, right = wanted.
# NOT a crash. This is the "my logic is wrong" error.
def test_1_assertion_error():
    total = 3 + 4
    assert total == 8


# ===== 2. NameError ======================================================
# LAST LINE:  E  NameError: name 'totl' is not defined
# MEANS:      You used a name Python has never seen. 99% of the time it is
#             a TYPO, or you used a variable before you created it.
# LOOK AT:    the name in the quotes. Compare it letter by letter with
#             where you defined it.
def test_2_name_error():
    total = 10
    assert totl == 10          # noqa: F821  <- typo: totl vs total


# ===== 3. TypeError ======================================================
# LAST LINE:  E  TypeError: can only concatenate str (not "int") to str
# MEANS:      You mixed two datatypes that do not go together.
# LOOK AT:    the two type names in the message. 'str' almost always means
#             something came from input() and you forgot int() or float().
# THIS IS THE #1 ERROR IN PW ASSIGNMENTS THAT USE input().
def test_3_type_error():
    age = "18"                 # a STRING, as if it came from input()
    assert age + 1 == 19


# ===== 4. ValueError =====================================================
# LAST LINE:  E  ValueError: invalid literal for int() with base 10: 'abc'
# MEANS:      Right TYPE of operation, impossible VALUE.
#             int() was given something that is not a number.
# LOOK AT:    the value in quotes at the end - that is the bad input.
def test_4_value_error():
    assert int("abc") == 0


# ===== 5. ZeroDivisionError ==============================================
# LAST LINE:  E  ZeroDivisionError: division by zero
# MEANS:      Something you divided by was 0.
# LOOK AT:    the divisor. Ask: can it ever be zero? Guard it with an if.
def test_5_zero_division():
    price = 100
    quantity = 0
    assert price / quantity == 0


# ===== 6. IndexError =====================================================
# LAST LINE:  E  IndexError: list index out of range
# MEANS:      You asked for a position the list does not have.
# LOOK AT:    len(the_list). Remember: a list of 3 items has positions
#             0, 1, 2. There is NO position 3. The last one is len - 1.
def test_6_index_error():
    marks = [80, 90, 75]
    assert marks[3] == 75      # the last one is marks[2], or marks[-1]


# ===== 7. KeyError =======================================================
# LAST LINE:  E  KeyError: 'Physics'
# MEANS:      You asked a dictionary for a key it does not have.
# LOOK AT:    the key in the quotes. Check spelling and capitalisation.
def test_7_key_error():
    marks = {"Maths": 90, "English": 75}
    assert marks["Physics"] == 90


# ===== 8. AttributeError =================================================
# LAST LINE:  E  AttributeError: 'int' object has no attribute 'upper'
# MEANS:      You called a method that this datatype does not have.
# LOOK AT:    the TYPE name at the start. .upper() is a STRING method.
#             You called it on an int. Usually the variable is not the
#             type you thought it was.
def test_8_attribute_error():
    roll_number = 12345
    assert roll_number.upper() == "12345"


# ===== 9. Float comparison - the one that looks insane ===================
# LAST LINE:  E  assert 0.30000000000000004 == 0.3
# MEANS:      Nothing is broken. Computers store decimals in binary and
#             0.1 has no exact binary form, exactly like 1/3 has no exact
#             decimal form. Tiny rounding dust is NORMAL.
# THE FIX:    never use == on floats. Use pytest.approx().
#             See the passing version right below.
def test_9_float_equality_trap():
    assert 0.1 + 0.2 == 0.3


def test_9b_float_done_properly():
    # THIS ONE PASSES. approx means "close enough for a decimal number".
    assert 0.1 + 0.2 == pytest.approx(0.3)


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected result: 9 failed, 1 passed.
#
# YOUR TURN (10 minutes):
#   Run          pytest 03_error_gallery -v --tb=line
#   That gives you ONE line per failure - a checklist of 9 errors.
#   Now fix them one at a time, and after each fix run:
#          pytest 03_error_gallery --lf -x
#   --lf  only re-runs what failed last time
#   -x    stops at the FIRST failure, so you work on one error at a time
#
#   Keep going until you get:  10 passed.

import pytest  # noqa: E402  (imported down here so test 9b reads cleanly)
