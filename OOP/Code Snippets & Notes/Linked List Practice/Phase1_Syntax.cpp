#include <iostream>
using namespace std;

// Base Code Context
struct Node {
    int data;
    Node* next;

    Node(int val) : data(val), next(nullptr) {}
};

// Q4: Null Check
bool isEmpty(Node* head) {
    return head == nullptr;
}

int main() {
    cout << "--- Phase 1: Syntax Questions ---" << endl;

    // Q1: Object Creation
    // "Write the single line to create a Node pointer named temp pointing to a new node with data = 10 on the heap."
    Node* temp = new Node(10);
    cout << "Q1: Node created with data " << temp->data << endl;

    // Q2: Pointer Assignment
    // "You have Node* a and Node* b. Write the line to make a point to the same node as b."
    Node* b = new Node(20);
    Node* a = nullptr;
    a = b; // Answer
    cout << "Q2: a data (" << a->data << ") == b data (" << b->data << ")" << endl;

    // Q3: Member Access
    // "You have Node* current. Write the line to print the data of the node after current."
    // Setup for demo:
    Node* current = new Node(30);
    current->next = new Node(40);
    cout << "Q3: Data of node after current: " << current->next->data << endl; // Answer

    // Q4: Null Check (Function defined above)
    cout << "Q4: isEmpty(nullptr)? " << boolalpha << isEmpty(nullptr) << endl;

    // Q5: Delete Syntax
    // "You have Node* temp. Write the two lines to delete the node temp points to and then set temp to nullptr."
    // We'll use the 'temp' from Q1.
    delete temp; // Line 1
    temp = nullptr; // Line 2
    cout << "Q5: Node deleted and temp set to nullptr." << endl;

    // Q6: Fix the Error
    // "Node* ptr = new Node(5); cout << ptr.data;" 
    Node* ptr = new Node(5);
    cout << "Q6: Fixed ptr->data: " << ptr->data << endl; // Fixed . to ->

    // Q7: Traversal Step
    // "Write the single line inside a loop to move a pointer curr to the next node."
    // Setup for demo
    Node* listHead = new Node(1);
    listHead->next = new Node(2);
    Node* curr = listHead;
    cout << "Q7: Traversing... " << curr->data << " -> ";
    curr = curr->next; // Answer
    cout << curr->data << endl;

    // Q8: Structure Initialization
    // "Write the code to create a stack-allocated (not pointer) Node named myNode with value 5."
    Node myNode(5);
    cout << "Q8: Stack node created with data " << myNode.data << endl;

    // Q9: Pointer Arithmetic
    // "Why is head++ invalid for a Linked List Node* head?"
    cout << "Q9: head++ is invalid because Linked List nodes are not stored contiguously in memory, so incrementing the pointer address won't necessarily point to the next logical node." << endl;

    // Q10: Dereference Danger
    // "What specific runtime error occurs if you run cout << head->next->data when head is the only node in the list?"
    cout << "Q10: Null Pointer Dereference (Segmentation Fault). head->next is nullptr, so accessing ->data on it crashes." << endl;

    // Cleanup
    delete b; // a points to b, so don't delete a separate
    delete current->next;
    delete current;
    delete ptr;
    delete listHead->next;
    delete listHead;

    return 0;
}
