;Multiplicand 4
;Multiplier 2
;Product 8
.model small 
.stack 100h 
.data
t1 db 13,10, "Enter ticket 1 price : $"
t2 db 13,10, "Enter ticket 2 price : $"
ans db 13,10, "Answer is : $"
buffer db 6 dup (?)
.code

main proc
    mov ax,@data
    mov ds,ax
    

    lea dx,t1
    mov ah,9
    int 21h

    xor di,di
ticket_1:
    mov ah,1
    int 21h
    cmp al,13
    je ticket_2
    
    sub al,'0'
    mov bl,al
    mov ax,di
    mov cx,10
    mul cx
    add ax,bx
    mov di,ax
    jmp ticket_1

ticket_2:
    
    lea dx,t1
    mov ah,9
    int 21h

    xor si,si
    
    mov ah,1
    int 21h
    cmp al,13
    je total_p
    
    sub al,'0'
    mov bl,al
    mov ax,si
    mov cx,10
    mul cx
    add ax,bx
    mov si,ax
    jmp ticket_2

total_p:
    sub di,si


    ;Exit Program
    mov ah,4ch
    int 21h

main endp
end main