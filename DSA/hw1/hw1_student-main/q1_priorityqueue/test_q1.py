import pytest
import hashlib

from q1 import main

inputs = [
    # Visible Testcases
    ('inputs/input1.txt', ([None ,None ,None ,None ,None ,None ,None ,None ,None ,None ,'B1','B2',None ,None ,None] , [0, 5, 10] , [0, 5, 11]), True), 
    ('inputs/input2.txt', ([None ,None ,None ,None ,None ,None ,None ,None ,None ,None ,None ,'B2','B3',None ,None] , [0, 5, 11] , [0, 5, 12]), True), 
    ('inputs/input3.txt', ([None, None, None, None, None, None, 'B1', None, None, None], [0, 3, 6], [0, 3, 6]), True), 
    ('inputs/input4.txt', ([None, None, None, None, None], [0], [0]), True), 
    ('inputs/input5.txt', (['A1', 'B1', 'C1', 'D1'], [0, 1, 2, 3], [0, 1, 2, 3]), True), 
    ('inputs/input6.txt', ([None, None, None, None, None, None, None, None, None, None, None, None, None, None, None], [0, 5, 10], [0, 5, 10]), True), 

    # # Hidden Testcases
    ('inputs/input7.txt', 'e1216cdd313d6d37cccaaa36d3ca988d6b688caa64998eb2f65519b92e82b146', False), 
    ('inputs/input8.txt', '04f106c180b4659dc9d69f3cd7b8d5a1399e18652563074f9762b5e55c223b56', False), 
    ('inputs/input9.txt', '59183b92a17d9974999178ac2b959061603f90e49e3639f35e49e6d22f69a8e0', False), 
    ('inputs/input10.txt', '24a8be815053433e0591755b9492ced31c57186b2276493fd623e2e83fafa301', False), 
    ('inputs/input11.txt', '9da35820396956e45659842e35dbe00e7015313ea81095c5c797365c783242a6', False), 
    ('inputs/input12.txt', 'ffa3f74ec33b9868da602d2679fdd49bb19f9a23f5eab10186dc9d8b0169ecd5', False)
    ]

def hashcode(n: int) -> str:
    return hashlib.sha256(str(n).encode("utf-8")).hexdigest()

@pytest.mark.parametrize("filename, output, testcase", inputs)
def test_q3(filename, output, testcase):
    if testcase == True:
        assert main(filename) == output
    else:
        assert hashcode(main(filename)) == output