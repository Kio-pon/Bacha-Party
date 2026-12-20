#include <iostream>
using namespace std;
int main()

{
    int num1, num2;
    cout << endl;
    cout << "########################################" << endl;
    cout << "#           MINI CALCULATOR            #" << endl;
    cout << "########################################" << endl
         << endl;

    cout << "Enter your First number : "; cin >> num1;
    cout << "Enter your Second number : "; cin >> num2;

    cout << endl
         << "=========== RESULTS ===========" << endl;

    cout << "   Sum        :  " << num1 + num2 << endl;
    cout << "   Difference :  " << num1 - num2 << endl;
    cout << "   Product    :  " << num1 * num2 << endl;

    if (num2 != 0)
        cout << "   Quotient   :  " << (float)num1 / num2 << endl;
    else
        cout << "!!! Division by 0 is not possible !!!" << endl;

    cout << "===============================" << endl
         << endl;

    return 0;
}
