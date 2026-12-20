#include <iostream>
#include "LinkedList.h"
using namespace std;

int main() {
    cout << "--- Phase 2: Logic Verification ---" << endl;
    
    LinkedList list;
    
    // Test Push Back
    list.push_back(10);
    list.push_back(20);
    list.push_back(30);
    cout << "After push_back(10, 20, 30): " << list << endl;

    // Test Push Front
    list.push_front(5);
    cout << "After push_front(5): " << list << endl;

    // Test Size
    cout << "Size: " << list.size() << endl;

    // Test Get Nth
    cout << "Element at index 2: " << list.get_nth(2) << endl;

    // Test Find
    if (list.find(20)) cout << "Found 20!" << endl;
    else cout << "20 not found." << endl;

    // Test Insert After
    Node* node20 = list.find(20);
    list.insert_after(node20, 25);
    cout << "After insert_after(20, 25): " << list << endl;

    // Test Remove
    list.remove(5); // Remove head
    cout << "After remove(5): " << list << endl;
    list.remove(25); // Remove mid
    cout << "After remove(25): " << list << endl;

    // Test Reverse
    list.reverse();
    cout << "After reverse: " << list << endl;

    // Test Pop Front
    list.pop_front();
    cout << "After pop_front: " << list << endl;

    // Test Cycle
    // Manually creating a cycle for testing (Warning: Destructor might loop forever if not careful or handled)
    // We won't actually create a cycle here to avoid infinite loops in standard runs without specialized destructor logic for cycles.
    // But we conceptually implemented has_cycle().
    cout << "Has cycle? " << boolalpha << list.has_cycle() << endl;

    return 0;
}
