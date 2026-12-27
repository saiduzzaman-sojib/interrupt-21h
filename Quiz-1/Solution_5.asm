
;Input : 3
;Output:
;***
;**
;*
;**
;***

.model small
.stack 100h

.data

rows db 13,10, "Enter number of rows (1-9) : $"

.code

main proc
    mov ax,@data
    mov ds,ax

    ;number of rows input
    lea dx,rows
    mov ah,9
    int 21h

    mov ah,1
    int 21h
    sub al,'0'

    xor bx,bx
    mov bl,al

    ;print new line
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h

    ;initialize
    mov si,bx

    ;decreasing pattern
    decrease:
    mov cx,si

    inner_down:
    mov dl,'*'
    mov ah,2
    int 21h

    loop inner_down

    ;print new line
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h

    dec si
    cmp si,0
    jne decrease

    ;increasing pattern
    mov si,2
    cmp si,bx
    ja exit

    increase:
    mov cx,si

    inner_up:
    mov dl,'*'
    mov ah,2
    int 21h

    loop inner_up

    ;print new line
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h

    inc si
    cmp si,bx
    jbe increase

    exit:
    mov ah,4ch
    int 21h

    main endp
end main
