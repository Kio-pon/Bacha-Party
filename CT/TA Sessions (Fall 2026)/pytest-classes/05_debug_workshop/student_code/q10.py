# -----------------------------------------
# EXERCISE ANSWERS
# -----------------------------------------
# Two students A and B are scored on reading, writing and counting.
# Whoever wins more of the three categories wins overall. Equal = TIE.
# +----------------+------------+
# |     Input      |   Output   |
# |  ra   wa   ca  |            |
# |  rb   wb   cb  |            |
# +----------------+------------+
# |  34    5    6  |    A        |
# |  23    5    6  |            |
# +----------------+------------+
# |  123  14    5  |    B        |
# |  323   1    6  |            |
# +----------------+------------+
# |  199  14   16  |    TIE        |
# |  199  13   17  |            |
# +----------------+------------+


# -----------------------------------------
# VARIABLES
# -----------------------------------------
# Inputs = ra,wa,ca,rb,wb,cb
ra = 123
wa = 14
ca = 5
rb = 323
wb = 1
cb = 6


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
counta = 0
countb = 0

if ra > rb:
    counta = counta + 1
elif ra < rb:
    countb = countb + 1

if wa > wb:
    counta = counta + 1
elif wa < wb:
    countb = countb + 1

if ca > cb:
    counta = counta + 1
elif ca < cb:
    counta = counta + 1

if counta > countb:
    print("A")
elif countb > counta:
    print("B")
else:
    print("TIE")


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# BUG HUNT 5. Run:  pytest 05_debug_workshop -k q10
# One character is wrong. Read the counting block very carefully.
