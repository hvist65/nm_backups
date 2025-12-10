
#include <iostream>

using namespace std;

double f(double x) {
    //return (x * x * x) / ((4.5 * x + 2) * (4.5 * x + 2));
    //return 1.0 / (0.1 * exp(0.9 * x) + 0.3 * exp(-0.9 * x));
    return x * x;
}


int main()
{
    int n = 1;
    //int n = 400;

    double a = 0,b = 1;
    //double a = 1.6, b = 2.6;
    
    
    double h = (b - a) / n;
    double e = 0.5 * 10e-6;
    double prew_res = 0;
    for (double x = a+h; x <= b-h; x=x+2*h) {
        prew_res += h * (f(x - h) + 4 * f(x) + f(x + h)) / 3;
    }
    n *= 2;
    h = (b - a) / n;
    double res = 0;
    while (true) {
        res = 0;
        for (double x = a + h; x <= b - h; x = x + 2 * h) {
            res += h * (f(x - h) + 4 * f(x) + f(x + h)) / 3;
        }
        if (fabs(prew_res - res) < 1e-6) break;
        n *= 2;
        h = (b - a) / n;
        prew_res = res;
        
    }
    cout << n << endl;
    cout << res;
}

