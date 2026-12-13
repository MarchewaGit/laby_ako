.686
.XMM
.model flat

public _pm_jeden

.data
jedynki dd 4 dup (1.0)

.code
_pm_jeden PROC
    
   push ebp
   mov ebp, esp ;ramka

   mov esi, [esp+8]                 ; poczatek tablicy float
   movups xmm5, xmmword PTR [esi]   ; ladujemy 4 floaty (128 bitow) do koprocesora
   movups xmm3, xmmword PTR jedynki ; laduje 4 jedynki float do koprocesora

   addsubps xmm5, xmm3              ; odejmuje na przemian
   
   movups xmmword PTR [esi], xmm5   ; przekazuje wynik z xmm5 do tablicy
    
    pop ebp
    ret
_pm_jeden ENDP

END
