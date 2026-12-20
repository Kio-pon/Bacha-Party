#include <iostream>
using namespace std;
class TollBooth {
private:

    unsigned int car, amount;

public:

    TollBooth() {
        car    = 0;
        amount = 0;
    }

    void payingCar() {
        car++;
        amount += 50;
    }
    void nopayCar() { car++; }
    void display() {
        cout << "Total Cars Passed : " << car << endl;
        cout << "Total Toll collected : " << amount << endl;
    }
};

int main() {
    TollBooth gang;
    char      check = 't';
    while (check != 'q') {
        cin >> check;
        if (check == 'p')
            gang.payingCar();
        else if (check == 'n')
            gang.nopayCar();
    }
    gang.display();
    return 0;
}
