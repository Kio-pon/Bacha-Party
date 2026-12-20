# -----------------------------------------
# WHAT THIS FILE TEACHES
# -----------------------------------------
# LISTS: building them, changing them, and the three list bugs that produce
# the weirdest-looking pytest failures.
#
# Run:   pytest 08_lists_loops/test_lists.py -v
#
# HOW PYTEST SHOWS A LIST FAILURE
# -------------------------------
#   E       assert [1, 2, 3] == [1, 2, 4]
#   E         At index 2 diff: 3 != 4
#
# "At index 2 diff" is pytest doing the comparing FOR you. It tells you the
# exact POSITION that differs, so you do not have to count along the line.
# For different lengths it says  Left contains one more item: 4  instead.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import pytest

MARKS = [80, 95, 60, 75]


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------

# ===== the basics ========================================================
def test_list_indexing():
    assert MARKS[0] == 80
    assert MARKS[-1] == 75
    assert len(MARKS) == 4
    assert MARKS[len(MARKS) - 1] == 75


def test_list_index_error():
    # 4 items -> positions 0,1,2,3. There is no [4].
    with pytest.raises(IndexError):
        MARKS[4]


def test_slicing_a_list():
    assert MARKS[0:2] == [80, 95]
    assert MARKS[2:] == [60, 75]
    assert MARKS[::-1] == [75, 60, 95, 80]


def test_lists_can_be_changed_strings_cannot():
    # A list is MUTABLE: you can change an item in place.
    scores = [1, 2, 3]
    scores[0] = 99
    assert scores == [99, 2, 3]

    # A string is IMMUTABLE: the same move raises an error.
    word = "abc"
    with pytest.raises(TypeError):
        word[0] = "X"


def test_adding_and_removing():
    items = []
    items.append(10)            # append adds ONE item to the end
    items.append(20)
    assert items == [10, 20]

    items.extend([30, 40])      # extend adds EACH item of another list
    assert items == [10, 20, 30, 40]

    items.append([50, 60])      # append with a list adds it as ONE item
    assert items == [10, 20, 30, 40, [50, 60]]
    assert len(items) == 5      # not 6! the nested list counts as one

    items.pop()
    items.remove(10)
    assert items == [20, 30, 40]


def test_the_built_ins_that_do_your_homework():
    assert sum(MARKS) == 310
    assert max(MARKS) == 95
    assert min(MARKS) == 60
    assert len(MARKS) == 4
    assert sorted(MARKS) == [60, 75, 80, 95]
    assert sum(MARKS) / len(MARKS) == 77.5


def test_sort_returns_none():
    # FAILS ON PURPOSE - and this failure is a rite of passage.
    #   sorted(list)  gives you a NEW sorted list
    #   list.sort()   sorts IN PLACE and returns None
    # So  x = marks.sort()  makes x None. If a traceback ever says
    #   assert None == [60, 75, 80, 95]
    # you used .sort() where you needed sorted().
    marks = [80, 95, 60, 75]
    assert marks.sort() == [60, 75, 80, 95]


def test_sort_done_properly():
    marks = [80, 95, 60, 75]
    marks.sort()                        # sorts in place
    assert marks == [60, 75, 80, 95]
    assert sorted([3, 1, 2]) == [1, 2, 3]   # or use sorted()


def test_two_names_one_list():
    # FAILS ON PURPOSE. b = a does NOT make a copy. Both names point at
    # the SAME list, so changing one changes "both".
    # If a test fails because a list you never touched has changed,
    # this is why. Copy with  b = a.copy()  or  b = a[:]  .
    a = [1, 2, 3]
    b = a
    b.append(4)
    assert a == [1, 2, 3]


def test_at_index_diff_message():
    # FAILS ON PURPOSE - this one exists purely so you can see the
    # "At index 2 diff" line pytest prints for lists.
    assert [1, 2, 3, 4] == [1, 2, 99, 4]


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Expected: 3 failed, 8 passed. All three failures are deliberate.
#
#     pytest 08_lists_loops/test_lists.py -v
#     pytest 08_lists_loops/test_lists.py -k "sort"
