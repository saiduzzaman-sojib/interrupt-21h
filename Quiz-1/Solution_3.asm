
.model small
.stack 100h
.data

deci db "Enter Status code : $"
hex db 13,10, "Converted Hex : $"
status db 13,10, "Status count : $"

buffer db 6 dup(?)

.code
main proc
    mov ax, @data
    mov ds, ax

    lea dx, deci
    mov ah, 9h
    int 21h

    ;si di bx a multidigit rakha hoy

    mov si, 0
    read_digit:
    mov ah, 1
    int 21h

    cmp al, 13
    je convert_hex

    ;else
    sub al, 30h
    mov ah, 0
    mov bx, ax

    mov ax, si
    mov cx, 10
    mul cx
    add ax, bx
    mov si, ax

    jmp read_digit

    convert_hex:
    mov ax, si
    mov bx, 16
    mov cx, 0

    cmp ax, 0
    jne div_hex

    inc cx
    push 0
    jmp show_hex

    div_hex:
    xor dx, dx
    div bx
    inc cx
    push dx

    cmp ax, 0
    jne div_hex

    show_hex:
    mov bp, cx

    lea dx, hex
    mov ah, 9
    int 21h

    mov cx, bp

    print_hex:
    pop dx
    cmp dl, 9
    jbe hex_show

    add dl, 7

    hex_show:
    add dl, 48
    mov ah, 2
    int 21h
    loop print_hex

    lea dx, status
    mov ah, 9
    int 21h

    mov ax, bp
    mov dl, al
    add dl, 48
    mov ah, 2
    int 21h

    exit:
    mov ah, 4Ch
    int 21h

    main endp
end main
