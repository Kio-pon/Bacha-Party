#include <iostream>

using namespace std;

class Complex {
private:

    double real;
    double imag;

public:

    Complex(double r = 0, double i = 0) {
        real = r;
        imag = i;
    }

    Complex add(Complex &complex2) {
        double ansr, ansi;
        ansr = real + complex2.real;
        ansi = imag + complex2.imag;
        return Complex(ansr, ansi);
    }
    Complex subtract(Complex &complex2) {
        double ansr, ansi;
        ansr = real - complex2.real;
        ansi = imag - complex2.imag;
        return Complex(ansr, ansi);
    }

    Complex add(double num) {
        double ansr;
        ansr = real + num;
        return Complex(ansr, imag);
    }
    Complex subtract(double num) {
        double ansr;
        ansr = real - num;
        return Complex(ansr, imag);
    }

    Complex multiply(Complex &complex2) {
        double ansr = real * complex2.real - imag * complex2.imag;
        double asni = imag * complex2.real + real * complex2.imag;
        return Complex(ansr, asni);
    }
    Complex multiply(double num) {
        double ansr = real * num;
        double asni = imag * num;
        return Complex(ansr, asni);
    }

    void show() {
        if (imag < 0) {
            cout << real << " - " << -imag << "i" << endl;
        } else {
            cout << real << " + " << imag << "i" << endl;
        }
    }
};

int main() {
    double real, imag;
    cin >> real >> imag;
    Complex c1 = Complex(real, imag);
    cin >> real >> imag;
    Complex c2 = Complex(real, imag);
    double  d1;
    cin >> d1;
    Complex result;
    // showing the numbers :
    cout << "c1: ";
    c1.show();
    cout << "c2: ";
    c2.show();
    cout << "d1: " << d1 << endl;
    // Check the opertions where both operands are complex
    result = c1.add(c2);
    cout << "c1+c2: ";
    result.show();
    result = c1.subtract(c2);
    cout << "c1 -c2: ";
    result.show();
    result = c1.multiply(c2);
    cout << "c1*c2: ";
    result.show();
    // Check the opertions where one operator is complex , other is double
    result = c1.add(d1);
    cout << "c1+d1: ";
    result.show();
    result = c1.subtract(d1);
    cout << "c1 -d1: ";
    result.show();
    result = c1.multiply(d1);
    cout << "c1*d1: ";
    result.show();
    return 0;
}
