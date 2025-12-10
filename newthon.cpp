#include <iostream>
#include <vector>
#include <functional>

using namespace std;

// ‘ункц≥њ системи
double f1(const vector<double>& x) { return x[0] + 2*x[1] + x[2] + 4*x[3] - 20.7; }
double f2(const vector<double>& x) { return x[0] * x[0] + 2*x[0] * x[1] + x[3]*x[3]*x[3]-15.88; }
double f3(const vector<double>& x) { return x[0] * x[0]*x[0]+x[2]*x[2]+x[3]-21.218; }
double f4(const vector<double>& x) { return 3*x[1] + x[2]*x[3] - 7.9; }
// ќбчисленн€ якоб≥ через чисельну пох≥дну

vector<vector<double>> computeJacobian(const vector<double>& x, double h = 1e-6) {
    int n = x.size();
    vector<function<double(const vector<double>&)>> funcs = { f1, f2, f3,f4 };
    vector<vector<double>> J(n, vector<double>(n, 0.0));
    for (int j = 0; j < n; ++j) {
        vector<double> xh_plus = x, xh_minus = x;
        xh_plus[j] += h;
        xh_minus[j] -= h;
        for (int i = 0; i < n; ++i) {
            double fi_plus = funcs[i](xh_plus);
            double fi_minus = funcs[i](xh_minus);
            J[i][j] = (fi_plus - fi_minus) / (2.0 * h); // центральна р≥зниц€
        }
    }
    return J;
}

vector<double> F_minus(vector<double> x){
    return { -f1(x),-f2(x),-f3(x),-f4(x)};
}


vector<double> gauss(vector<vector<double>> a, vector<double> b) {
    int n = a.size();
    vector<double> x(n);
    int count = 0;
    for (int k = 0; k < n - 1; k++) {
        //зм≥на р€дк≥в
        if (a[k][k] == 0) {
            double max = a[k][k];
            int mind = k;
            for (int m = k; m < n; m++) {
                if (a[m][k] > max) {
                    max = a[m][k];
                    mind = m;
                }
            }

            for (int i = 0; i < n; i++) {
                swap(a[k][i], a[mind][i]);
            }
            swap(b[k], b[mind]);
            count++;
        }

        //пр€мий х≥д
        for (int i = k + 1; i < n; i++) {
            double m = -(a[i][k] / a[k][k]);
            //cout << m << endl;
            b[i] = b[i] + m * b[k];
            //cout << b[i] << endl;
            for (int j = k; j < n; j++) {
                a[i][j] = a[i][j] + m * a[k][j];
                //cout << i << " " << j << " " << a[i][j] << endl;
            }
        }


    }
    //зворотн≥й х≥д
    x[n - 1] = b[n - 1] / a[n - 1][n - 1];

    for (int k = n - 2; k >= 0; k--) {
        double sum = 0;
        for (int j = k + 1; j < n; j++) {
            sum += a[k][j] * x[j];
        }
        x[k] = (b[k] - sum) / a[k][k];
    }

    return x;
}


int main() {
    
    vector<double> x = { 1.0, 1.0, 1.0,1.0 };
    int n = x.size();
    vector<double> deltax(0,n);
    
    int count = 0;
    while (true) {
        vector<vector<double>> J = computeJacobian(x);
        vector<double> b = F_minus(x);

        //gauss a = J b = F_minus res = deltax
        deltax = gauss(J,b);
        bool exit = true;
        for (int i = 0; i < deltax.size();i++) {
            if (fabs(deltax[i]) > 1e-6) exit = false;
        }
        for (int i = 0; i < x.size(); i++) {
            x[i] += deltax[i];
        }
        if (exit) break;
        count++;
    for (int i = 0;i<n;i++)
    {
        cout << x[i] << " ";
    }
    cout << endl;
    }



    return 0;
}
