#include <iostream>
#include <cmath>

using namespace std;
int main()
{
    int floor;
    cout << endl
         << "----------------------------------------" << endl
         << "         Free Fall Time Calculator      " << endl
         << "----------------------------------------" << endl
         << endl
         << "Enter the floor number: ";
    cin >> floor;

    float gravity = 9.81;
    int height_ft = floor * 18;
    float height_m = height_ft / 3.28084;

    float time = sqrt((2 * height_m) / gravity);
    cout << endl
         << "----------------------------------------" << endl
         << " Floor: " << floor << endl
         << " Height: " << height_m << " meters" << endl
         << "----------------------------------------" << endl
         << " The time taken to reach the ground is:" << endl
         << "   " << time << " seconds." << endl
         << "----------------------------------------" << endl
         << endl;
    return 0;
}
