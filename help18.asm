.model small
.stack 64
clearscreen macro 
    mov ax, 3
    int 10h
endm
.data

loginmsg1 db 10,13,'Login to proceed:$'
loginmsg2 db 10,13,'Enter your name: $'
loginmsg3 db 10,13,'Enter your password: $'
loginmsg4 db 10,13,'Invalid name!$'
loginmsg5 db 10,13,'Invalid password!$'
loginmsg6 db 10,13,'You have successfully logged in!$'

main1 db 10,13,'** Main Menu **'
db 10,13,"1. Travel Insurance"
db 10,13,"2. Pet Insurance"
db 10,13,"3. House Insurance"
db 10,13,"4. Log Out$"
main2 db 10,13,'Enter your selection: $'
main3 db 10,13,'** Travel Insurance **$'
main4 db 10,13,'Enter travel days(0 - Exit): $'
main5 db 10,13,10,13,'** Select Risk Level **'
db 10,13,'1. No Risk'
db 10,13,'2. Light'
db 10,13,'3. Medium'
db 10,13,'4. Heavy$'
main6 db 10,13,'Enter your age: $'
main7 db 10,13,'Do you want to add premium (Y/N)? $'
main8 db 10,13,'** Travel Insurance Summary **$'
main9 db 10,13,'Travel Day: $'
main10 db 10,13,'Risk Level: $'
main11 db 10,13,'Age: $'
main12 db 10,13,'Premium: $'
main13 db 10,13,'Total Price: RM$'
main14 db 10,13,'Press any key to continue$'

error1 db 10,13,'Invalid selection!$'

level1 db 'No Risk$'
level2 db 'Light$'
level3 db 'Medium$'
level4 db 'Heavy$'
premium1 db 'Yes$'
premium2 db 'No$'

username db 'admin$'
password db 'hello123$'

usernameinput db 50 dup('$')
passwordinput db 50 dup('$')

travelbasecost db 100
travelagecost dw 10,20,30
travelpremiumcost dw 30
travellevel dw 0
travelday dw 0
travelage dw 0 
travelpremium dw 0
traveltotal dw 0 
traveltotalcent dw 0
tempnum dw 0

traveldayinput db 5 dup ('$')
travelageinput db 5 dup('$')
multiply db 1,10,100

.code
main proc
    mov ax,@data
    mov ds,ax

    loginagain:
    clearscreen
    call login

    mainques:
    clearscreen
    lea dx,main1 
    mov ah,09h 
    int 21h 

    mainask:
    lea dx,main2 
    int 21h 

    mov ah,01h 
    int 21h 

    cmp al,'1'
    je travelmenu
    cmp al,'2'
    ;je petmenu
    cmp al,'3'
    ;je housemenu 
    cmp al,'4'
    je loginagain
    lea dx,error1
    mov ah,09h 
    int 21h 
    jmp mainask

    mov ax,4c00h
    int 21h
