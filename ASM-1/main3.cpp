#include <iostream>
using namespace std;

// ====== Сумма цифр числа ======
int sumDigits(int n) {
    int sum = 0;

    while (n != 0) {     // while
        sum += n % 10;
        n /= 10;
    }

    return sum;
}

// ====== Проверка палиндрома ======
bool isPalindrome(int n) {
    int original = n;
    int reversed = 0;

    do {                      // do-while
        reversed = reversed * 10 + n % 10;
        n /= 10;
    } while (n != 0);

    if (original == reversed) {   // if без else
        return true;
    }

    return false;
}

// ====== Оценка числа ======
int evaluate(int x) {

    if ((x > 100 && x < 200) || (x == 0)) {
        cout << "Специальный случай\n";
    }

    int result;

    if (x > 0) {
        result = x * 2;
    } else {
        result = x - 2;
    }

    return result;
}

// ====== Меню через switch ======
void menu(int choice) {

    switch (choice) {
        case 1:
            cout << "Вы выбрали 1\n";
            break;
        case 2:
            cout << "Вы выбрали 2\n";
            break;
        case 3:
            cout << "Вы выбрали 3\n";
            break;
        default:
            cout << "Неверный выбор\n";
    }
}

// ====== Демонстрация for ======
void printTable(int n) {
    for (int i = 1; i <= n; i++) {
        cout << i << " * 2 = " << i * 2 << endl;
    }
}

// ====== main ======
int main() {

    int number;
    cout << "Введите число: ";
    cin >> number;

    cout << "Сумма цифр: " << sumDigits(number) << endl;

    if (isPalindrome(number)) {
        cout << "Палиндром\n";
    } else {
        cout << "Не палиндром\n";
    }

    int value = evaluate(number);
    cout << "После обработки: " << value << endl;

    menu(number % 4);

    printTable(5);

    return 0;
}