# -----------------------------------------
# EXERCISE ANSWERS
# -----------------------------------------
# A parcel can be picked up on day d only if a <= d <= b.
# Before that window print Too Early, after it print Too Late.
# +-----------------+------------+
# |      Input      |   Output   |
# |  d     a     b  |            |
# +-----------------+------------+
# |  4     5     6  |  Too Early          |
# |  9     2    21  |  Pickup Allowed          |
# |  30    2    21  |  Too Late          |
# +-----------------+------------+


# -----------------------------------------
# VARIABLES
# -----------------------------------------
# Inputs = d,a,b
d = 30
a = 2
b = 21


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
if d < a:
    print("Too Early")
elif d > a and d < b:
    print("Pickup Allowed")
elif d > b:
    print("Too Late")


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# BUG HUNT 3. Run:  pytest 05_debug_workshop -k q6
# This one is sneaky: for the three inputs in the table above it is CORRECT.
# The test finds an input the table never tried.
