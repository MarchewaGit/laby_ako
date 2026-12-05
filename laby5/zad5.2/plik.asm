.686
.model flat

public _nowy_exp

.code
_nowy_exp PROC
    
    push ebp                ; zapisuje stary ebp
    mov ebp, esp            ; ustawiam ebp jako nieruchomy punkt odniesenia bo esp sie rusza
    
    fld dword PTR [ebp+8]   ; dodaje X na stos
    fld1 ; dodaje 1 na stos
    

    faddp ; suma = 1 + (x/1) ... tylko to na stosie
    fld dword PTR [ebp+8]   ; dodaje X
    
    mov eax, 2 ; zaczynamy od drugiego elementu ciagu bo pierwsze dwa dodalismy

    petla:
        mov ecx, eax 

        fld dword PTR [ebp+8] ; dodaje X do stosu
        fmulp ; ostaniemu ulamkowi zwiekszamy potege przy X

        fld1 ; to bedzie nowa liczba do liczynu w dzielnku
        dec ecx ; tyle musimy jeszcze dodac aby byla najwieksza

        petlaDwa: ; dodajemy kolejne liczy az do osiagniecia liczy rownej liczbie w ECX
            fld1
            faddp
            loop petlaDwa
         
         fdiv ; wsadzamy te nowa najwieksza liczbe do dzielnika ostatniego ulamka

         fadd ST(1),ST(0) ; dodajemy ulamek do sumy ale nie usuwamy go dla kolejnego obiegu petli

        inc eax
        cmp eax, 20
        jb petla
    
    fstp ST(0) ; kopiuje wartosc z szczytu wkleja ja do szczytu i usuwa... lepszej opcji nie udalo mi sie znalezc

    pop ebp
    ret
_nowy_exp ENDP

END
