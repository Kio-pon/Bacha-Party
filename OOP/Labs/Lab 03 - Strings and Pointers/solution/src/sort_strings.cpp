#include <iostream>
#include <cstring>

using namespace std;
void sorting(char **arr, int n)
{
    for (int i = 0; i < n - 1; ++i)
    {
        for (int j = 0; j < n - i - 1; ++j)
        {
            // Compare adjacent elements
            if (strcmp(arr[j], arr[j + 1]) > 0)
            {
                // Swap if they are in the wrong order
                char *temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
}

int main()
{
    int n;
    cout << "Enter size of the array: ";
    cin >> n;
    cin.ignore();
    char **arr = new char *[n];
    for (int i = 0; i < n; i++)
    {
        arr[i] = new char[100];
        cin.getline(arr[i], 100);
    }
    sorting(arr, n);
    cout << endl
         << "Sorted array: " << endl;

    for (int i = 0; i < n; i++)
    {
        cout << arr[i] << endl;
        delete[] arr[i];
    }
    delete[] arr;

    return 0;
}