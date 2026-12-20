# -----------------------------------------
# WHAT THIS FILE IS
# -----------------------------------------
# Code under test. Small, realistic, and it contains TWO real bugs.
# We are going to find them by READING pytest output, not by guessing.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
# Inputs arrive as parameters.


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def line_total(price, quantity):
    return price * quantity


def apply_discount(total, percent):
    # BUG 1 (on purpose): this returns the DISCOUNT AMOUNT,
    # not the price after the discount.
    return total * (percent / 100)


def cart_total(prices):
    total = 0
    for p in prices:
        total = total + p
    return total


def cheapest(prices):
    # BUG 2 (on purpose): starts at 0, so nothing positive is ever "cheaper".
    smallest = 0
    for p in prices:
        if p < smallest:
            smallest = p
    return smallest


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
#     pytest 02_traceback_anatomy/test_shop.py
