#include <iostream>
using namespace std;
int find_freq(char *str, char ch)
{
    int count = 0;
    for (char *ptr = &str[0]; *ptr != '\0'; ptr++)
    {
        if (*ptr == ch)
            count++;
    }
    return count;
}

int main()
{
    char input[100], ch;
    cout << "Enter a string: ";
    cin.getline(input, 100);
    cout << "Enter a character to search: ";
    cin >> ch;
    cout << "There are " << find_freq(input, ch) << " (" << ch << ")s in your string.";

    return 0;
}