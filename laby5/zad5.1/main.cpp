#include <stdio.h>
#define Len 4

float srednia_harm(float* tablica, unsigned int n);

int main() {
    float tab[] = { 1.0f,2.0f,4.0f,4.0f};
    
    float wynik = srednia_harm(tab, Len);

    printf("wynik to powinno byc 2.3 a jest %f !", wynik);

    return 0;
}
