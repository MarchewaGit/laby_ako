.686
.model flat

public _srednia_harm

.code
_srednia_harm PROC
    
    push ebp ; zapisujemy stary ebp
    mov ebp, esp ; ustawiamy ebp jako nieruchomy punkt odniesienia bo esp sie rusza

    mov ecx, [ebp+12] ; teraz w ecx jest liczba n poniewaz pod adresem ebp+12 jest N
    
    
    dec ecx ; zmniejszamy bo pierwszy element wpisuejmy poza tablica
    fild dword PTR [ebp+12] ; dodanie Jako ostatniego elementu st(0) <-- obecnie liczby N jako float

    mov esi, [ebp+8] ; pobieranie ADRESU do poczatku tablicy i wstawienie go do esi
    fld dword PTR [esi] ; wrzuca na stos poczatkowy element ktory bedzie wynikiem 
    fld1 ; dodajemy jedynke do stosu
    fdivrp ST(1), ST(0) ; dzielmy 1/a_1 wywalamy gore i wstawiamy do ST(1)

    cmp ecx, 0
    je edge_case
    

    etykieta:
        add esi, 4 ; przesuwamy sie do nastepnej liczby w talibcy (32 bity bo float) 
        fld dword PTR[esi] ; dodajemy nowy element tablicy
        fld1 ; dodajemy jedynke do stosu
        fdivrp ST(1), ST(0) ; dzielmy 1/a_1 wywalamy gore i wstawiamy do ST(1)
        
        fadd ; ROBIE ST(1) = ST(1) + ST(0) i wywalam ST(0) z stosu

        loop etykieta
    
    edge_case:

    fdivp ST(1), ST(0) ; Dziele ST(1) przez ST(0) i wynik idzie do ST(1) i wywalam ST(0)
    
    ;fldz            ; wrzucamy testowe 0.0 na ST(0), zeby C mialo co odebrac

    
    pop ebp
    ret
_srednia_harm ENDP

END
