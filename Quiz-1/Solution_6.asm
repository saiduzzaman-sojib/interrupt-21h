
;Input : 1221
;Output : PALINDROME

;Input : 54321
;Output : NOT PALINDROME

.model small
.stack 100h

.data

msg db 13,10, "Enter a positive integer : $"
pal db 13,10, "PALINDROME$"
notpal db 13,10, "NOT PALINDROME$"

.code

main proc
    mov ax,@data
    mov ds,ax

    ;input message
    lea dx,msg
    mov ah,9
    int 21h

    ;number input
    xor si,si

    read_digit:
    mov ah,1
    int 21h

    cmp al,13
    je reverse_number

    sub al,'0'
    mov bl,al
    mov ax,si
    mov cx,10
    mul cx
    add ax,bx
    mov si,ax

    jmp read_digit

    ;reverse number
    reverse_number:
    mov ax,si
    mov di,0
    mov bx,10

    reverse_loop:
    xor dx,dx
    div bx

    mov cx,ax
    mov ax,di
    mov si,10
    mul si
    add ax,dx
    mov di,ax

    mov ax,cx
    cmp ax,0
    jne reverse_loop

    ;compare original and reversed
    cmp si,di
    je palindrome

    ;not palindrome
    lea dx,notpal
    mov ah,9
    int 21h
    jmp exit

    palindrome:
    lea dx,pal
    mov ah,9
    int 21h

    exit:
    mov ah,4ch
    int 21h

    main endp
end main
