# -----------------------------------------
# EXERCISE ANSWERS
# -----------------------------------------
# A shipment of size s is charged a transport surcharge ts and an
# equipment bill eb. Print the grand total s + ts + eb.
#   if s < 1500 :  ts = 10% of s      eb = 90% of s
#   otherwise   :  ts = 500           eb = 98% of s
# +----------------+------------+
# |     Input      |   Output   |
# |       s        |            |
# +----------------+------------+
# |      1312      |     2624.0     |
# |      2300      |     5054.0     |
# |      1899      |     4260.02    |
# +----------------+------------+


# -----------------------------------------
# VARIABLES
# -----------------------------------------
s = input()
ts = 0
eb = 0
total = 0


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
if s < 1500:
    ts = s * 0.1
    eb = s * 0.9
    total = s + ts + eb
    print(total)
else:
    ts = 500
    eb = s * 0.98
    total = s + ts + eb
    print(total)


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# BUG HUNT 4. Run:  pytest 05_debug_workshop -k q7
# This is the single most common crash in the whole course.
