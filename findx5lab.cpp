
#include <iostream>
#include <cmath>
#include <algorithm>
#include <vector>

using namespace std;

double f(double x) {
    return x*x*x - x + 1;
    //return (x - 1.0) * (x - 1.1) * (x + 2.0);
    //return x * x - 1;
}
double ff(double x) {
    double h = 0.5;
    double curr = (f(x + h) - f(x - h)) / (2 * h);
    h /= 2;
    double next;
    while (true) {
        next = (f(x + h) - f(x - h)) / (2 * h);
        if (fabs(next - curr) < 1e-9) break;
        curr = next;
        h /= 2;
    }
    return next;

}



double bisection(double a, double b) {
    double l = a;
    double r = b;
    double mid = (a + b) / 2;

    while (fabs(r - l) > 1e-12) {
        mid = (r + l) / 2;
        if (f(mid) == 0) {
            break;
        }
        else if (f(l) * f(mid) < 0) {
            r = mid;
        }
        else {
            l = mid;
        }
    }
    return mid;

}

bool func(double a, double b) {//perevirae chi promigok monotonni
    if (f(a) * f(b) < 0) {

        double q = 0;

        for (double x = a; x <= b; x += 0.0001) {
            q = max(q, fabs(1.0 - 0.001 * ff(x)));
        }

        //cout << ": [" << a << ", " << b << "]  ";

        if (q < 1) {
            //cout << "yes, q=" << q << "\n";
            return true;
        }
        else {
            //cout << "no, q=" << q << "\n";
            return false;
        }
    }
}
int main() {


    for (double i = -1000.0; i < 1000.0; i = i + 0.05) {
        if (f(i) * f(i + 0.05) < 0) {
            if (func(i,i+0.05)) {
                cout << i << " " << i + 0.05 << endl;
                cout << bisection(i, i + 0.05) << endl;
            }
            else {
                for (double x = i; x < i + 0.05; x += 0.00001) {
                    if (f(x) * f(x + 0.00001) < 0) {
                        cout << x << " " << x + 0.00001 << endl;
                        double root = bisection(x, x + 0.00001);
                        cout << root << endl;
                    }
                }
            }


        }
    }

    //cout << ff(-1/sqrt(3));

}