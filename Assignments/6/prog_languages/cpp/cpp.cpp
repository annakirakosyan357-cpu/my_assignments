#include <iostream>
#include <cmath>
using namespace std;

int main() {
    double a, b, c;

    // Input prompts
    cout << "a = ";
    cin >> a;
    cout << "b = ";
    cin >> b;
    cout << "c = ";
    cin >> c;

    if(a != 0) {  // Quadratic case
        double D = b*b - 4*a*c;
        if(D > 0)
            cout << "x1 = " << (-b + sqrt(D))/(2*a) 
                 << ", x2 = " << (-b - sqrt(D))/(2*a) << endl;
        else if(D == 0)
            cout << "x = " << -b/(2*a) << endl;
        else
            cout << "x1 = " << -b/(2*a) << "+" << sqrt(-D)/(2*a) << "i, "
                 << "x2 = " << -b/(2*a) << "-" << sqrt(-D)/(2*a) << "i" << endl;
    }
    else if(b != 0) {  // Linear case
        cout << "x = " << -c/b << endl;
    }
    else {  // a = 0, b = 0
        cout << (c == 0 ? "Infinite solutions" : "No solution") << endl;
    }

    return 0;  // end of main
}
