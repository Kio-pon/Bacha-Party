#include <iostream>
#include "LinkedList.h"
using namespace std;

void testCopy(LinkedList l) {
    cout << "Inside passed-by-value function: " << l << endl;
}

int main() {
    cout << "--- Phase 3: Integration Verification ---" << endl;

    int arr[] = {1, 3, 5, 7, 9};
    LinkedList l1(arr, 5);
    cout << "L1 (Array Constructor): " << l1 << endl;

    // Test Copy Constructor
    LinkedList l2 = l1;
    cout << "L2 (Copy of L1): " << l2 << endl;

    // Test Assignment Operator
    LinkedList l3;
    l3 = l1;
    cout << "L3 (Assigned from L1): " << l3 << endl;

    // Test Deep Copy (modify L1, ensure L2/L3 unchanged)
    l1.push_front(0);
    cout << "L1 Modified: " << l1 << endl;
    cout << "L2 Should be original: " << l2 << endl;

    // Test Append
    LinkedList l4;
    l4.push_back(100);
    l4.append(l3);
    cout << "L4 appended with L3: " << l4 << endl;
    cout << "L3 should be empty (moved): " << l3 << endl;

    // Test Split
    LinkedList l4_part2;
    l4.split(l4_part2);
    cout << "L4 Split Part 1: " << l4 << endl;
    cout << "L4 Split Part 2: " << l4_part2 << endl;

    // Test Merge Sorted
    int a[] = {1, 4, 6};
    int b[] = {2, 3, 5, 7};
    LinkedList sorted1(a, 3);
    LinkedList sorted2(b, 4);
    sorted1.merge(sorted2);
    cout << "Merged Sorted: " << sorted1 << endl;

    // Test To Array
    int* exported = sorted1.toArray();
    cout << "Exported Array: ";
    for(int i=0; i<sorted1.size(); i++) cout << exported[i] << " ";
    cout << endl;
    delete[] exported;

    return 0;
}
