#include <iostream>
using namespace std;
int main()

{
    char ch;

    cout << endl
         << " Enter a lower case character : ";
    cin >> ch;

    if (ch >= 'a' && ch <= 'z')
        cout << " Upper case                   : " << char(int(ch) - 32) << endl
             << endl;
    else
        cout << "!!! The entered character is not a lower case letter !!!" << endl
             << endl;

    return 0;
}