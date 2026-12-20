#include <iostream>
using namespace std;
long long fib(long long n)
{
    int static count = 0;
    if (n < 0)
    {
        return count;
    }
    count++;
    if (n == 0)
    {
        return 0;
    }
    else if (n == 1)
    {
        return 1;
    }
    else
        return fib(n - 1) + fib(n - 2);
}
int main()
{
    long long n;
    cout << "Enter the number of term you want to find: ";
    cin >> n;
    cout << "Fibonacci is : " << fib(n) << endl;
    cout << "The function was called " << fib(-1) << " times";
}