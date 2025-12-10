
#include <iostream>
#include <cmath>
#include <vector>
#include <utility>

using namespace std;

double f(double x) {
    return sin(x);
}

int main()
{
    vector<pair<double,double>> p = {};
    for (double i = 0; i < 10; i += 1) {
        p.push_back({i,f(i)});
    }
    //p = { {-1,1},{0,0},{1,1} };

    int n = p.size();
    double res = 0;
    double x = 0.5;
    double sum = 0;
    while (x <= 10) {
    for (int i = 0; i < n; i++) {
        double temp = p[i].second;
        for (int j = 0; j < n; j++)
        {
            if (i != j) {
                temp *= (x-p[j].first) / (p[i].first-p[j].first);
            }
        }
        res += temp;
    }

    cout << x << " " << res << " " << f(x) << endl;
    sum += (res - f(x))*(res - f(x));
        x+=1;
        res = 0;
    }
    
    cout << "pohibka na [0,10]: " << sqrt(sum);
}

