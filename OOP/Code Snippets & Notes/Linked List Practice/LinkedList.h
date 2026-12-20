#ifndef LINKEDLIST_H
#define LINKEDLIST_H

#include <iostream>
using namespace std;

struct Node {
    int data;
    Node* next;

    Node(int val) : data(val), next(nullptr) {}
};

class LinkedList {
private:
    Node* head;

public:
    LinkedList();
    
    // Phase 2: Implementation Questions
    void push_front(int val);
    void push_back(int val);
    void pop_front();
    int size();
    Node* find(int key);
    void insert_after(Node* prev, int val);
    void remove(int val);
    void reverse();
    int get_nth(int n);
    bool has_cycle();

    // Phase 3: Integration Questions
    ~LinkedList();
    LinkedList(const LinkedList& other); // Deep copy
    LinkedList& operator=(const LinkedList& other);
    
    void append(LinkedList& other);
    bool isEqual(const LinkedList& other);
    void merge(LinkedList& other); // Merge sorted
    LinkedList(int arr[], int size); // Array Constructor
    int* toArray();
    void split(LinkedList& secondHalf);
    
    Node* getHead() const { return head; } // Helper for testing/bonus

    friend ostream& operator<<(ostream& os, const LinkedList& list);
};

#endif
