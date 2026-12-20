# pytest & tracebacks — one-hour session

A teaching workspace built around the way this course actually gives out work:
PW files (hardcoded variables + `print`) and lab files (`qN.py` + `test_qN.py`
with visible and SHA-hidden testcases). Every file uses the same banner comment
layout the students already read in their PW handouts.

**Most tests in here fail on purpose.** That is the material.

## Setup

```bash
cd "Pytest Classes"
python3 -m pytest --version      # 7.x or 8.x is fine
```

Always run pytest **from this folder** (the one with `pytest.ini`). Running it
from somewhere else is what causes `ModuleNotFoundError: No module named 'q1'`.

## Run order

| # | Folder | Time | What it's for |
|---|---|---|---|
| 1 | `01_first_run/` | 5 min | what a test is, the three naming rules, first green run, first red run |
| 2 | `02_traceback_anatomy/` | 10 min | the four zones of a failure block; multi-frame tracebacks |
| 3 | `03_error_gallery/` | 10 min | nine error types, what each one means, where to look first |
| 4 | `04_flags_lab/` | 10 min | every flag worth knowing, with something to point them at |
| 5 | `05_debug_workshop/` | 12 min | five broken PW-style scripts. Students fix them. |
| 6 | `06_lab_format/` | 8 min | the real lab format, including hidden hashed testcases |
| 7 | `07_datatypes_strings/` | 5 min | type and string failures on sight |
| 8 | `08_lists_loops/` | 5 min | off-by-one, accumulators, `-l` instead of `print()` |

## Documents

| File | What it is |
|---|---|
| `STUDENT_GUIDE.pdf` | 12-page walkthrough of every folder — hand this out |
| `STUDENT_GUIDE.tex` | the LaTeX source for that guide |
| `CHEATSHEET.md` | one-page flag and error reference |
| `instructor/LESSON_PLAN.md` | minute-by-minute plan for the hour |
| `instructor/solutions/` | every fix. Don't hand out before the session. |

### Rebuilding the guide

With LaTeX installed, the `.tex` is the real thing:

```bash
pdflatex STUDENT_GUIDE.tex      # run twice, for the contents page
```

This machine has no LaTeX, so the PDF shipped here was built from the same
`.tex` through a small translator:

```bash
python3 instructor/tex_to_html.py
soffice --headless --convert-to pdf STUDENT_GUIDE.html
```

Either way, edit `STUDENT_GUIDE.tex` — it is the single source.

## Expected results

| Command | Result |
|---|---|
| `pytest 01_first_run` | 9 passed, 1 failed |
| `pytest 02_traceback_anatomy` | 4 passed, 3 failed |
| `pytest 03_error_gallery` | 1 passed, 9 failed |
| `pytest 04_flags_lab` | 13 passed, 3 failed, 1 skipped, 1 xfailed |
| `pytest 05_debug_workshop` | 12 passed, 9 failed |
| `pytest 06_lab_format` | 10 passed, 17 failed |
| `pytest 07_datatypes_strings` | 18 passed, 5 failed |
| `pytest 08_lists_loops` | 18 passed, 7 failed |
| `pytest` | 85 passed, 54 failed, 1 skipped, 1 xfailed |

If your counts differ, someone has already fixed something.

## The five things a student should leave with

1. Read the **last line** of the traceback first — it names the error type.
2. In `assert a == b`, **left is what you got, right is what you wanted**.
3. **Check the quotes.** Quotes on one side only is a type problem.
4. `FAILED` = logic. `ERROR`/`collecting` = your file doesn't even load.
5. `pytest -x --lf` is the loop: fix one thing, re-run only that.
