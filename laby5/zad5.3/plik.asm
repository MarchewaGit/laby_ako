.686
.XMM
.model flat

public _dodaj_SSE

.code
_dodaj_SSE PROC
    
    push ebp
    mov ebp,esp ; ramka stosu

    mov esi, [ebp+8]  ; adres tablicy A
    mov edi, [ebp+12] ; adres tablicy B
    mov ebx, [ebp+16] ; adres tablicy wynikowej

    movdqu xmm5, xmmword PTR [esi] ; przekazanie tablicy A do xmm5 
    movdqu xmm6, xmmword PTR [edi] ; przkazanie tablicy B do xmm6

    paddsb xmm5, xmm6
    
    movdqu xmmword PTR [ebx], xmm5
    
    pop ebp
    ret
_dodaj_SSE ENDP

END
