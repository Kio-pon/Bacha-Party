#include <iostream>
using namespace std;

void print_vector(int vector[], int size)
{
    for (int i = 0; i < size; i++)
    {
        cout << vector[i];
        if (i < size - 1)
        {
            cout << " ";
        }
    }
    cout << endl;
}

void input_vector(int vector[], int size)
{
    for (int i = 0; i < size; i++)
    {
        cin >> vector[i];
    }
}

void add_vectors(int vector1[], int vector2[], int result[], int size)
{
    for (int i = 0; i < size; i++)
    {
        result[i] = vector1[i] + vector2[i];
    }
}

void subtract_vectors(int vector1[], int vector2[], int result[], int size)
{
    for (int i = 0; i < size; i++)
    {
        result[i] = vector1[i] - vector2[i];
    }
}

// Function to compare two vectors and return true if they are equal
bool compare_vectors(int vector1[], int vector2[], int size)
{
    for (int i = 0; i < size; i++)
    {
        if (vector1[i] != vector2[i])
        {
            return false;
        }
    }
    return true;
}

int main()
{
    int n;
    char operation;

    cin >> n;

    int vector1[n];
    int vector2[n];
    int result[n];

    input_vector(vector1, n);

    input_vector(vector2, n);

    cin >> operation;

    switch (operation)
    {
    case '+':
        add_vectors(vector1, vector2, result, n);
        print_vector(result, n);
        break;
    case '-':
        subtract_vectors(vector1, vector2, result, n);
        print_vector(result, n);
        break;
    case '=':
        if (compare_vectors(vector1, vector2, n))
        {
            cout << "true" << endl;
        }
        else
        {
            cout << "false" << endl;
        }
        break;
    default:
        cout << "Invalid operation" << endl;
        break;
    }

    return 0;
}