main endp
travelmenu proc 
    clearscreen
    lea dx,main3 
    mov ah,09h 
    int 21h 

    inputDay:
    lea dx,main4 
    mov ah,09h
    int 21h 

    lea dx,traveldayinput
    mov ah,0ah 
    int 21h 
    cmp traveldayinput+1,0
    je inputDay
    cmp traveldayinput+1,1
    jne continueDay
    cmp traveldayinput+2,'0'
    jne continueDay
    jmp mainques

    continueDay:
    lea si,traveldayinput+2
    xor ch,ch
    mov cl,traveldayinput+1
    call string_number
    cmp tempnum,0 
    je inputDay
    mov ax,tempnum
    mov travelday,ax
    mov tempnum,0
    
    lea dx,main5 
    mov ah,09h
    int 21h 
    inputlevel:
    lea dx,main2
    mov ah,09h 
    int 21h 

    mov ah,01h
    int 21h 
    cmp al,'1'
    jl inputlevel
    cmp al,'4'
    ja inputlevel
    xor ah,ah
    sub al,'0'
    mov travellevel,ax

    inputage:
    lea dx,main6
    mov ah,09h 
    int 21h
    lea dx,travelageinput 
    mov ah,0ah
    int 21h 
    cmp travelageinput+1,0
    je inputage
    cmp travelageinput+1,1
    jne continueage
    cmp travelageinput+2,'0'
    jne continueage
    jmp mainques

    continueage:
    lea si,travelageinput+2
    xor ch,ch
    mov cl,travelageinput+1
    call string_number
    cmp tempnum,0 
    je inputage
    mov ax,tempnum
    mov travelage,ax
    mov tempnum,0

    inputpremium:
    lea dx,main7
    mov ah,09h
    int 21h 

    mov ah,01h 
    int 21h 

    cmp al,'Y'
    je addpremium 
    cmp al,'y'
    je addpremium 
    jmp skippremium

    addpremium:
    mov ax,travelpremiumcost
    mov travelpremium,ax

    skippremium:
    call travel_calculate

    lea dx,main8 
    mov ah,09h 
    int 21h 
    
    lea dx,main9 
    int 21h 

    mov ax,travelday
    call display_number

    lea dx,main10 
    mov ah,09h 
    int 21h 

    cmp travellevel,1 
    je printlevel1
    cmp travellevel,2
    je printlevel2
    cmp travellevel,3
    je printlevel3
    cmp travellevel,4
    je printlevel4

    printlevel1:
    lea dx,level1 
    mov ah,09h 
    int 21h 
    jmp doneprintlevel

    printlevel2:
    lea dx,level2
    mov ah,09h 
    int 21h 
    jmp doneprintlevel

    printlevel3:
    lea dx,level3
    mov ah,09h 
    int 21h 
    jmp doneprintlevel

    printlevel4:
    lea dx,level4
    mov ah,09h 
    int 21h 

    doneprintlevel:
    lea dx,main11 
    int 21h 

    mov ax,travelage
    call display_number

    lea dx,main12 
    mov ah,09h
    int 21h 

    cmp travelpremium,0
    jne printpremium
    lea dx,premium2
    mov ah,09h
    int 21h
    jmp doneprintpremium

    printpremium:
    lea dx,premium1
    mov ah,09h
    int 21h

    doneprintpremium:
    lea dx,main13
    mov ah,09h 
    int 21h 
    mov ax,traveltotal
    call display_number
    mov dl,'.'
    mov ah,02h
    int 21h 
    mov ax,traveltotalcent
    call display_number
    lea dx,main14
    mov ah,09h 
    int 21h 
    mov ah,01h
    int 21h
    jmp mainques
    ret
travelmenu endp 
travel_calculate proc 
    cmp travellevel,1 
    je risk1 
    cmp travellevel,2 
    je risk2 
    cmp travellevel,3 
    je risk3 
    cmp travellevel,4
    je risk4 

    risk2:
    xor dx,dx
    mov ax,travelday
    add traveltotal,ax
    add traveltotalcent,dx
    jmp endtravelcalculate

    risk1:
    xor dx,dx
    mov ax,travelday
    mov bx,10
    mul bx 
    mov bx,8
    mul bx 
    mov bx,100
    div bx
    add traveltotal,ax
    add traveltotalcent,dx
    jmp endtravelcalculate

    risk3:
    xor dx,dx
    mov ax,travelday
    mov bx,10
    mul bx 
    mov bx,12
    mul bx 
    mov bx,100
    div bx
    add traveltotal,ax
    add traveltotalcent,dx
    jmp endtravelcalculate

    risk4:
    xor dx,dx
    mov ax,travelday
    mov bx,10
    mul bx 
    mov bx,15 
    mul bx 
    mov bx,100
    div bx
    add traveltotal,ax
    add traveltotalcent,dx
    jmp endtravelcalculate

    endtravelcalculate:
    xor dx,dx
    mov ax,traveltotal
    xor bh,bh
    mov bl,travelbasecost
    mul bx 
    mov traveltotal,ax
    mov ax,traveltotalcent
    xor bh,bh
    mov bl,travelbasecost
    mul bx 
    cmp ax,100
    jae subtracttravelcent
    mov traveltotalcent,ax
    jmp calculateage

    subtracttravelcent:
    mov bx,100
    div bx 
    add traveltotal,ax 
    mov traveltotalcent,dx

    calculateage:
    cmp travelage,70
    jae addage1
    cmp travelage,30
    jae addage2 
    cmp travelage,0 
    jae addage3

    addage1:
    mov ax,travelagecost[4]
    add traveltotal,ax 
    jmp calculatepremium
    addage2:
    mov ax,travelagecost[2]
    add traveltotal,ax 
    jmp calculatepremium
    addage3:
    mov ax,travelagecost[0]
    add traveltotal,ax 
    calculatepremium:
    mov ax,travelpremium
    add traveltotal,ax

    ret
