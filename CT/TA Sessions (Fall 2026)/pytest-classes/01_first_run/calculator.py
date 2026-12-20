# -----------------------------------------
# WHAT THIS FILE IS
# -----------------------------------------
# This is the CODE UNDER TEST. It is not a test file.
# It is written the same way as your PW files, except the answers are
# RETURNED instead of PRINTED. That one change is what makes testing easy.
#
#   print(x)   -> shows x on the screen, then throws it away
#   return x   -> hands x back to whoever called, so a test can check it


# -----------------------------------------
# VARIABLES
# -----------------------------------------
# Nothing hardcoded here. The INPUTS arrive as function parameters,
# which means we can try many inputs without editing the file.


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def add(a, b):
    return a + b


def subtract(a, b):
    return a - b


def is_adult(age):
    return age >= 18


def grade(marks):
    if marks >= 91:
        return "A"
    elif marks >= 80:
        return "B"
    elif marks >= 70:
        return "C"
    else:
        return "F"


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Do NOT test it by editing variables at the top like in PW2.
# The tests live in test_calculator.py. Run:
#     pytest 01_first_run
print(add(2, 3))  # Should return 5
for i in range(5):
    print(subtract(10, i))  # Should return 10, 9, 8, 7, 6
print(is_adult(17))  # Should return False
print(is_adult(18))  # Should return True
print(grade(90))  # Should return "B"