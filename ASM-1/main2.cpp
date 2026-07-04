#include <iostream>
#include <vector>
using namespace std;

// ====== Заполнение массива ======
void fillArray(vector<int>& arr, int n) {
    for (int i = 0; i < n; i++) {     // for
        arr.push_back(i * 3 - 5);
    }
}

// ====== Подсчет положительных ======
int countPositive(const vector<int>& arr) {
    int count = 0;
    int i = 0;

    while (i < arr.size()) {          // while
        if (arr[i] > 0) {             // if без else
            count++;
        }
        i++;
    }

    return count;
}

// ====== Поиск максимума ======
int findMax(const vector<int>& arr) {
    int maxVal = arr[0];

    for (int i = 1; i < arr.size(); i++) {
        maxVal = (arr[i] > maxVal) ? arr[i] : maxVal;   // тернарный оператор
    }

    return maxVal;
}

// ====== Обработка через switch ======
int transformValue(int x) {
    int result = 0;

    switch (x % 4) {
        case 0:
            result = x + 100;
            break;
        case 1:
            result = x * 2;
            break;
        case 2:
            result = x - 7;
            break;
        default:
            result = x;
    }

    return result;
}

// ====== Сложная логика ======
void analyzeNumber(int x) {

    if ((x > 0 && x < 50) || (x < -10)) {  // && и ||
        cout << "Число в особом диапазоне\n";
    }

    if (x % 2 == 0) {
        cout << "Четное\n";
    } else {
        cout << "Нечетное\n";
    }
}

// ====== do-while ======
int inputUntilNegative() {
    int value;
    int sum = 0;

    do {
        cin >> value;
        if (value > 0) {
            sum += value;
        }
    } while (value >= 0);

    return sum;
}

// ====== main ======
int main() {

    vector<int> arr;
    fillArray(arr, 10);

    cout << "Положительных: " << countPositive(arr) << endl;
    cout << "Максимум: " << findMax(arr) << endl;

    int val = transformValue(15);
    analyzeNumber(val);

    for (int i = 0; i < 3; i++) {
        cout << "i = " << i << endl;
    }

    return 0;
}