#include "LinkedList.h"
#include <vector> // For mergeKLists logic potentially, but just in case
#include <iostream>

LinkedList::LinkedList() : head(nullptr) {}

// --- Phase 2: Implementation ---

// 1. Push Front
void LinkedList::push_front(int val) {
    Node* newNode = new Node(val);
    newNode->next = head;
    head = newNode;
}

// 2. Push Back
void LinkedList::push_back(int val) {
    if (!head) {
        head = new Node(val);
        return;
    }
    Node* curr = head;
    while (curr->next) {
        curr = curr->next;
    }
    curr->next = new Node(val);
}

// 3. Pop Front
void LinkedList::pop_front() {
    if (!head) return;
    Node* temp = head;
    head = head->next;
    delete temp;
}

// 4. Count Iteratively
int LinkedList::size() {
    int count = 0;
    Node* curr = head;
    while (curr) {
        count++;
        curr = curr->next;
    }
    return count;
}

// 5. Find Logic
Node* LinkedList::find(int key) {
    Node* curr = head;
    while (curr) {
        if (curr->data == key) return curr;
        curr = curr->next;
    }
    return nullptr;
}

// 6. Insert After
void LinkedList::insert_after(Node* prev, int val) {
    if (!prev) return;
    Node* newNode = new Node(val);
    newNode->next = prev->next;
    prev->next = newNode;
}

// 7. Delete Value
void LinkedList::remove(int val) {
    if (!head) return;
    
    // Handle head removal
    if (head->data == val) {
        Node* temp = head;
        head = head->next;
        delete temp;
        return;
    }

    Node* curr = head;
    while (curr->next && curr->next->data != val) {
        curr = curr->next;
    }

    // If found
    if (curr->next) {
        Node* temp = curr->next;
        curr->next = curr->next->next;
        delete temp;
    }
}

// 8. Reverse List
void LinkedList::reverse() {
    Node *prev = nullptr, *curr = head, *next = nullptr;
    while (curr) {
        next = curr->next; // Save next
        curr->next = prev; // Reverse link
        prev = curr;       // Move prev
        curr = next;       // Move curr
    }
    head = prev;
}

// 9. N-th Node
int LinkedList::get_nth(int n) {
    Node* curr = head;
    int count = 0;
    while (curr) {
        if (count == n) return curr->data;
        count++;
        curr = curr->next;
    }
    return -1; // Out of bounds
}

// 10. Detect Loop
bool LinkedList::has_cycle() {
    if (!head) return false;
    Node *slow = head, *fast = head;
    while (fast && fast->next) {
        slow = slow->next;
        fast = fast->next->next;
        if (slow == fast) return true;
    }
    return false;
}

// --- Phase 3: Integration ---

// 1. Destructor
LinkedList::~LinkedList() {
    Node* curr = head;
    while (curr) {
        Node* temp = curr;
        curr = curr->next;
        delete temp;
    }
    head = nullptr;
}

// 2. Deep Copy Constructor
LinkedList::LinkedList(const LinkedList& other) : head(nullptr) {
    if (!other.head) return;
    
    head = new Node(other.head->data);
    Node* curr = head;
    Node* otherCurr = other.head->next;
    
    while (otherCurr) {
        curr->next = new Node(otherCurr->data);
        curr = curr->next;
        otherCurr = otherCurr->next;
    }
}

// 3. Assignment Operator
LinkedList& LinkedList::operator=(const LinkedList& other) {
    if (this == &other) return *this; // Self-assignment check
    
    // Clean up existing
    this->~LinkedList(); // Or manual loop
    
    // Copy logic (same as copy ctor)
    if (other.head) {
        head = new Node(other.head->data);
        Node* curr = head;
        Node* otherCurr = other.head->next;
        while (otherCurr) {
            curr->next = new Node(otherCurr->data);
            curr = curr->next;
            otherCurr = otherCurr->next;
        }
    }
    return *this;
}

// 4. Append List
void LinkedList::append(LinkedList& other) {
    if (!other.head) return;
    
    if (!head) {
        head = other.head;
    } else {
        Node* curr = head;
        while (curr->next) curr = curr->next;
        curr->next = other.head;
    }
    other.head = nullptr; // Take ownership (Bonus)
}

// 5. Compare Lists
bool LinkedList::isEqual(const LinkedList& other) {
    Node* a = head;
    Node* b = other.head;
    while (a && b) {
        if (a->data != b->data) return false;
        a = a->next;
        b = b->next;
    }
    return (a == nullptr && b == nullptr);
}

// 6. Merge Sorted
void LinkedList::merge(LinkedList& other) {
    if (!other.head) return;
    if (!head) {
        head = other.head;
        other.head = nullptr;
        return;
    }

    Node dummy(0);
    Node* tail = &dummy;
    Node* a = head;
    Node* b = other.head;

    while (a && b) {
        if (a->data <= b->data) {
            tail->next = a;
            a = a->next;
        } else {
            tail->next = b;
            b = b->next;
        }
        tail = tail->next;
    }

    if (a) tail->next = a;
    if (b) tail->next = b;

    head = dummy.next;
    other.head = nullptr; // Consumed
}

// 7. Array Constructor
LinkedList::LinkedList(int arr[], int size) : head(nullptr) {
    for (int i = 0; i < size; ++i) {
        push_back(arr[i]);
    }
}

// 8. To Array
int* LinkedList::toArray() {
    int s = size();
    if (s == 0) return nullptr;
    int* arr = new int[s];
    Node* curr = head;
    for (int i = 0; i < s; ++i) {
        arr[i] = curr->data;
        curr = curr->next;
    }
    return arr;
}

// 9. Split List
void LinkedList::split(LinkedList& secondHalf) {
    if (!head || !head->next) return;
    
    Node *slow = head, *fast = head->next;
    while (fast && fast->next) {
        slow = slow->next;
        fast = fast->next->next;
    }
    
    secondHalf.head = slow->next;
    slow->next = nullptr;
}

// 10. Friend ostream
ostream& operator<<(ostream& os, const LinkedList& list) {
    Node* curr = list.head;
    while (curr) {
        os << curr->data << " -> ";
        curr = curr->next;
    }
    os << "NULL";
    return os;
}
