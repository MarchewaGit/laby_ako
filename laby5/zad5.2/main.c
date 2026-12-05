#include <stdio.h>
#define wartosc -2.0f

extern float nowy_exp(float x);

int main() {
    
    float wynik = nowy_exp(wartosc);

    printf("wynik to %f !", wynik);

    return 0;
}
