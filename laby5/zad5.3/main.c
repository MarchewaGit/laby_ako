#include <stdio.h>
#define wartosc 16

void dodaj_SSE(char*, char*,char*);

int main() {
    
    char liczby_A[wartosc] = { -128, -127, -126, -125, -124, -123, -122,-121, 120, 121, 122, 123, 124, 125, 126, 127 };
    char liczby_B[wartosc] = { -3, -3, -3, -3, -3, -3, -3, -3,3, 3, 3, 3, 3, 3, 3, 3 };
    char result[wartosc];

    dodaj_SSE(liczby_A, liczby_B, result);

    for (int i = 0; i < wartosc; i++) {
        printf("SUMA: %d+%d to %d\n", liczby_A[i], liczby_B[i], result[i]);
    }
    
    return 0;
}
