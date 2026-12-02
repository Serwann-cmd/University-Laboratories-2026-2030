#include <stdio.h>
#include <math.h>
#include <windows.h>
#include <conio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

double f(double x) {
    return 2.0 * pow(x, 3) + 2.0 * pow(x, 2) - 4.0 * x + 5.0;
}

double exact(double a, double b) {
    return (0.5*pow(b,4) + (2.0/3.0)*pow(b,3) - 2.0*pow(b,2) + 5.0*b) -
           (0.5*pow(a,4) + (2.0/3.0)*pow(a,3) - 2.0*pow(a,2) + 5.0*a);
}

double integral(double a, double b, double h) {
    double sum = 0;
    for (double x = a; x < b;) {
        double dx = h;
        if (x + dx > b) dx = b - x;
        sum += f(x) * dx;
        x += dx;
    }
    return sum;
}

void info() {
    printf("\nФункция: f(x) = 2x^3 + 2x^2 - 4x + 5\n");
    printf("Метод: левых прямоугольников\n");
    printf("Корень (f(x)=0): x = -2.3237\n");
    printf("Интеграл считается только там, где функция выше OX (a >= -2.3237)!\n");
    printf("\nНажмите любую клавишу для возврата в меню...");
    _getch();
}

void get_safe_double(double *val) {
    char c;
    while (1) {
        if (scanf("%lf", val) == 1) {
            while ((c = getchar()) != '\n' && c != EOF); 
            return;
        } else {
            while ((c = getchar()) != '\n' && c != EOF); 
            printf("Ошибка! Введите число: ");
        }
    }
}

void input_limits(double *a, double *b, int *limitsOK, int *numOK, int *exOK, const double ROOT) {
    *limitsOK = 0;
    while (!(*limitsOK)) {
        printf("Введите a: "); get_safe_double(a);
        printf("Введите b: "); get_safe_double(b);
        
        if (*a >= *b) {
            printf("Ошибка: нижний предел 'a' должен быть меньше верхнего 'b'!\n\n");
            continue;
        }
        
        if (*a < ROOT) {
            if (*a > ROOT - 0.5) { 
                printf("\nВнимание! a = %.4lf ниже корня (%.4lf).\n", *a, ROOT);
                printf("Функция уходит под ось OX. Посчитать от %.4lf? (Да/Нет): ", ROOT);
                
                char answer[10];
                fgets(answer, sizeof(answer), stdin);
                answer[strcspn(answer, "\n")] = 0;
                for (int i = 0; answer[i]; i++) answer[i] = tolower(answer[i]);
                
                if (strcmp(answer, "да") == 0 || strcmp(answer, "yes") == 0) {
                    *a = ROOT; 
                    *limitsOK = 1;
                    printf("Предел скорректирован: a = %.4lf\n", *a);
                } else {
                    printf("Пределы не изменены. Введите заново.\n\n");
                }
            } else {
                printf("\nОшибка! a = %.4lf слишком мало.\n", *a);
                printf("Функция положительна только при a >= %.4lf. Введите заново.\n\n", ROOT);
            }
        } else {
            printf("Пределы успешно приняты: [%.4lf, %.4lf]\n", *a, *b);
            *limitsOK = 1; 
            *numOK = 0; 
            *exOK = 0;
        }
    }
}

void input_step(double *h, int *stepOK, int *numOK) {
    printf("Введите h: "); get_safe_double(h);
    if (*h <= 0 || *h < 0.001) { 
        printf("Ошибка: 0.001 <= h\n");
        *stepOK = 0; 
    } else { 
        *stepOK = 1;
        *numOK = 0;
    }
}

void calc_integral(double a, double b, double h, int limitsOK, int stepOK, double *num, int *numOK) {
    if (limitsOK && stepOK) {
        *num = integral(a, b, h);
        printf("Численный результат: %.6f\n", *num);
        *numOK = 1;
    } else printf("Сначала введите пределы и шаг!\n");
}

void calc_exact(double a, double b, int limitsOK, double *ex, int *exOK) {
    if (limitsOK) {
        *ex = exact(a, b);
        printf("Точное значение: %.6f\n", *ex);
        *exOK = 1;
    } else printf("Сначала введите пределы!\n");
}

void calc_error(double num, double ex, int numOK, int exOK) {
    if (numOK && exOK) {
        double abs_e = fabs(ex - num);
        double rel_e = (ex != 0) ? (abs_e / fabs(ex) * 100) : 0;
        
        printf("До скольких знаков после запятой выводить? (0-10): ");
        double temp_precision; 
        get_safe_double(&temp_precision);
        int precision = (int)temp_precision;
        
        if (precision < 0) precision = 0;
        if (precision > 10) precision = 10;

        printf("\nАбсолютная погрешность: %.*lf\n", precision, abs_e);
        if (ex != 0) printf("Относительная погрешность: %.*lf%%\n", precision, rel_e);
    } else printf("Сначала выполните расчеты (п. 3 и 5)!\n");
}

void print_params(double a, double b, double h) {
    printf("Текущие параметры\n");
    printf("Нижний предел a: %lf\n", a);
    printf("Верхний предел b: %lf\n", b);
    printf("Шаг h: %lf\n", h);
}

int menu() {
    int cursor = 0; 
    int key;
    const char *items[] = {
        "1. Ввод пределов (a, b)",
        "2. Ввод шага (h)",
        "3. Вычисление интеграла",
        "4. Информация о функции",
        "5. Точный расчет",
        "6. Оценка погрешности",
        "7. Вывод текущих параметров",
        "8. Выход"
    };
    int n = 8; 

    while (1) {
        system("cls"); 
        printf("--- МЕНЮ (стрелки вверх/вниз, выбор по Enter) ---\n\n");
        for (int i = 0; i < n; i++) {
            if (i == cursor) printf(" > \033[30;47m%s\033[0m <\n", items[i]); 
            else printf("   %s\n", items[i]);
        }
        key = _getch(); 
        if (key == 224) { 
            key = _getch(); 
            if (key == 72) { cursor--; if (cursor < 0) cursor = n - 1; }
            if (key == 80) { cursor++; if (cursor >= n) cursor = 0; }
        } else if (key == 13) return cursor; 
    }
}

int main() {
    SetConsoleCP(65001);
    SetConsoleOutputCP(65001);

    double a = 0, b = 0, h = 0.1;
    double num = 0, ex = 0;
    int limitsOK = 0, stepOK = 0, numOK = 0, exOK = 0;
    const double ROOT = -2.3237; 

    while (1) {
        int choice = menu(); 
        system("cls"); 
        int action = choice + 1; 

        switch (action) {
            case 1: input_limits(&a, &b, &limitsOK, &numOK, &exOK, ROOT); break;
            case 2: input_step(&h, &stepOK, &numOK); break;
            case 3: calc_integral(a, b, h, limitsOK, stepOK, &num, &numOK); break;
            case 4: info(); break; 
            case 5: calc_exact(a, b, limitsOK, &ex, &exOK); break;
            case 6: calc_error(num, ex, numOK, exOK); break;
            case 7: print_params(a, b, h); break;
            case 8: 
                printf("Выход из программы.\n");
                exit(0); 
        }
        printf("\nНажмите любую клавишу для возврата в меню...");
        _getch();
    }
    return 0;
}
