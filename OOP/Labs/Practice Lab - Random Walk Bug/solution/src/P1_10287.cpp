#include <iostream>
using namespace std;
class Bug {
private:

    int position, dir;

public:

    Bug(int initial_position = 0) : dir(1), position(initial_position) {}
    void turn() { dir *= -1; }
    void move() { position += dir; }
    int  get_postiion() { return position; }
};

// Main function to test the template
int main() {
    srand(time(0));
    Bug bug(100);
    int count = 0;
    while (count <= 100) {
        if (count % 25 == 0) cout << bug.get_postiion() << endl;
        if (rand() % 2 == 0) bug.turn();
        bug.move();
        count++;
    }

    return 0;
}