travel_calculate endp
string_number proc 
    ;need define the word length
    ;need load address to si 
    mov di,cx
    dec di
    cmp cx,4
    jne threedigit
    xor ah,ah
    mov al,[si]
    cmp al,'0'
    jl errorinput
    cmp al,'9'
    ja errorinput
    sub al,'0'
    xor bh,bh
    mov bl,multiply[di]
    mul bx 
    dec di
    inc si
    dec cx
    add tempnum,ax 

    threedigit:
    cmp cx,3
    jne twodigit
    xor ah,ah
    mov al,[si]
    cmp al,'0'
    jl errorinput
    cmp al,'9'
    ja errorinput
    sub al,'0'
    xor bh,bh
    mov bl,multiply[di]
    mul bx 
    dec di
    inc si
    dec cx
    add tempnum,ax 

    twodigit:
    cmp cx,2
    jne onedigit
    xor ah,ah
    mov al,[si]
    cmp al,'0'
    jl errorinput
    cmp al,'9'
    ja errorinput
    sub al,'0'
    xor bh,bh
    mov bl,multiply[di]
    mul bx 
    dec di
    inc si
    dec cx
    add tempnum,ax 

    onedigit:
    cmp cx,1
    jne notdigit
    xor ah,ah
    mov al,[si]
    cmp al,'0'
    jl errorinput
    cmp al,'9'
    ja errorinput
    sub al,'0'
    xor bh,bh
    mov bl,multiply[di]
    mul bx 
    dec di
    inc si
    dec cx
    add tempnum,ax 

    notdigit:
    ret
    errorinput:
    mov tempnum,0
    ret
string_number endp
display_number proc
    ;load number to ax
    push ax
    push bx
    push cx
    push dx

    cmp ax, 0
    jne pn_continue
    mov dl, '0'
    mov ah, 02h
    int 21h
    jmp pn_done

pn_continue:
    xor cx, cx     
    mov bx, 10

pn_divide_loop:
    xor dx, dx
    div bx         
    push dx         
    inc cx
    cmp ax, 0
    jne pn_divide_loop

pn_print_loop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop pn_print_loop

pn_done:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
display_number endp
login proc 
    lea dx,loginmsg1 
    mov ah,09h 
    int 21h 

    inputName:
    lea dx,loginmsg2 
    mov ah,09h
    int 21h 

    lea dx,usernameinput
    mov ah,0ah 
    int 21h 

    lea si,username 
    lea di,usernameinput+2 
    cmp usernameinput+1,5 
    jne wrongname
    mov cx,5
    comparenameloop:
    mov al,[si]
    cmp [di],al 
    jne wrongname
    inc si
    inc di 
    loop comparenameloop
    jmp inputPassword
    wrongname:
    lea dx,loginmsg4
    mov ah,09h 
    int 21h 
    jmp inputName

    inputPassword:
    lea dx,loginmsg3 
    mov ah,09h
    int 21h 

    lea dx,passwordinput
    mov ah,0ah 
    int 21h 

    lea si,password 
    lea di,passwordinput+2 
    cmp passwordinput+1,8
    jne wrongpw
    mov cx,8
    comparepwloop:
    mov al,[si]
    cmp [di],al 
    jne wrongpw
    inc si
    inc di 
    loop comparepwloop
    jmp successlogin
    wrongpw:
    lea dx,loginmsg5
    mov ah,09h 
    int 21h 
    jmp inputPassword

    successlogin:
    lea dx,loginmsg6
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h
    ret
login endp
end main