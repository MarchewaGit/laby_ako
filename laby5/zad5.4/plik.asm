.686
.XMM
.model flat

public _int2float

.code
_int2float PROC
    
    push ebp
    mov ebp,esp ; ramka stosu

    mov esi, [ebp+8]    ; adres tablicy intow
    mov edi, [ebp+12]   ; adres tablicy float czyli wynikowej

    cvtpi2ps xmm5, qword PTR [esi] ; konwersja 2x int (64 bity) na 2x float w dolnej polowie xmm5
    movlps qword PTR [edi], xmm5 ; zapisuje tylko te 2 wynikowe floaty
    
    
    pop ebp
    ret
_int2float ENDP

END
