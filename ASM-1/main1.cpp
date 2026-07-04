#include <iostream>
#include <vector>
using namespace std;

// ====== Функция 1: вычисление факториала ======
int factorial(int n) {
    if (n < 0) {            // if без else
        return -1;
    }

    int result = 1;

    for (int i = 1; i <= n; i++) {   // цикл for
        result *= i;
    }

    return result;
}

// ====== Функция 2: проверка простого числа ======
bool isPrime(int n) {
    if (n <= 1) {
        return false;
    }

    int i = 2;
    while (i * i <= n) {     // цикл while
        if (n % i == 0) {
            return false;
        }
        i++;
    }

    return true;
}

int processNumber(int x) {
    int result = 0;
    int temp = x;

    // приводим число к диапазону 0..2
    while (temp >= 3) {
        temp -= 3;
    }

    while (temp < 0) {
        temp += 3;
    }

    switch (temp) {
        case 0:
            result = x * 2;
            break;
        case 1:
            result = x + 10;
            break;
        case 2:
            result = x - 5;
            break;
        default:
            result = 0;
    }

    return result;
}

// ====== Функция 4: демонстрация do-while ======
int sumUntilZero() {
    int number;
    int sum = 0;

    do {                          // do-while
        cin >> number;
        sum += number;
    } while (number != 0);

    return sum;
}

// ====== Функция 5: сложные условия и тернарный оператор ======
int complexLogic(int a, int b) {

    // логические операторы && и ||
    if ((a > 0 && b > 0) || (a < 0 && b < 0)) {
        cout << "Одинаковые знаки\n";
    }

    if (a == b) {      // if без else
        cout << "Числа равны\n";
    } else {           // if-else
        cout << "Числа не равны\n";
    }

    // тернарный оператор
    int maxValue = (a > b) ? a : b;

    return maxValue;
}

// ====== Главная функция ======
int main() {

    int n;
    cout << "Введите число: ";
    cin >> n;

    // вызовы функций
    int fact = factorial(n);
    cout << "Факториал: " << fact << endl;

    if (isPrime(n)) {
        cout << "Число простое\n";
    } else {
        cout << "Число не простое\n";
    }

    int processed = processNumber(n);
    cout << "После switch обработки: " << processed << endl;

    int maxVal = complexLogic(n, processed);
    cout << "Максимум: " << maxVal << endl;

    // дополнительный for
    for (int i = 0; i < 5; i++) {
        cout << "i = " << i << endl;
    }

    return 0;
}