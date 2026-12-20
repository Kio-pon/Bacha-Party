#include <iostream>
#include <iomanip>

using namespace std;

int main()
{
    int amount, fiveThousand = 0, oneThousand = 0, fiveHundred = 0, oneHundred = 0, fifty = 0, twenty = 0, ten = 0, five = 0, two = 0, one = 0;

    cout << endl
         << "Enter the amount : ";
    cin >> amount;

    while (amount > 0)
    {
        if (amount >= 5000)
        {
            amount -= 5000;
            fiveThousand++;
        }
        else if (amount >= 1000)
        {
            amount -= 1000;
            oneThousand++;
        }
        else if (amount >= 500)
        {
            amount -= 500;
            fiveHundred++;
        }
        else if (amount >= 100)
        {
            amount -= 100;
            oneHundred++;
        }
        else if (amount >= 50)
        {
            amount -= 50;
            fifty++;
        }
        else if (amount >= 20)
        {
            amount -= 20;
            twenty++;
        }
        else if (amount >= 10)
        {
            amount -= 10;
            ten++;
        }
        else if (amount >= 5)
        {
            amount -= 5;
            five++;
        }
        else if (amount >= 2)
        {
            amount -= 2;
            two++;
        }
        else if (amount >= 1)
        {
            amount -= 1;
            one++;
        }
    }

    cout << endl
         << "Currency Breakdown:" << endl;
    cout << setw(8) << "5000" << setw(8) << fiveThousand << endl;
    cout << setw(8) << "1000" << setw(8) << oneThousand << endl;
    cout << setw(8) << "500" << setw(8) << fiveHundred << endl;
    cout << setw(8) << "100" << setw(8) << oneHundred << endl;
    cout << setw(8) << "50" << setw(8) << fifty << endl;
    cout << setw(8) << "20" << setw(8) << twenty << endl;
    cout << setw(8) << "10" << setw(8) << ten << endl;
    cout << setw(8) << "5" << setw(8) << five << endl;
    cout << setw(8) << "2" << setw(8) << two << endl;
    cout << setw(8) << "1" << setw(8) << one << endl
         << endl;

    return 0;
}
