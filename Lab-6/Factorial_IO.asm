
; Input factorial digit : 5
; Output Factorial : 120
; Fact digit Count : 3
; Multi digit store in buffer (array)

.model small
.stack 100h

.data
n dw ?
str db 13,10,"Input fact digit : $"
output db 13,10,"Output Factorial : $"
count_msg db 13,10,"Fact digit Count : $"
buffer db 6 dup(?)
count db ?

.code

main proc
     mov ax, @data
     mov ds, ax

     ; Input factorial digit
     lea dx,str
     mov ah,9
     int 21h

     mov ah,1
     int 21h

     sub al,'0'
     mov ah,0
     mov n,ax

     ; Factorial calculation
     mov ax,1
     mov cx,n

     cmp cx,1
     jle fact_done

     mov ax,n
     dec n

fact_loop:
     mul n
     dec n
     dec cx
     cmp cx,1
     jne fact_loop

fact_done:

     ; Output factorial message
     lea dx,output
     mov ah,9
     int 21h

     ; Store multi digit in buffer
     mov cx,0
     lea si,buffer+5

store_factorial:
     xor dx,dx
     mov bx,10
     div bx
     add dl,'0'
     dec si
     mov [si],dl
     inc cx

     cmp ax,0
     jne store_factorial

     mov count,cl

print_factorial:
     mov dl,[si]
     mov ah,2
     int 21h
     inc si
     loop print_factorial

     ; Print factorial digit count
     lea dx,count_msg
     mov ah,9
     int 21h

     mov dl,count
     add dl,'0'
     mov ah,2
     int 21h

exit:
     mov ah,4ch
     int 21h

main endp
end main
