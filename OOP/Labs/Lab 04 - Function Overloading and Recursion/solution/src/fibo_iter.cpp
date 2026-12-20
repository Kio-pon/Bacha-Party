#include <iostream>
using namespace std;
int main()
{
    long long n;
    long long a = 1, b = 1, sum;
    cout << "Enter the number of term you want to find: ";
    cin >> n;

    if (n == 1 || n == 0)
    {
        cout << "Fib of " << n << "  is : " << n;
        return 0;
    }
    for (int i = 0; i < n - 1; i++)
    {

        sum = a + b;
        a = b;
        b = sum;
    }
    cout << "Fib of " << n << "is : " << a;
    return 0;
}