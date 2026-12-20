#include <iostream>
using namespace std;
class MyStack {
private:

    int size, *ptr = nullptr, last_index = -1;

public:

    MyStack(int num) {
        size = num;
        ptr  = new int[size];
    }
    bool isempty() {
        if (last_index == -1) return 1;
        return 0;
    }
    bool isfull() {
        if (last_index == size) return 1;
        return 0;
    }
    void push(int num1) {
        if (isfull())
            cout << "Stack is full." << endl;
        else
            ptr[++last_index] = num1;
    }
    int top() { return ptr[last_index]; }

    int pop() {
        if (isempty() == true) {
            cout << "The stack is empty" << endl;
            return -1;
        }
        last_index--;
        return ptr[last_index + 1];
    }

    void display() {
        for (int i = 0; i < last_index; i++) {
            cout << ptr[i] << " , ";
        }
        cout << ptr[last_index] << endl;
    }
    ~MyStack() { delete[] ptr; }
};

int main() {
    MyStack S1(4);

    S1.pop();

    S1.push(1);
    S1.push(5);
    S1.push(3);
    S1.push(4);
    S1.display();
    S1.push(10);
    S1.display();
    cout << S1.pop() << endl;
    cout << S1.top() << endl;
    cout << (S1.isempty() ? "true" : "false") << endl;
    S1.display();
    return 0;
}
