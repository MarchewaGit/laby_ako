#include <stdio.h>
#define wartosc 16

void int2float(int* calkowite, float* zmienno_przec);
// za pomoca cvtpi2ps

int main() {
    
    int liczbay[] = {7,9};
    float wynik[2];

    int2float(liczbay, wynik);
    

    printf("Dwie liczy w int to %d oraz %d\n", liczbay[0], liczbay[1]);
    printf("Dwie liczy w float to %f oraz %f\n", wynik[0], wynik[1]);

    
    
    return 0;
}
