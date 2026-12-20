# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# LOOPS AND ITERATION, and how to DEBUG a loop with pytest instead of
# scattering print statements everywhere.
#
# Run:   pytest 08_lists_loops/test_loops.py -v
#
# THE TWO FLAGS THAT MAKE LOOPS DEBUGGABLE
# ----------------------------------------
#   pytest 08_lists_loops/test_loops.py -l
#       -l shows the value of EVERY local variable at the moment of failure.
#       For a loop that means you see what the counter and the accumulator
#       actually held when things went wrong. This replaces print().
#
#   pytest 08_lists_loops/test_loops.py -s
#       -s lets your print() output through, so you can trace an entire
#       loop run when -l is not enough.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import pytest


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------

# ===== range: the off-by-one machine =====================================
def test_range_basics():
    # range(stop) goes from 0 UP TO BUT NOT INCLUDING stop.
    assert list(range(5)) == [0, 1, 2, 3, 4]        # five numbers, no 5
    assert list(range(1, 5)) == [1, 2, 3, 4]        # start, stop
    assert list(range(0, 10, 2)) == [0, 2, 4, 6, 8]  # start, stop, step
    assert list(range(5, 0, -1)) == [5, 4, 3, 2, 1]  # counting down
    assert list(range(0)) == []                      # range(0) is EMPTY


def test_looping_over_a_list_two_ways():
    marks = [10, 20, 30]

    # WAY 1 - directly over the items. Prefer this. No indexes, no off-by-one.
    total = 0
    for m in marks:
        total = total + m
    assert total == 60

    # WAY 2 - over the positions. Needed when you want the index itself.
    total = 0
    for i in range(len(marks)):
        total = total + marks[i]
    assert total == 60

    # WAY 3 - both at once.
    pairs = []
    for i, m in enumerate(marks):
        pairs.append((i, m))
    assert pairs == [(0, 10), (1, 20), (2, 30)]


def test_off_by_one_at_the_start():
    # FAILS ON PURPOSE. range(1, len) skips position 0, so the first
    # mark is never counted. Expected 60, you get 50.
    # Run this with -l and look at  i  and  total  in the output.
    marks = [10, 20, 30]
    total = 0
    for i in range(1, len(marks)):
        total = total + marks[i]
    assert total == 60


def test_off_by_one_at_the_end():
    # FAILS ON PURPOSE, but differently: it CRASHES with IndexError,
    # because range(len + 1) walks one step past the end of the list.
    #
    # LEARN THE DIFFERENCE:
    #   wrong answer  -> your loop bounds are slightly off
    #   IndexError    -> your loop bounds are off THE END
    marks = [10, 20, 30]
    total = 0
    for i in range(len(marks) + 1):
        total = total + marks[i]
    assert total == 60


def test_the_accumulator_reset_bug():
    # FAILS ON PURPOSE. total is created INSIDE the outer loop, so it is
    # wiped on every round and only the last row survives.
    # Classic symptom: the answer equals the LAST item, not the sum.
    rows = [[1, 2], [3, 4]]
    for row in rows:
        total = 0
        for value in row:
            total = total + value
    assert total == 10


def test_while_loop_that_terminates():
    # A while loop needs THREE things or it runs forever:
    #   1. a starting value   2. a condition   3. something that CHANGES
    #                                             the value inside the loop
    count = 0
    total = 0
    while count < 5:
        total = total + count
        count = count + 1        # <-- forget this line and it never ends
    assert total == 10
    assert count == 5


def test_break_and_continue():
    found_at = -1
    marks = [80, 95, 60, 75]
    for i, m in enumerate(marks):
        if m == 60:
            found_at = i
            break                # stop the loop entirely
    assert found_at == 2

    evens = []
    for n in range(10):
        if n % 2 != 0:
            continue             # skip just this round
        evens.append(n)
    assert evens == [0, 2, 4, 6, 8]


def test_modifying_a_list_while_looping_over_it():
    # FAILS ON PURPOSE. Removing items while iterating makes the loop
    # skip elements, because the positions shift underneath it.
    # Expected [1, 3], you get something else. Loop over a COPY instead:
    #     for n in numbers[:]:
    numbers = [1, 2, 2, 3]
    for n in numbers:
        if n == 2:
            numbers.remove(n)
    assert numbers == [1, 3]


def test_nested_loop():
    # A loop inside a loop. The INNER one finishes completely for every
    # single round of the outer one.
    table = []
    for i in range(1, 4):
        row = []
        for j in range(1, 4):
            row.append(i * j)
        table.append(row)
    assert table == [[1, 2, 3], [2, 4, 6], [3, 6, 9]]


def test_a_loop_that_never_ran():
    # Not an error, but a trap: if the range is empty the body NEVER runs,
    # and your accumulator keeps its starting value.
    # Symptom in a traceback:  assert 0 == 60  with nothing crashing.
    marks = []
    total = 0
    for m in marks:
        total = total + m
    assert total == 0


# ===== proving a loop is right, for many inputs at once ==================
@pytest.mark.parametrize(
    "numbers, expected",
    [
        ([1, 2, 3], 6),
        ([10], 10),
        ([], 0),                 # the empty case - ALWAYS include it
        ([-1, 1], 0),
        ([5, 5, 5, 5], 20),
    ],
)
def test_my_own_sum(numbers, expected):
    total = 0
    for n in numbers:
        total = total + n
    assert total == expected


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected: 4 failed, 11 passed. All four failures are deliberate.
#
# DO THIS EXERCISE:
#   1.  pytest 08_lists_loops/test_loops.py -v
#       Note WHICH four fail.
#   2.  pytest 08_lists_loops/test_loops.py -l --tb=long
#       Now read the local variables under each failure. For
#       test_off_by_one_at_the_start you will see  i = 1, 2  and never 0.
#       That IS the bug, printed for you, with no print statements.
#   3.  pytest 08_lists_loops/test_loops.py -k "off_by_one" -l
#       Just the two off-by-one ones, side by side. Compare the shapes:
#       one gives a wrong number, the other gives an IndexError.
