
; Handle multi-digit
; 7!
; Output Factorial : 5040
; Multi-digit store in buffer (array)
; buffer, str, number

.model small
.stack 100h

.data
n dw 7 ; Define word, 2 bytes (16 bits)
str db "Output Factorial : $"
buffer db 6 dup(?) ; dup = duplicate, the array is uninitialized

.code

main proc
     mov ax, @data
     mov ds, ax

     lea dx, str
     mov ah, 9
     int 21h

     mov ax, n       ; n! = n * (n-1) * ...
     mov cx, n
     dec cx

fact_loop:           ; Count factorial loop
     dec n
     mul n
     dec cx
     cmp cx, 0
     jne fact_loop

     mov cx, 0
     lea si, buffer+5 ; SI, DI, BX (store multi-digit number in three locations)

store_factorial:
     xor dx, dx       ; Reset DX register
     mov bx, 10
     div bx
     add dl, '0'
     dec si
     mov [si], dl     ; Store digit in memory (like pushing onto the stack)
     inc cx

     cmp ax, 0
     jne store_factorial

print_factorial:

     mov dl, [si]
     mov ah, 2
     int 21h
     inc si
     loop print_factorial

exit:
     mov ah, 4ch
     int 21h

main endp
end main

