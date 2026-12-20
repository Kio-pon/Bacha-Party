#include <iostream>
using namespace std;
int countHoles(int value)
{
    int count = 0;

    if (value % 10 == 0 || value % 10 == 4 || value % 10 == 6 || value % 10 == 9)
    {
        count = 1;
    }
    else if (value % 10 == 8)
    {
        count = 2;
    }

    if (value < 9)
    {
        return count;
    }
    else
    {
        return count + countHoles(value / 10);
    }
}

int countHoles(char *input)
{
    if (input[0] == '\0')
    {
        return 0;
    }
    else if (input[0] == 'A' || input[0] == 'D' || input[0] == 'O' || input[0] == 'P' || input[0] == 'Q' || input[0] == 'R')
    {
        return 1 + countHoles(input + 1);
    }
    else if (input[0] == 'B')
    {
        return 2 + countHoles(input + 1);
    }
    return 0 + countHoles(input + 1);
}

int main()
{
    char choice;
    cout << "Enter (d) if your input is a number and (s) if your input is a string: ";
    cin >> choice;
    if (choice == 'd')
    {
        int input;
        cout << "Enter your input: ";
        cin >> input;
        cout << countHoles(input) << " holes";
    }
    else if (choice == 's')
    {
        char input[100];
        cout << "Enter your input: ";
        cin.ignore();
        cin.getline(input, 100);
        cout << countHoles(input) << " holes";
    }
    else
        cout << "Invalid Input";
}