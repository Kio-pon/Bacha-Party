#include <iostream>
#include <cmath>
using namespace std;

int main()
{
    int n;
    cout << "Enter number of values: ";
    cin >> n;
    int *arr = new int[n];
    for (int i = 0; i < n; i++)
    {
        cout << "Enter value " << i + 1 << ":";
        cin >> *(arr + i);
    }

    int maxi = *arr, mini = *arr;
    double sum = 0;
    for (int i = 0; i < n; ++i)
    {
        sum += *(arr + i);
        if (maxi < *(arr + i))
            maxi = *(arr + i);
        if (mini > *(arr + i))
            mini = *(arr + i);
    }

    double mean = sum / static_cast<double>(n);

    double sum_squared_diff = 0.0;
    for (int i = 0; i < n; ++i)
    {
        sum_squared_diff += pow(*(arr + i) - mean, 2);
    }
    double SD = sqrt(sum_squared_diff / n);

    cout << "Minimum: " << mini << endl;
    cout << "Maximum: " << maxi << endl;
    cout << "Average: " << mean << endl;
    cout << "Standard Deviation: " << SD << endl;
    
    delete[] arr;
    return 0;
}