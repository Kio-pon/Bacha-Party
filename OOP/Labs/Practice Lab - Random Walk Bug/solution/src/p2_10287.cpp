// Name your program as p2 <last-5-digits-of-your-id>.cpp

#include <iostream>
using namespace std;

class ComboLock
{
private:
    int secret1, secret2, secret3;
    int currentPosition;
    int step;

public:
    ComboLock(int s1, int s2, int s3)
    {
        secret1 = s1;
        secret2 = s2;
        secret3 = s3;
        currentPosition = 0;
        step = 0;
    }

    void reset()
    {
        currentPosition = 0;
        step = 0;
    }

    void turn_left(int ticks)
    {
        currentPosition = (currentPosition + ticks) % 40;

        if (step == 0 && currentPosition == secret1)
            step = 1;

        else if (step == 2 && currentPosition == secret3)
            step = 3;

        else
            step = -1;
    }

    void turn_right(int ticks)
    {
        currentPosition = (currentPosition - ticks) % 40;
        if (currentPosition < 0)
            currentPosition += 40;

        if (step == 1 && currentPosition == secret2)
            step = 2;
        else
            step = -1;
    }

    bool open() const { return step == 3; }
};

int main()
{
    ComboLock lock(10, 20, 30);

    cout << "Combination: 10-20-30" << endl;

    cout << "Test 1: Correct sequence" << endl;
    lock.reset();
    lock.turn_left(10);
    lock.turn_right(30);
    lock.turn_left(10);
    cout << "Result: " << (lock.open() ? "opened" : "Failed") << endl;

    cout << "Test 2: Wrong first number" << endl;
    lock.reset();
    lock.turn_left(15);
    lock.turn_right(35);
    lock.turn_left(10);
    cout << "Result: " << (lock.open() ? "opened" : "Failed") << endl;

    cout << "Test 3: Wrong sequence (right first)" << endl;
    lock.reset();
    lock.turn_right(10);
    lock.turn_left(10);
    lock.turn_right(10);
    cout << "Result: " << (lock.open() ? "opened" : "Failed") << endl;

    cout << "Test 4: Wrong last" << endl;
    lock.reset();
    lock.turn_left(10);
    lock.turn_right(30);
    lock.turn_left(15);
    cout << "Result: " << (lock.open() ? "opened" : "Failed") << endl;
    return 0;
}
