#include <iostream>
#include <string>
#include <iomanip>

using namespace std;

void convert24(int seconds)
{
    int mint = seconds / 60;
    int sec = seconds % 60;

    int hour = mint / 60;
    mint = mint % 60;

    int days = hour / 24;
    hour = hour % 24;

    if (days > 0)
    {
        cout << "+" << days << ", " << setfill('0') << setw(2) << hour << ":" 
             << setw(2) << mint << ":" << setw(2) << sec << endl;
    }
    else
    {
        cout << setfill('0') << setw(2) << hour << ":" 
             << setw(2) << mint << ":" << setw(2) << sec << endl;
    }
}

void convert24(int minutes, int seconds)
{
    int totalSeconds = minutes * 60 + seconds;
    convert24(totalSeconds);
}

void convert24(int hours, int minutes, int seconds)
{
    int totalSeconds = hours * 3600 + minutes * 60 + seconds;
    convert24(totalSeconds);
}

int main()
{
    int hours, minutes, seconds;

    cout << "Enter hours: ";
    cin >> hours;
    cout << "Enter minutes: ";
    cin >> minutes;
    cout << "Enter seconds: ";
    cin >> seconds;

    if (hours == 0 && minutes == 0)
    {
        convert24(seconds);
    }
    else if (hours == 0)
    {
        convert24(minutes, seconds);
    }
    else
    {
        convert24(hours, minutes, seconds);
    }

    return 0;
}
