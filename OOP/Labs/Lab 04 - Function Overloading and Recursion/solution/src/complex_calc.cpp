#include <iostream>
using namespace std;

double *add(double *complex1, double *complex2)
{
    double *ans = new double(2);
    ans[0] = complex1[0] + complex2[0];
    ans[1] = complex1[1] + complex2[1];
    return ans;
}

double *add(double *complex1, double realNum)
{
    double *ans = new double(2);
    ans[0] = realNum;
    ans[1] = 0;
    return add(complex1, ans);
}

double *sub(double *complex1, double *complex2)
{
    double *ans = new double(2);
    ans[0] = -1 * complex2[0];
    ans[1] = -1 * complex2[1];
    return add(complex1, ans);
}

double *sub(double *complex1, double realNum)
{
    return add(complex1, -realNum);
}

double *multiply(double *complex1, double *complex2)
{
    double *ans = new double(2);
    ans[0] = (complex1[0] * complex2[0]) - (complex1[1] * complex2[1]);
    ans[1] = (complex1[0] * complex2[1]) + (complex1[1] * complex2[0]);

    return ans;
}

double *multiply(double *complex1, double realNum)
{
    double *ans = new double(2);
    ans[0] = realNum;
    ans[1] = 0;
    return multiply(complex1, ans);
}

void show(double *complex)
{
    if (*(complex + 1) < 0)
    {
        cout << *(complex) << " - " << -(*(complex + 1)) << "i" << endl;
    }
    else
    {
        cout << *(complex) << " + " << *(complex + 1) << "i" << endl;
    }
    delete[] complex;
}
int main()
{
    double *c1 = new double[2];
    double *c2 = new double[2];
    double realNum = 0;

    cout << "Enter Complex 1: ";
    for (int i = 0; i < 2; ++i)
    {
        cin >> c1[i];
    }
    cout << "Enter Complex 2: ";
    for (int i = 0; i < 2; ++i)
    {
        cin >> c2[i];
    }
    cout << "Enter RealNum: ";
    cin >> realNum;

    cout << "c1+c2 : ";
    show(add(c1, c2));

    cout << "c1-c2 : ";
    show(sub(c1, c2));

    cout << "c1*c2 : ";
    show(multiply(c1, c2));

    cout << "c1+d1 : ";
    show(add(c1, realNum));

    cout << "c1-d1 : ";
    show(sub(c1, realNum));

    cout << "c1*d1 : ";
    show(multiply(c1, realNum));

    delete[] c1;
    delete[] c2;
}
