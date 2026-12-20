#include <iostream>
#include <cmath>
using namespace std;

void sorting(int *arr, int n)
{
    for (int i = 0; i < n - 1; ++i)
    {
        for (int j = 0; j < n - i - 1; ++j)
        {
            // Compare adjacent elements
            if (arr[j] > arr[j + 1])
            {
                // Swap if they are in the wrong order
                int temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
}

void ComputeStatistics(int *arr, int n, double *mean, double *mode, double *median, bool *mode_cheak)
{

    sorting(arr, n);
    double sum = 0;

    for (int i = 0; i < n; ++i)
    {
        sum += *(arr + i);
    }

    *mean = (sum) / n;

    if (n % 2 == 0)
    {
        *median = ((*(arr + ((n / 2) - 1))) + (*(arr + ((n / 2))))) / 2.0;
    }
    else
    {
        *median = (*(arr + (n / 2)));
    }

    *mode = *arr;
    int mode_count = 0;
    for (int i = 0; i < n; ++i)
    {
        int count = 0;
        for (int j = 0; j < n; ++j)
        {
            if (*(arr + i) == *(arr + j))
                count++;
        }

        if (count > mode_count)
        {
            mode_count = count;
            *mode = *(arr + i);
        }
    }
    if (mode_count == 1)
        *mode_cheak = false;
}

int main()
{
    int n;
    cout << "Enter number of values: ";
    cin >> n;
    int *arr = new int[n];
    double mean, mode, median;
    bool mode_check = true;
    for (int i = 0; i < n; i++)
    {
        cout << "Enter value " << i + 1 << ":";
        cin >> *(arr + i);
    }

    ComputeStatistics(arr, n, &mean, &mode, &median, &mode_check);
    bool modec = false, meanc = false, medianc = false;
    for (int i = 0; i < n; i++)
    {

        if (mode == arr[i])
            modec = true;
        if (mean == arr[i])
            meanc = true;
        if (median == arr[i])
            medianc = true;
    }
    cout << endl
         << "Mean: " << mean << (meanc ? " (Present)" : " (Not Present)");
    cout << endl
         << "Median: " << median << (medianc ? " (Present)" : " (Not Present)");

    if (mode_check)
        cout << endl
             << "Mode: " << mode << (modec ? " (Present)" : " (Not Present)");
    else
        cout << endl
             << "Mode: " << " None  (Not Present)";
    delete[] arr;
    return 0;
}