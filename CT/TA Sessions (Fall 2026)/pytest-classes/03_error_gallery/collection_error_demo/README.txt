COLLECTION ERRORS - when pytest cannot even START your file
===========================================================

Everything so far was a test FAILING. This is different: this is pytest
being unable to READ your file at all. It looks completely different in
the output, and beginners lose a lot of time because they do not notice.

TRY IT:
    cp broken_syntax.py.txt test_broken_syntax.py
    pytest 03_error_gallery/collection_error_demo
    (then delete test_broken_syntax.py again)

WHAT YOU SEE:

    ==================== ERRORS ====================
    ______ ERROR collecting test_broken_syntax.py ______
    E     IndentationError: expected an indented block after 'if' statement
    ...
    ================ short test summary info ================
    ERROR 03_error_gallery/collection_error_demo/test_broken_syntax.py
    !!!!!!!! Interrupted: 1 error during collection !!!!!!!!

HOW TO TELL THEM APART - THE THREE WORDS THAT MATTER:

    FAILED   -> your test ran and disagreed with your code.  Logic problem.
    ERROR    -> the test could not run at all.                Setup/import problem.
    collecting / Interrupted
             -> pytest could not even IMPORT the file.        Syntax problem.

"0 tests ran" is the giveaway. If pytest says   no tests ran   or
   Interrupted: N errors during collection
then STOP looking at your logic. You have a syntax or import error.

THE OTHER COMMON COLLECTION ERROR:

    E   ModuleNotFoundError: No module named 'calculator'

means pytest cannot find the file you imported. Check:
  1. Are you running pytest from the PROJECT ROOT (the folder with pytest.ini)?
  2. Is the spelling of the filename exactly right?
  3. Is the file actually in the folder you think it is?
