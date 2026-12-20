#include <iostream>
#include <vector>
#include <queue> // For priority_queue
using namespace std;

struct Node {
    int data;
    Node* next;
    Node(int val) : data(val), next(nullptr) {}
};

// Compare struct for priority queue
struct CompareNode {
    bool operator()(Node* const& p1, Node* const& p2) {
        return p1->data > p2->data; // Min-heap
    }
};

Node* mergeKLists(vector<Node*>& lists) {
    priority_queue<Node*, vector<Node*>, CompareNode> pq;
    
    // 1. Push head of each list into heap
    for (Node* list : lists) {
        if (list) pq.push(list);
    }
    
    Node dummy(0);
    Node* tail = &dummy;
    
    // 2. Extract min and push next
    while (!pq.empty()) {
        Node* minNode = pq.top();
        pq.pop();
        
        tail->next = minNode;
        tail = tail->next;
        
        if (minNode->next) {
            pq.push(minNode->next);
        }
    }
    
    return dummy.next;
}

// Helper to print
void printList(Node* head) {
    while (head) {
        cout << head->data << " -> ";
        head = head->next;
    }
    cout << "NULL" << endl;
}

int main() {
    cout << "--- Phase 4: Merge K Sorted Lists ---" << endl;
    
    // Create 3 sorted lists
    Node* l1 = new Node(1); l1->next = new Node(4); l1->next->next = new Node(5);
    Node* l2 = new Node(1); l2->next = new Node(3); l2->next->next = new Node(4);
    Node* l3 = new Node(2); l3->next = new Node(6);
    
    vector<Node*> lists = {l1, l2, l3};
    
    Node* merged = mergeKLists(lists);
    cout << "Merged List: ";
    printList(merged);
    
    return 0;
}
