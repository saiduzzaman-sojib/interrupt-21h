;practce problem 1
;Enter First ticket price : 25
;Enter Second ticket price : 34
;Total ticket price : 59

;hw
;Total digit : 2
;After Swapping : 95 
.model small
.stack 100h 
.data 

t1 db 13,10, "enter 1st ticket price : $" 
t2 db 13,10, "enter 2st ticket price : $"
total db 13,10, "Totla Ticket Price : $"   
buffer db 6 dup(?)  ;dup means duplicate

.code

main proc
     mov ax, @data
     mov ds, ax  

     lea dx,t1
     mov ah,9
     int 21h  

     ;mov di,0   
     xor di,di ;viva question di,o are similiar to this line       

     ticket_1:   ;1st ticket price input 
     mov ah,1
     int 21h    
     ;enter =13 ,newl,2 ,al
     cmp al,13
     je second_price

     ;else
     ;25 = 2 * 10^1 + 5*10^0 = 20+5=25
     sub al,'0'  ;decimal convert
     mov bl,al   ;decimal base
     mov ax,di
     mov cx,10
     mul cx ;multiplier 
     add ax,bx ;ine's place + ten's place
     mov di,ax ;store multidigit
     jmp ticket_1

     second_price:  
     lea dx,t2
     mov ah,9
     int 21h   

     ;mov si,0
     xor si,si ;viva question di,o are similiar to this line       

     ticket_2:   ;2nd ticket price input 
     mov ah,1
     int 21h    
     ;enter =13 ,newl,2 ,al
     cmp al,13
     je total_price

     ;else
     ;25 = 2 * 10^1 + 5*10^0 = 20+5=25
     sub al,'0'  ;decimal convert
     mov bl,al   ;decimal base
     mov ax,si
     mov cx,10
     mul cx ;multiplier 
     add ax,bx ;ine's place + ten's place
     mov si,ax ;store multidigit
     jmp ticket_2  

     total_price:
     add di,si
     mov ax,di 

     lea bx,buffer+5
     mov cx,0    ;digit counter  

     store_total: 
     xor dx,dx ; memory reset    

     mov si,10
     div si ;divisor 
     add dl,'0'
     ;mov [bx],dl ;memory address    

     dec bx  
     push dx 
     inc cx
     cmp ax,0 

     jne store_total  

     lea dx,total
     mov ah,9
     int 21h   

     print_total:
     pop dx
     mov ah,2 
     int 21h  
     inc bx
     loop print_total  ;cx==0 loop break   
     jmp exit

     ;viva question 65535+1 korle 0 asbe karon abr 0 thake start hbe   
     ;bp value store korar jnno bp use korte hbe (digit saver)
     ;xchg =exchange=swap
     ;mov di,ax korbo swap korar jnno 

     exit :
     mov ah, 4ch
     int 21h
     main endp

end main