# pytest cheat sheet

## Running

| Command | What it does |
|---|---|
| `pytest` | run everything from the project root |
| `pytest 05_debug_workshop` | one folder |
| `pytest 06_lab_format/test_q1.py` | one file |
| `pytest test_q1.py::test_q1` | one test (`::` means "inside") |
| `pytest "test_q1.py::test_q1[rhythm-0-True]"` | one parametrized row |
| `python -m pytest` | use this if `pytest` is "not recognised" |

## How much output

| Flag | Effect |
|---|---|
| `-v` | one line per test, with its name |
| `-q` | quiet — dots and counts only |
| `--tb=long` | default: every frame, every local |
| `--tb=short` | file:line of each frame — best for deep call chains |
| `--tb=line` | ONE line per failure — best when everything is red |
| `--tb=no` | counts only |
| `-l` | show local variable values at the point of failure |
| `-s` | let `print()` through (passing tests hide it by default) |
| `-rA` | give a reason for every result, including skips |

## Which tests

| Flag | Effect |
|---|---|
| `-k "maths"` | tests with `maths` in the name |
| `-k "string or slow"` | either |
| `-k "maths and not wrong"` | and / not work too |
| `-m slow` | tests marked `@pytest.mark.slow` |
| `-m "not slow"` | everything except those |
| `--collect-only` | list tests without running them |

## Only what's broken

| Flag | Effect |
|---|---|
| `-x` | stop at the first failure |
| `--maxfail=2` | stop after 2 |
| `--lf` | re-run only what failed last time |
| `--ff` | failures first, then the rest |
| `--durations=3` | the 3 slowest tests |

**The combination you'll actually live in:** `pytest -x -q --tb=short`

## Progress line symbols

```
.  passed      F  failed       E  error (crashed outside the test body)
s  skipped     x  xfailed      X  xpassed (expected to fail but didn't)
```

## Reading the failure

```
______________________ test_apply_discount _______________________   (1) WHICH test

    def test_apply_discount():                                       (2) THE CODE
>       assert apply_discount(200, 10) == 180                            > = failing line
E       assert 20.0 == 180                                               E = explanation
E        +  where 20.0 = apply_discount(200, 10)

test_shop.py:23: AssertionError                                      (3) FILE:LINE:ERRORTYPE

FAILED test_shop.py::test_apply_discount - assert 20.0 == 180        (4) SUMMARY
```

`assert actual == expected` — **left of `==` is what you got, right is what you wanted.**

## Error → what to look at first

| Last line of the traceback | It means | Look at |
|---|---|---|
| `AssertionError: assert 7 == 8` | ran fine, wrong answer | your logic |
| `NameError: name 'totl' ...` | name never defined | a typo |
| `TypeError: ... 'str' and 'int'` | mixed datatypes | a missing `int()`/`float()` around `input()` |
| `ValueError: invalid literal for int()` | right op, impossible value | the value in quotes |
| `ZeroDivisionError` | divided by 0 | can the divisor be 0? guard it |
| `IndexError: index out of range` | no such position | `len()`; last index is `len-1` |
| `KeyError: 'Physics'` | no such dict key | spelling, capitalisation |
| `AttributeError: 'int' has no 'upper'` | wrong method for the type | is the variable the type you think? |
| `assert None == 42` | function returned nothing | a missing `return` |
| `assert '42' == 42` | quotes on one side only | a type problem, not a value problem |
| `assert 0.30000000000000004 == 0.3` | float rounding, normal | use `pytest.approx()` |

## FAILED vs ERROR vs collection error

- **FAILED** — the test ran and disagreed with your code → logic problem
- **ERROR** — the test couldn't run → setup/import problem
- **`Interrupted: N errors during collection`** — pytest couldn't even import the file → syntax problem. `0 tests ran` is the giveaway; stop reading your logic.

## Writing tests

```python
import pytest

def test_name():
    assert thing() == expected

with pytest.raises(TypeError):      # I EXPECT this to blow up
    broken()

assert 0.1 + 0.2 == pytest.approx(0.3)      # floats

@pytest.mark.parametrize("a, b, expected", [   # your input/output table, in code
    (2, 3, 5),
    (0, 0, 0),
])
def test_add(a, b, expected):
    assert add(a, b) == expected

@pytest.mark.skip(reason="not covered yet")
@pytest.mark.xfail(reason="known bug")
```

Rules: file `test_*.py`, function `test_*()`, no arguments (unless it's a fixture).
