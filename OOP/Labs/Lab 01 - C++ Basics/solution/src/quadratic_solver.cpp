#include <iostream>
#include <cmath>
using namespace std;
int main()
{
    double a = 0, b = 0, c = 0;
    double x1 = 0, x2 = 0;
    int discriminant = 0;

    cout << endl
         << "Enter coefficient a: ";
    cin >> a;
    cout << "Enter coefficient b: ";
    cin >> b;
    cout << "Enter coefficient c: ";
    cin >> c;

    discriminant = b * b - 4 * a * c;

    cout << endl
         << "----------------------------------------" << endl;
    cout << "Quadratic Equation: " << a << "x^2 + " << b << "x + " << c << " = 0" << endl;
    cout << "Discriminant: " << discriminant << endl;

    if (discriminant >= 0)
    {
        x1 = (-b + sqrt(discriminant)) / (2 * a);
        x2 = (-b - sqrt(discriminant)) / (2 * a);
        cout << endl
             << "Solutions:" << endl;
        cout << "  x1 = " << x1 << endl;
        cout << "  x2 = " << x2 << endl;
    }
    else
    {
        cout << endl
             << "The equation has complex roots." << endl;
        double realPart = -b / (2 * a);
        double imagPart = sqrt(-discriminant) / (2 * a);
        cout << "  x1 = " << realPart << " + " << imagPart << "i" << endl;
        cout << "  x2 = " << realPart << " - " << imagPart << "i" << endl;
    }
    cout << "----------------------------------------" << endl;

    return 0;
}
