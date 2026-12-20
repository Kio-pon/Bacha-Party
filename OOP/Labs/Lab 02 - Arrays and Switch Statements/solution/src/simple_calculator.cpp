#include <iostream>
#include <cmath>
using namespace std;

int main()
{
    int num1, num2;
    char op;
    cout << "Welcome to my calculator" << endl;
    do
    {
        cout << "Enter first number: ";
        cin >> num1;
    } while (num1 < 0);

    do
    {
        cout << "Enter second number: ";
        cin >> num2;
    } while (num2 < 0);
    cout << "Enter operator (+, -, *, /, ^): ";
    cin >> op;

    switch (op)
    {
    case '+':
        cout << num1 << "+" << num2 << "=" << num1 + num2 << endl;
        break;
    case '-':
        cout << num1 << "-" << num2 << "=" << num1 - num2 << endl;
        break;
    case '*':
        cout << num1 << "*" << num2 << "=" << num1 * num2 << endl;
        break;
    case '/':
        if (num2 != 0)
            cout << num1 << " / " << num2 << " = " << num1 / num2 << endl;
        else
            cout << "Error: Division by zero is not allowed." << endl;
        break;
    case '^':
        cout << num1 << "^" << num2 << " = " << pow(num1, num2);
        break;
    default:
        cout << "Error: Invalid operator." << endl;
        break;
    }

    return 0;
}