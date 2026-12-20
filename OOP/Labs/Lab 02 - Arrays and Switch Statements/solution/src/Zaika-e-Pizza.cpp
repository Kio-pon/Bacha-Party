#include <iostream>
using namespace std;

int sizee(char size)
{
    int base = -1;
    switch (size)
    {
    case 's':
        cout << "- Small ";
        base = 600;
        break;
    case 'm':
        cout << "- Medium ";
        base = 800;
        break;
    case 'l':
        cout << "- Large ";
        base = 1000;
        break;
    }
    return base;
}

int flavour(char fav)
{
    int extra = -1;
    switch (fav)
    {
    case 'p':
        cout << "Plain Pizza: ";
        extra = 0;
        break;
    case 'v':
        cout << "Vegetarian Pizza: ";
        extra = 100;
        break;
    case 'c':
        cout << "Chicken Pizza: ";
        extra = 200;
        break;
    case 'b':
        cout << "Beef Pizza: ";
        extra = 300;
        break;
    case 'a':
        cout << "Assorted Pizza: ";
        extra = 400;
        break;
    }
    return extra;
}

int inputchecker(char type, char val)
{
    if (type == 'f' || type == 'F')
        return (val == 'c' || val == 'b' || val == 'v' || val == 'p' || val == 'a' || val == 'C' || val == 'B' || val == 'V' || val == 'P' || val == 'A');
    if (type == 's' || type == 'S')
        return (val == 's' || val == 'm' || val == 'l' || val == 'S' || val == 'M' || val == 'L');
    return 0;
}

int main()
{
    char size1, fav1, size2, fav2;
    int prize1, prize2, day;
    float total;

    cout << "- Welcome to Zaika-e-Pizza - " << endl;

    do
    {
        cout << "Enter day of the Week (1/2/3/4/5/6/7) : ";
        cin >> day;
    } while (!(day >= 1 && day <= 7));

    do
    {
        cout << "Enter first pizza flavor (c/b/v/p/a) : ";
        cin >> fav1;
    } while (!inputchecker('f', fav1));

    do
    {
        cout << "Enter first pizza size (s/m/l) : ";
        cin >> size1;
    } while (!inputchecker('s', size1));

    do
    {
        cout << "Enter second pizza flavor (c/b/v/p/a) : ";
        cin >> fav2;
    } while (!inputchecker('f', fav2));

    do
    {
        cout << "Enter second pizza size (s/m/l) : ";
        cin >> size2;
    } while (!inputchecker('s', size2));

    cout << "You ordered:" << endl;
    prize1 = sizee(size1);
    prize1 += flavour(fav1);
    cout << prize1 << " PKR" << endl;

    prize2 = sizee(size2);
    prize2 += flavour(fav2);
    cout << prize2 << " PKR" << endl;
    total = prize1 + prize2;
    switch (day)
    {
    case 1:
        if (size1 == 'm' && fav1 == 'c' && size2 == 's' && fav2 == 'c')
            total -= prize2;
        if (size2 == 'm' && fav2 == 'c' && size1 == 's' && fav1 == 'c')
            total -= prize1;
        if ((size1 == 'm' && fav1 == 'c') || (size2 == 'm' && fav2 == 'c'))
            cout << "Monday Deal Applied: Buy 1 Medium Chicken Pizza, Get 1 Small Chicken Pizza Free" << endl;
        break;
    case 2:
        if (size1 == 'l' || size2 == 'l')
        {
            if (size1 == size2 && fav1 == fav2)
                total -= prize1;
            cout << "Tuesday Deal Applied: Buy 1 Large Pizza (any flavor), get 1 free (same flavor and size)" << endl;
        }
        break;
    case 3:
        if (size1 == 's' && size2 == 's')
        {
            total -= total * 20 / 100;
            cout << "Wednesday Deal Applied: Buy 2 Small Pizzas(any flavors), Get 20% Off" << endl;
        }
        break;
    case 4:
        if (fav1 == 'b' || fav2 == 'b')
        {
            if ((fav1 == 'p' && size1 == 's') || (fav2 == 'p' && size2 == 's'))
                total -= 600;
            cout << "Thursday Deal Applied: Buy 1 Beef Pizza of any size, Get 1 small Plain Pizza Free" << endl;
        }
        break;
    case 5:
        if ((fav1 == 'a' && size1 == 'l') || (fav2 == 'a' && size2 == 'l'))
        {
            if ((fav1 == 'v' && size1 == 'm') && (fav2 == 'v' && size2 == 'm'))
                total -= 900;
            cout << "Friday Deal Applied: Buy 1 Large Assorted Pizza, get 1 Medium Vegetarian Pizza free" << endl;
        }
        break;
    case 6:
        cout << "No Deal Available" << endl;
        break;
    case 7:
        if ((size1 == 'm') || (size2 == 'm'))
        {
            if ((fav1 == 'v' && size1 == 's') || (fav2 == 'v' && size2 == 's'))
                total -= 700;
            cout << "Sunday Deal Applied: Buy 1 Medium Pizza (any flavor), get 1 Small Vegetarian Pizza free" << endl;
        }
        break;
        cout << "Final Bill: " << total << " PKR" << endl;
    }

    return 0;
}