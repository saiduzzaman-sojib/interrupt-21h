
;Input : 5
;Output:
;*
;**
;***
;****
;*****
;Total stars = 15

.model small
.stack 100h
.data

rows db 13,10, "Enter number of rows : $"
total db 13,10, "Total stars = $"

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
     mov si,1
     xor di,di

     outer_loop: ;line create
     mov cx,si

     inner_loop: ;character print
     mov dl,'*'
     mov ah,2
     int 21h

     inc di
     loop inner_loop

     ;print new line
     mov ah,2
     mov dl,13
     int 21h
     mov dl,10
     int 21h

     inc si
     cmp si,bx
     jbe outer_loop

     ;print total message
     lea dx,total
     mov ah,9
     int 21h

     ;convert total into decimal
     mov ax,di
     mov bx,10
     xor dx,dx
     div bx

     push dx

     cmp ax,0
     je print_ones

     add al,'0'
     mov dl,al
     mov ah,2
     int 21h

     print_ones:
     pop dx
     add dl,'0'
     mov ah,2
     int 21h

     exit:
     mov ah,4ch
     int 21h

     main endp
end main
