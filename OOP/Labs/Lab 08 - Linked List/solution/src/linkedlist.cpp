#include <iostream>
using namespace std;

// Node class representing each element in the linked list
class Node
{
public:
    int data;
    Node *next;

    Node(int value) : data(value), next(nullptr) {}
};

// LinkedList class managing the linked list operations
class LinkedList
{
private:
    Node *head;

public:
    LinkedList() : head(nullptr) {}

    // Function to insert a node at the end
    void insertAtEnd(int value)
    {
        Node *newNode = new Node(value);
        if (!head)
            head = newNode;
        else
        {
            Node *temp = head;
            while (temp->next != nullptr)
                temp = temp->next;
            temp->next = newNode;
        }
    }

    // Function to print all elements in the linked list
    void print()
    {
        if (!head)
        {
            cout << "null\n";
            return;
        }
        Node *temp = head;
        while (temp != nullptr)
        {
            cout << temp->data;
            if (temp->next)
                cout << " -> ";
            else
                cout << " -> null";
            temp = temp->next;
        }
        cout << endl;
    }

    // Function to calculate the length of the linked list
    int length()
    {

        int count = 0;
        Node *temp = head;
        while (temp != nullptr)
        {
            count++;
            temp = temp->next;
        }
        return count;
    }

    // Function to insert before a specific value
    void insertBefore(int target, int newValue)
    {
        if (length() == 0)
            return;

        if (head->data == target)
        {
            Node *newNode = new Node(newValue);
            newNode->next = head;
            head = newNode;
            return;
        }

        Node *temp = head;
        while (temp->next && temp->next->data != target)
            temp = temp->next;

        if (temp->next && temp->next->data == target)
        {
            Node *newNode = new Node(newValue);
            newNode->next = temp->next;
            temp->next = newNode;
        }
    }

    // Function to insert after a specific value
    void insertAfter(int target, int newValue)
    {
        if (length() == 0)
            return;

        Node *temp = head;
        while (temp && temp->data != target)
            temp = temp->next;

        if (temp && temp->data == target)
        {
            Node *newNode = new Node(newValue);
            newNode->next = temp->next;
            temp->next = newNode;
        }
    }

    // Function to delete node before a specific value
    void deleteBefore(int target)
    {

        if (length() <= 1 || head->data == target)
        {
            return;
        }

        Node *temp = head;
        Node *prev = nullptr;

        while (temp->next && temp->next->data != target)
        {
            prev = temp;
            temp = temp->next;
        }

        if (temp->next && temp->next->data == target)
        {
            prev->next = temp->next;
            delete temp;
        }
    }

    // Function to delete node after a specific value
    void deleteAfter(int target)
    {
        if (length() <= 1)
        {
            return;
        }

        Node *temp = head;

        while (temp && temp->data != target)
        {
            temp = temp->next;
        }

        if (temp && temp->next)
        {
            Node *after = temp->next;
            temp->next = after->next;
            delete after;
        }
    }
};

// Main function for testing
int main()
{
    LinkedList list;
    int n, value;

    cout << "Enter number of elements to insert: ";
    cin >> n;

    cout << "Enter elements: ";
    for (int i = 0; i < n; i++)
    {
        cin >> value;
        list.insertAtEnd(value);
    }

    cout << "Initial List: ";
    list.print();

    cout << "Length of list: " << list.length() << endl;

    // Demonstration of insertBefore, insertAfter, deleteBefore, deleteAfter
    cout << "\nInsert a value before a given element:\n";
    list.insertBefore(20, 15); // Example
    list.print();

    cout << "\nInsert a value after a given element:\n";
    list.insertAfter(30, 35); // Example
    list.print();

    cout << "\nDelete node before a given element:\n";
    list.deleteBefore(20);
    list.print();

    cout << "\nDelete node after a given element:\n";
    list.deleteAfter(30);
    list.print();

    return 0;
}