
;Input : RIBBIT
;Output : ribbit
;Higher -> Lower

.model small
.stack 100h

.data

higher db 13,10, "Enter Higher Case : $"
lower db 13,10, "This is your Lower case : $"

buffer db 21,0,21 dup(?)

.code

main proc
    mov ax,@data
    mov ds,ax

    ;higher string print
    lea dx,higher
    mov ah,9h
    int 21h

    ;higher user input
    lea dx,buffer
    mov ah,0Ah
    int 21h

    lea dx,lower
    mov ah,9h
    int 21h

    ;LOWER CASE convert
    xor si,si

    convert:
    mov al,buffer[si+2]

    cmp al,13
    je exit

    add al,32
    mov dl,al
    mov ah,2
    int 21h

    inc si
    jmp convert

    exit:
    mov ah,4ch
    int 21h

    main endp
end main
