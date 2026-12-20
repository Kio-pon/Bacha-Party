#include <iostream>
using namespace std;

int main()
{
    int choice;
    double inputTemp, outputTemp;
    
    cout << "----------------------------------------" << endl;
    cout << "        Temperature Converter           " << endl;
    cout << "----------------------------------------" << endl;

    cout << "Choose conversion:" << endl;
    cout << "  1. Celsius to Fahrenheit" << endl;
    cout << "  2. Fahrenheit to Celsius" << endl;
    cout << "Enter your choice (1 or 2): "; cin >> choice;


    if (choice == 1)
    {

        cout << "Enter temperature in Celsius: ";
        cin >> inputTemp;
        outputTemp = (inputTemp * 9.0 / 5.0) + 32.0;

        cout << "----------------------------------------" << endl;
        cout << " The converted temperature in Fahrenheit is:" << endl;
        cout << "   " << outputTemp << " degrees." << endl;
        cout << "----------------------------------------" << endl;
    }
    else if (choice == 2)
    {

        cout << "Enter temperature in Fahrenheit: ";
        cin >> inputTemp;
        outputTemp = (inputTemp - 32.0) * 5.0 / 9.0;

        cout << "----------------------------------------" << endl;
        cout << " The converted temperature in Celsius is:" << endl;
        cout << "   " << outputTemp << " degrees." << endl;
        cout << "----------------------------------------" << endl;
    }
    else
    {
        cout << "Invalid choice. Please enter 1 or 2." << endl;
        return 1;
    }
    return 0;
}