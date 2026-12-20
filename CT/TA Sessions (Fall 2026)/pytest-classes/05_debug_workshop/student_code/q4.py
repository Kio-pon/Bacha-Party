# -----------------------------------------
# EXERCISE ANSWERS
# -----------------------------------------
# Which deal is better value? Compare price-per-unit p1/d1 against p2/d2.
# Print -1 if the first is cheaper per unit, 1 if the second is, 0 if equal.
# +---------------------+------------+
# |        Input        |   Output   |
# |  d1   d2   p1   p2  |            |
# +---------------------+------------+
# |  7     2    7    2  |    0          |
# |  10    3    5   12  |    -1        |
# |  12    3    2    9  |    -1        |
# +---------------------+------------+


# -----------------------------------------
# VARIABLES
# -----------------------------------------
# Inputs = d1,d2,p1,p2
d1 = 10
d2 = 3
p1 = 5
p2 = 12


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
if (p1 // d1) < (p2 // d2):
    print(-1)
elif (p1 // d1) > (p2 // d2):
    print(1)
else:
    print(0)


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# BUG HUNT 2. Run:  pytest 05_debug_workshop -k q4
