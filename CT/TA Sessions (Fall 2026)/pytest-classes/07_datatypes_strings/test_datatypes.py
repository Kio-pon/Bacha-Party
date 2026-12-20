# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# DATATYPES, and how pytest shows you a type problem.
#
# Run:   pytest 07_datatypes_strings/test_datatypes.py -v
#
# THE ONE RULE THAT SOLVES MOST TYPE BUGS
# ---------------------------------------
# In a pytest failure, LOOK AT THE QUOTES.
#       assert '5' == 5        <- quotes on ONE side  = TYPE problem
#       assert 5 == 6          <- no quotes anywhere  = VALUE problem
#       assert '5' == '6'      <- quotes on BOTH sides = VALUE problem
# Two seconds of looking at quotes saves twenty minutes of guessing.
#
# Most tests below PASS. The ones that fail are labelled FAILS ON PURPOSE.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import pytest


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------

# ===== the four types you use every day ==================================
def test_the_four_basic_types():
    assert type(42) is int
    assert type(3.14) is float
    assert type("hello") is str
    assert type(True) is bool


def test_what_division_returns():
    # THE CLASSIC. In Python 3, / ALWAYS gives a float, even 10 / 2.
    assert 10 / 2 == 5.0
    assert type(10 / 2) is float

    # // is FLOOR division: it chops the decimals off, keeping the type.
    assert 7 // 2 == 3
    assert type(7 // 2) is int

    # % is the remainder.
    assert 7 % 2 == 1


def test_equal_value_but_different_type():
    # BOTH of these are True. == compares VALUE, and Python is happy to
    # compare an int with a float.
    assert 20 == 20.0
    # But the TYPES are different, and sometimes that is what matters.
    assert type(20) is not type(20.0)


def test_bool_is_secretly_a_number():
    # Surprising but useful: True is 1 and False is 0.
    assert True == 1
    assert False == 0
    assert True + True == 2
    # This is why  sum([True, False, True])  counts your Trues.
    assert sum([True, False, True]) == 2


# ===== input() and conversion ============================================
def test_input_always_gives_a_string():
    # We cannot type at the keyboard inside a test, so we pretend:
    typed = "25"                 # this is exactly what input() would return
    assert type(typed) is str
    assert typed != 25           # text "25" is NOT the number 25
    assert int(typed) == 25      # THIS is the conversion you keep forgetting


def test_converting_between_types():
    assert int("42") == 42
    assert float("3.5") == 3.5
    assert str(42) == "42"
    assert int(3.99) == 3         # int() CHOPS, it does not round
    assert round(3.99) == 4       # round() rounds


def test_int_of_a_decimal_string_fails():
    # int("3.5") does NOT work. You must go through float first.
    with pytest.raises(ValueError):
        int("3.5")
    assert int(float("3.5")) == 3


# ===== the float trap ====================================================
def test_floats_are_not_exact():
    # FAILS ON PURPOSE. 0.1 + 0.2 is 0.30000000000000004.
    # Nothing is broken. Binary cannot store 0.1 exactly, the same way
    # decimal cannot store 1/3 exactly.
    assert 0.1 + 0.2 == 0.3


def test_floats_compared_properly():
    # THE FIX: approx means "close enough for a decimal".
    assert 0.1 + 0.2 == pytest.approx(0.3)
    # You can set how close is close enough:
    assert 4260.0199999 == pytest.approx(4260.02, abs=0.001)


# ===== None ==============================================================
def test_none_is_not_zero():
    # A function with no return statement gives back None.
    def forgot_to_return():
        result = 5 * 5

    assert forgot_to_return() is None
    # None is NOT 0, NOT "" and NOT False-the-value. It is its own thing.
    assert None != 0
    # Always compare to None with  is  , never with  == .


def test_none_in_a_traceback():
    # FAILS ON PURPOSE.
    # If a pytest failure says  assert None == 42  then the very first
    # thing to check is: did your function forget its  return  statement?
    def broken():
        42

    assert broken() == 42


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected: 2 failed, 9 passed. Both failures are deliberate.
#
#     pytest 07_datatypes_strings/test_datatypes.py -v
#     pytest 07_datatypes_strings/test_datatypes.py -k "float"
#     pytest 07_datatypes_strings/test_datatypes.py -k "not float"
