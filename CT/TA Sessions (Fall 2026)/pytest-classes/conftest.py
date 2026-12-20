# -----------------------------------------
# WHAT THIS FILE IS
# -----------------------------------------
# conftest.py is a MAGIC FILENAME. pytest imports it automatically and makes
# every fixture inside it available to every test in this folder and all
# sub-folders. You never import conftest yourself.
#
# A FIXTURE is a helper that a test can ask for BY NAME, just by putting
# that name in the test's brackets:
#
#       def test_something(run_pw):     <-- asking for the run_pw fixture
#           out = run_pw("q1.py", x=6, y=17)
#
# WHY WE NEED ONE HERE
# --------------------
# Your PW files are SCRIPTS, not functions. They hardcode their inputs at
# the top and PRINT the answer. There is nothing to import and call.
#
# So run_pw does what you do by hand, automatically:
#   1. reads the script's source code
#   2. rewrites the variable lines at the top with the inputs we want
#   3. runs that as a real Python program
#   4. hands back whatever it printed
#
# That is literally your "change the variables, run it, look at the output"
# loop from PW2 - done by the machine, for every row of the table, in
# under a second.


# -----------------------------------------
# VARIABLES
# -----------------------------------------
import re
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).parent


# -----------------------------------------
# COMPUTATIONAL LOGIC AND OUTPUT
# -----------------------------------------
def _set_variables(source, values):
    """Replace  name = <anything>  at the start of a line with our value."""
    for name, value in values.items():
        pattern = re.compile(rf"^{re.escape(name)}\s*=.*$", re.MULTILINE)
        source, count = pattern.subn(f"{name} = {value!r}", source, count=1)
        if count == 0:
            raise AssertionError(
                f"the script never assigns a variable called {name!r} - "
                f"check the spelling in your test"
            )
    return source


@pytest.fixture
def run_pw(tmp_path):
    """
    Run a PW-style script with the inputs we choose, and return what it printed.

        out = run_pw("05_debug_workshop/student_code/q1.py", x=6, y=17)
        assert out == "CRIT"

    For a script that uses input(), pass the keystrokes instead:

        out = run_pw("...q7.py", stdin="1312")
    """
    def _run(path, stdin="", **values):
        source = (ROOT / path).read_text()
        if values:
            source = _set_variables(source, values)

        temp_script = tmp_path / Path(path).name
        temp_script.write_text(source)

        result = subprocess.run(
            [sys.executable, str(temp_script)],
            input=stdin,
            capture_output=True,
            text=True,
            timeout=10,
        )
        if result.returncode != 0:
            # Show the script's OWN traceback inside the pytest failure,
            # instead of a useless "exit code 1".
            raise AssertionError(
                f"{path} crashed with these inputs: {values or stdin!r}\n\n"
                f"--- the script's own traceback ---\n{result.stderr}"
            )
        return result.stdout.strip()

    return _run


# -----------------------------------------
# TEST YOUR PROGRAM
# -----------------------------------------
# Nothing to run here. This file only provides helpers.
