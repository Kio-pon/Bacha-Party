#include <iostream>
#include <iomanip>
using namespace std;

int main()
{

    int northHeights[9] = {500, 900, 1600, 300, 600, 1100, 200, 450, 800};

    int centralPlains[9] = {
        550, 950, 1700, 320, 620, 1150, 220, 470, 850};

    int southernCoastal[9] = {600, 1000, 1800, 350, 650, 1200, 250, 500, 900};

    char service;
    int cargo;

    cout << "Service: ";
    cin >> service;
    cout << "Cargo: ";
    cin >> cargo;

    int serviceRow;
    switch (service)
    {
    case 'U':
        serviceRow = 0;
        break;
    case 'N':
        serviceRow = 1;
        break;
    case 'E':
        serviceRow = 2;
        break;
    default:
        cout << "Invalid service type!" << endl;
        return 1;
    }

    int cargoCol = cargo - 1;
    if (cargo < 1 || cargo > 3)
    {
        cout << "Invalid cargo category!" << endl;
        return 1;
    }

    int index = serviceRow * 3 + cargoCol;

    int price1 = northHeights[index];
    int price2 = centralPlains[index];
    int price3 = southernCoastal[index];

    double average = (price1 + price2 + price3) / 3.0;
    int maximum = price1;
    int minimum = price1;

    if (price2 > maximum)
        maximum = price2;
    if (price3 > maximum)
        maximum = price3;

    if (price2 < minimum)
        minimum = price2;
    if (price3 < minimum)
        minimum = price3;

    cout << "Category: ";
    switch (service)
    {
    case 'U':
        cout << "Urgent Service";
        break;
    case 'N':
        cout << "Normal Service";
        break;
    case 'E':
        cout << "Economy Service";
        break;
    }
    cout << " , ";
    switch (cargo)
    {
    case 1:
        cout << "Documents";
        break;
    case 2:
        cout << "Parcel < 5kg";
        break;
    case 3:
        cout << "Parcel >= 5kg";
        break;
    }
    cout << endl;
    cout << "Prices: " << price1 << ", " << price2 << ", " << price3 << endl;
    cout << "Average Price: " << average << " PKR" << endl;
    cout << "Maximum Price: " << maximum << " PKR" << endl;
    cout << "Minimum Price: " << minimum << " PKR" << endl;

    return 0;
}