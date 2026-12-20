#include <iostream>
#include <vector>
#include <list>
using namespace std;

// Base Node for context
struct Node {
    int data;
    Node* next;
    Node(int val) : data(val), next(nullptr) {}
    // ~Node() { delete next; } // Dangerous recursive destructor for Q1
};

// 1. Recursive Destructor Trap
void q1_recursive_destructor() {
    cout << "Q1: Recursive Destructor Trap" << endl;
    cout << "If ~Node() { delete next; } is defined, deleting the head triggers a chain of recursive calls." << endl;
    cout << "To crash it with Stack Overflow: " << endl;
    cout << "LinkedList list; for(int i=0; i<100000; ++i) list.push_back(i); // Create massive list" << endl;
    cout << "When 'list' goes out of scope, ~Node calls ~Node recursively 100,000 times -> Crash." << endl;
}

// 2. Self-Assignment Check
class SafeList {
public:
    Node* head = nullptr;
    SafeList& operator=(const SafeList& other) {
        // Answer:
        if (this == &other) return *this; 
        
        // Copy logic...
        cout << "Q2: Check skipped copy logic." << endl;
        return *this;
    }
};

// 3. Const Correctness
class ConstDemo {
    Node* head;
public:
    ConstDemo() : head(new Node(10)) {}
    // Answer:
    int peek() const {
        if (!head) throw runtime_error("Empty");
        return head->data;
    }
};

// 4. Dangling Reference
void q4_dangling_reference() {
    cout << "\nQ4: The Dangling Reference" << endl;
    /*
    Node* temp = new Node(10);
    int& ref = temp->data;
    delete temp; // pop_front logic
    cout << ref; // Use after free
    */
    cout << "Error: 'Use After Free' or accessing invalid memory. The reference 'ref' refers to memory that has been deallocated." << endl;
}

// 5. Memory Leak in Swap
void q5_swap_leak() {
    cout << "\nQ5: Memory Leak in Swap" << endl;
    Node* a = new Node(1);
    Node* b = new Node(2);
    
    // Bad: a = b; b = a; // Overwrites 'a' pointer, leaks original node 'a' points to.
    
    // Correct:
    Node* temp = a;
    a = b;
    b = temp;
    
    cout << "Corrected swap logic using temp pointer used." << endl;
    delete a; delete b; // Cleanup
}

// 6. Exception Safety
void q6_exception_safety() {
    cout << "\nQ6: Exception Safety" << endl;
    cout << "Original (Bad): \nhead = temp; \nNode* temp = new Node(val); // Error here leaves head invalid or incomplete?" << endl;
    // Actually the prompt was: 
    // head = temp; Node* temp = new Node(val); temp->next = head; 
    // If new Node throws, nothing happens to head yet? Actually prompt implies reordering for safety.
    
    cout << "Strong Guarantee Reordering:" << endl;
    cout << "Node* temp = new Node(val); // 1. Do dangerous work first (allocation)" << endl;
    cout << "temp->next = head;          // 2. Link to list" << endl;
    cout << "head = temp;                // 3. Commit change (no-throw)" << endl;
}

// 7. Virtual Destructor
class BaseLL {
public:
    // virtual ~BaseLL() {} // Missing this causes the issue
};
class Stack : public BaseLL {
public:
    ~Stack() { cout << "Stack Destructor" << endl; }
};
void q7_virtual_destructor() {
    cout << "\nQ7: Virtual Destructor Failure" << endl;
    cout << "BaseLL* ptr = new Stack();" << endl;
    cout << "delete ptr; // Unspecified behavior. Stack destructor NOT called if BaseLL destructor is not virtual." << endl;
}

// 8. Deep Copy Fail
void q8_deep_copy_fail() {
    cout << "\nQ8: Deep Copy Fail (Double Free)" << endl;
    cout << "If copy ctor is: head = other.head; (Shallow Copy)" << endl;
    cout << "main() {\n  LinkedList l1;\n  { LinkedList l2 = l1; } // l2 dtor deletes nodes\n  // l1 now has dangling head\n} // l1 dtor tries to delete again -> Double Free." << endl;
}

// 9. Iterator Invalidation
void q9_iterator_invalidation() {
    cout << "\nQ9: Iterator Invalidation" << endl;
    list<int> L = {1, 2, 3};
    auto it = L.begin();
    while (it != L.end()) {
        if (*it == 2) {
            // L.erase(it); // INVALID: it becomes a dangling iterator
            it = L.erase(it); // Correct: update it to the next valid element
        } else {
            ++it;
        }
    }
    cout << "Loop safely removed element." << endl;
}

// 10. Pointer Math
void q10_pointer_math() {
    cout << "\nQ10: Pointer Math" << endl;
    cout << "Node* mid = head + (size()/2); // Fails because Node* is not an array iterator. Memory is not contiguous/random access." << endl;
    cout << "Correct: Use a loop (or slow/fast pointers)." << endl;
}

int main() {
    cout << "--- Phase 5: Bonus Challenge Scenarios ---" << endl;
    q1_recursive_destructor();
    
    SafeList s1, s2;
    s1 = s2; // Test Q2
    
    ConstDemo cd;
    cout << "Q3 Peek: " << cd.peek() << endl;
    
    q4_dangling_reference();
    q5_swap_leak();
    q6_exception_safety();
    q7_virtual_destructor();
    q8_deep_copy_fail();
    q9_iterator_invalidation();
    q10_pointer_math();
    
    return 0;
}
