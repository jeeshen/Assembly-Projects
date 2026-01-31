;TEST

.MODEL SMALL        ;set the memory size
.DATA               ;specify the data segment
msgStart db 0ah, 0dh, "Welcome to Gadget Store$"
log1 db 0ah, 0dh, "Please Enter Login Name: $"
log2 db 0ah, 0dh, "Please Enter Password: $"
log3 db 0ah, 0dh, "Access Granted. $"
log4 db 0ah, 0dh, "Access Denied. $"
exitMsg db 0ah, 0dh, "Goodbye! $"

;Display Menu
msgMenu db 0ah, 0dh, "----[Gadget Menu]----- $"
prompt db 0ah, 0dh, "Enter your choice: $"
opt1 db 0ah, 0dh, "[1] Add Items for sale $"
opt2 db 0ah, 0dh, "[2] Add Items in Inventory $"
opt3 db 0ah, 0dh, "[3] Member point $"
logOut db 0ah, 0dh, "[5] Log Out of System $"

;Display Add Item into Inventory
msg1 db 0dh, 0ah, "-------[Gadget Menu]-------$"
msg2 db 0dh, 0ah, "[1] Add Order$"
msg3 db 0dh, 0ah, "[2] Display Items$"
msg4 db 0dh, 0ah, "[3] Search Items$"
msg5 db 0dh, 0ah, "[4] Modify Items$"
msg6 db 0dh, 0ah, "[5] Delete Items$"
msg7 db 0dh, 0ah, "[6] Exit$"
msgA db 0dh, 0ah, "Thank you$"

point1 db 0dh, 0ah, "-------[Point Menu]-------$"
point2 db 0dh, 0ah, "[1] View Customer Point$"
point3 db 0dh, 0ah, "[2] Add Customer Point$"
point4 db 0dh, 0ah, "[3] Redeem Point$"
point5 db 0dh, 0ah, "[4] Exit$"

; User prompts
msg8 db 0dh, 0ah, "Enter your choice: $"
    
;Add items
msgS1 db 0dh, 0ah, "Enter Product Name: $"
msgS2 db 0dh, 0ah, "Enter Quantity: $"
msgS3 db 0dh, 0ah, "Enter Price: RM$"
msgS4 db 0dh,0ah,"Do you want to continue? (y/n): $" 

;Display items
msgD1 db 0dh, 0ah, "List Of Items:$"
msgD2 db 0dh, 0ah,    "===========================================================$"
msgD3 db 0dh, 0ah,    "                       ITEMS                   $"
msgD4 db 0dh, 0ah,    "===========================================================$"
    
;input
total_cart db 100 dup ("$")
total_length_cart dw 0
productName db 20 dup ("$")
productQuantity db 20 dup ("$")
productPrice db 20 dup ("$")
optionMain db 0

enterOpt db 0ah, 0dh, "Enter choice: $"

INPUT1 LABEL BYTE
MAX1 DB 20
ACT1 DB 0
LOGIN DB 20 DUP ("?")   ;LOGIN = 20 Bit

INPUT2 LABEL BYTE
MAX2 DB 20
ACT2 DB 0
PASSWD DB 20 DUP ("?")     ;PASSWORD = 20 Bit 

LOGIN_SYS db "james"
PASSWD_SYS db "12345"
inputMain db 0        
inputA db 0  

;add
productCount db 0
productName1 db 50 dup('$')
productName2 db 50 dup('$')
productName3 db 50 dup('$')
productName4 db 50 dup('$')
productName5 db 50 dup('$')
productQuantity1 db 0 
productQuantity2 db 0
productQuantity3 db 0
productQuantity4 db 0
productQuantity5 db 0
productPrice1 db 0
productPrice2 db 0
productPrice3 db 0
productPrice4 db 0
productPrice5 db 0

multiply db 1,10,100
TEMPNUM dw 0

qtyError db "Invalid quantity!$"
addnewmsg1 db 10,13,'You have successfully added $'
addnewmsg2 db ' x $'
addnewmsg3 db ' with the price of $'

prodnamed db 10,13,"Product name: $"
prodquantity db 10,13,"Product quantity: $"
prodprice db 10,13,"Product price: $"
noprod db 10,13,"No product found!$"
pressany db 10,13,"Press any key to proceed$"
enterdelete db 10,13,'Enter product name you want to delete (0-exit): $'
deleteinput db 50 dup('$')
suredelete db 10,13,'Are you sure you want to delete following?$'
successdelete db 10,13,'You have successfully deleted the product!$'
inputOrder db 50 dup('$')
enteradd db 10,13,'Enter product name to add to cart (0-Exit): $'
cartselect db 0
enterqty db 10,13,'Enter quantity to wish to add (Exceed Max - Exit): $'
cartqty db 10 dup('$')  
nenoughQty db 10,13,"Not enough stock to add to cart!$"
continueaddd db 10,13,"Do you want to continue add (Y/N)? $"
nochoice db 10,13,"Invalid selection!$"
carttotalmsg db 10,13,'Total In Cart: RM$'
cartmsg1 db 0dh, 0ah,    "===========================================================$"
cartmsg2 db 0dh, 0ah,    "                       CART                  $"
cartmsg3 db 0dh, 0ah,    "===========================================================$"
memberid db "12345$"
memberask db 10,13,"Do you have membership (Y/N)? $"
memberaskid db 10,13,"Enter your member id: $"
wrongid db 10,13,"Invalid member id!$"
qualifymember db 10,13,'You are qualified for membership discount!$'
memberinput db 30 dup('$')
memberdiscountdisplay db 10,13,"Member discount: -RM$"
totalpaymsg db 10,13,'Total Payment: RM$'
taxtotal db 10,13,'8% SST TAX: RM$'
enterpayment db 10,13,'Enter your payment amount: $'
paymentinput db 20 dup ('$')
invalidpayment db 10,13,'Insufficient pay amount!$'
successpay db 10,13,'You have successfully paid!$'
balancemsg db 10,13,'Balance: RM$'
memberpointmsg db 10,13,'Member point obtained: $'
thankyou db 10,13,'Thanks for supporting!$'
pointmsg1 db 0dh, 0ah,    "===========================================================$"
pointmsg2 db 0dh, 0ah,    "                       POINT                  $"
pointmsg3 db 0dh, 0ah,    "===========================================================$"
pointmsg4 db 10,13,'Current points: $'
pointmsg5 db 10,13,'How many points do you want to add? $'
pointinput db 10 dup ('$')
pointmsg6 db 10,13,'You have successfully added member point!$'
pointmsg7 db 10,13,10,13,'1. Redeem 10 point to 1 ringgit discount$'
pointmsg8 db 10,13,'2. Exit$'
pointmsg9 db 10,13,'You have successfully redeem 1 ringgit discount using 10 points!$'
pointmsg10 db 10,13,'You do not have enough point to redeem discount$'
pointmsg11 db 10,13,'Member point discount: -RM$'
searchmsg1 db 10,13,'Enter product name you want to search: $'
searchinput db 50 dup('$')
searchmsg2 db 10,13,'From searching we found:$'
searchmsg3 db 10,13,'No product to be searched!$'
modifymsg1 db 10,13,'Enter product name to modify(0- exit): '
modifyinput db 50 dup('$')
modifymsg2 db 10,13,'You have successfully modified the product!$'
addmsg4 db 10,13,'You cannot have more than 5 products!$'
invoice1 db 0dh, 0ah,    "===========================================================$"
invoice2 db 0dh, 0ah,    "                       INVOICE                  $"
invoice3 db 0dh, 0ah,    "===========================================================$"
invoice4 db 10,13,'You have ordered:$'

;storage 
cart_data db 5 dup (0)
totalprice dw 0
memberdiscount dw 0
tax_total dw 0 
tax_total_cent dw 0 
finalpayment dw 0 
finalpaymentCent dw 0
paymentamount dw 0
balanceamount dw 0 
balanceamountcent dw 0
memberpoint dw 0 
pointdiscount dw 0
newqty dw 0 
newprice dw 0
newname db 50 dup('$')
test2 db 0
.CODE               ;specify the code segment
MAIN PROC           ;Start main procedure

MOV AX, @DATA  ;Link the data segment and code segment together
MOV DS, AX

;Display Menu
LEA DX, msgStart
MOV AH, 09H
INT 21H

;-------Display Login Menu

LEA DX,LOG1 ;Display msg1 (Login Name)
MOV AH,09H
INT 21H

;--------Receive Login Name

LEA DX, INPUT1
MOV AH, 0AH         ;User Enter "james" ACT1 = "5"
INT 21H             ;LOGIN = james???????????????

;-------Display Password Menu
LEA DX,LOG2 ;Display msg1 (Login Password)
MOV AH,09H
INT 21H

;--------Receive Login Password
LEA DX, INPUT2
MOV AH, 0AH         ;User Enter "12345" ACT1 = "5"
INT 21H             ;PASSWD = 12345???????????????


;---------Login Name Validation

    MOV AL, ACT1
    CMP AL,5
    JE check_now1
    JMP not_ok1
    
check_now1:
    MOV CX, 0           ;Reset CX = 0000
    MOV CL, ACT1        ;CX = 0005
    LEA SI, LOGIN       ;Load Starting Address of LOGIN => 'j'
    LEA DI, LOGIN_SYS   ;Load Starting Address of LOGIN_SYS => 'j'

    validate_next1:
    
    MOV AL, [SI]        ;AL= 'j'
    MOV BL, [DI]        ;BL = 'j', [] = Extract Content
    CMP AL,BL           ;Compare AL and BL
    JE ok1            ;JE = Jump If Equal
    JMP not_ok1          ;Jump to "not_ok"
    
    
ok1:
    INC SI              ;Next address for LOGIN => 'a'
    INC DI              ;Next address for LOGIN_SYS => 'a'
    LOOP validate_next1
    JMP validate_passwd   


not_ok1:
;------------------------Display MSG3 (Access Granted)
    LEA DX, log4       
    MOV AH, 09H         
    INT 21H   
    JMP exit
    
    
validate_passwd:
    MOV AL, ACT2
    CMP AL,5
    JE check_now
    JMP not_ok
    
check_now:
    MOV CX, 0           ;Reset CX = 0000
    MOV CL, ACT2        ;CX = 0005
    LEA SI, PASSWD      ;Load Starting Address of LOGIN => 'j'
    LEA DI, PASSWD_SYS   ;Load Starting Address of LOGIN_SYS => 'j'

    validate_next:
    
    MOV AL, [SI]        ;AL= 'j'
    MOV BL, [DI]        ;BL = 'j', [] = Extract Content
    CMP AL,BL           ;Compare AL and BL
    JE ok               ;JE = Jump If Equal
    JMP not_ok          ;Jump to "not_ok"
    
    
ok:
    INC SI              ;Next address for LOGIN => 'a'
    INC DI              ;Next address for LOGIN_SYS => 'a'
    LOOP validate_next
    
    ;------------------------Display MSG3 (Access Granted)
    LEA DX,log3
    MOV AH,09H
    INT 21H
    JMP menu         
    

not_ok:
    ;------------------------Display MSG4 (Access Denied)
    LEA DX, MSG4       
    MOV AH, 09H         
    INT 21H
    
;----Display menu if access Granted

menu:
    ;----Next Line
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H 
    MOV DL, 0AH
    INT 21H

    LEA DX, msgMenu ;Display Starting
    MOV AH, 09H
    INT 21H
    
    ;---Option Display
    LEA DX, opt1
    INT 21H
    
    LEA DX, opt2
    INT 21H
    
    lea dx,opt3 
    int 21h 

    LEA DX, logOut
    INT 21H
    
    ;Prompt user to enter selection
    LEA DX, prompt
    INT 21H
    
    ;Receive main menu option
    MOV AH,01H
    INT 21H
    SUB AL, 30H     ;Enter "1" AL = 31H, AL = 31H-30H = 1
    MOV inputMain, AL
    
    MOV AH, 02H       ;Next line
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    
    CMP inputMain, 1
    JE items
    
    CMP inputMain, 2
    je menu_add_items
    
    cmp inputMain,3 
    je menu_memberpointmenu 
    
    CMP inputMain, 5
    je menu_exit

    lea dx,nochoice
    mov ah,09H
    int 21h
    jmp menu
    
    menu_memberpointmenu:
    call memberpointmenu
    menu_exit:
    jmp exit

    menu_add_items:
    jmp add_items
items:
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H 
    MOV DL, 0AH
    INT 21H
    
    LEA DX, msg1
    MOV AH, 09H
    INT 21H
    
    LEA DX, msg2
    INT 21H
    
    LEA DX, msg3
    INT 21H
    
    LEA DX, msg4
    INT 21H
    
    LEA DX, msg5
    INT 21H
    
    LEA DX, msg6
    INT 21H
    
    LEA DX, msg7
    INT 21H
    
    LEA DX, msg8
    INT 21H

    ;Receive menu choice
    MOV AH, 01H
    INT 21H
    SUB AL, 30h         
    MOV optionMain, AL  
    
    again:
    MOV AH, 02H       ;Next line
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    ;JE add_items  


    CMP optionMain, 1
    JE items_add_order
    
    CMP optionMain, 2
    je items_display_items
    
    CMP optionMain, 3
    JE search_items
    
    CMP optionMain, 4
    JE jmp_modify_items
    
    CMP optionMain, 5
    JE jmp_delete_items
    
    CMP optionMain, 6
    jmp menu ;can't return to menu

    items_add_order:
    call add_orders
    items_display_items:
    call display_items
    lea dx,pressany
    mov ah,09H
    int 21h
    mov ah,01h 
    int 21h
    jmp items

    jmp_modify_items:
    jmp modify_items

    jmp_delete_items:
    jmp delete_items
search_items:     ;pending
    cmp productName5[0],'$'
    jne askSearch
    cmp productName4[0],'$'
    jne askSearch
    cmp productName3[0],'$'
    jne askSearch
    cmp productName2[0],'$'
    jne askSearch
    cmp productName1[0],'$'
    jne askSearch
    lea dx,searchmsg3
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h
    jmp items
    searchitem_items:
    jmp items
    askSearch:
    lea dx,searchmsg1
    mov ah,09h 
    int 21h 

    lea dx,searchinput 
    mov ah,0ah 
    int 21h 

    cmp searchinput+1, 0
    je search_items 
    cmp searchinput+1,1
    jne compareSearchProd1
    cmp searchinput+2,'0'
    je searchitem_items

    compareSearchProd1:
    lea si,searchinput+2 
    lea di,productName1 
    xor ch,ch
    mov cl,searchinput+1
    compareSearchProdLoop1:
    mov al,[si]
    cmp [di],al
    jne compareSearchProd2 
    inc SI
    inc di  
    loop compareSearchProdLoop1 
    lea dx,searchmsg2
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName1
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity1
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice1
    call PRINT_NUMBER
    mov ah,01h  
    int 21h
    jmp items

    compareSearchProd2:
    lea si,searchinput+2 
    lea di,productName2
    xor ch,ch
    mov cl,searchinput+1
    compareSearchProdLoop2:
    mov al,[si]
    cmp [di],al
    jne compareSearchProd3
    inc SI
    inc di  
    loop compareSearchProdLoop2
    lea dx,searchmsg2
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName2
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity2
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice2
    call PRINT_NUMBER
    mov ah,01h  
    int 21h
    jmp items

    compareSearchProd3:
    lea si,searchinput+2 
    lea di,productName3
    xor ch,ch
    mov cl,searchinput+1
    compareSearchProdLoop3:
    mov al,[si]
    cmp [di],al
    jne compareSearchProd4
    inc SI
    inc di  
    loop compareSearchProdLoop3
    lea dx,searchmsg2
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName3
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity3
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice3
    call PRINT_NUMBER
    mov ah,01h  
    int 21h
    jmp items

    compareSearchProd4:
    lea si,searchinput+2 
    lea di,productName4
    xor ch,ch
    mov cl,searchinput+1
    compareSearchProdLoop4:
    mov al,[si]
    cmp [di],al
    jne compareSearchProd5
    inc SI
    inc di  
    loop compareSearchProdLoop4
    lea dx,searchmsg2
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName4
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity4
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice4
    call PRINT_NUMBER
    mov ah,01h  
    int 21h
    jmp items

    compareSearchProd5:
    lea si,searchinput+2 
    lea di,productName5
    xor ch,ch
    mov cl,searchinput+1
    compareSearchProdLoop5:
    mov al,[si]
    cmp [di],al
    jne notfoundsearch
    inc SI
    inc di  
    loop compareSearchProdLoop5
    lea dx,searchmsg2
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName5
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity5
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice5
    call PRINT_NUMBER
    mov ah,01h  
    int 21h
    jmp items

    notfoundsearch:
    lea dx,noprod
    mov ah,09h 
    int 21h 
    jmp items

modify_items:     ;pending
    call display_items
    cmp productName5[0],'$'
    jne askModify
    cmp productName4[0],'$'
    jne askModify
    cmp productName3[0],'$'
    jne askModify
    cmp productName2[0],'$'
    jne askModify
    cmp productName1[0],'$'
    jne askModify
    mov ah,01H
    int 21h
    jmp items

    modifyitem_items:
    jmp items
    askModify:
    lea dx,modifymsg1
    mov ah,09H
    int 21h
    lea dx,modifyinput
    mov ah,0Ah 
    int 21h 
    cmp modifyinput+1, 0
    je modify_items 
    cmp modifyinput+1,1
    jne compareModifyProd1
    cmp modifyinput+2,'0'
    je modifyitem_items


    compareModifyProd1:
    lea si,modifyinput+2 
    lea di,productName1
    xor ch,ch
    mov cl,modifyinput+1
    compareModifyProdLoop1:
    mov al,[si]
    cmp [di],al
    jne jmp_compareModifyProd2
    inc SI
    inc di  
    loop compareModifyProdLoop1
    LEA DX, MSGS1            
    MOV AH, 09H
    INT 21H
    jmp conModify1

    jmp_compareModifyProd2:
    jmp compareModifyProd2
    jmp_modify_items1:
    jmp modify_items

    conModify1:
    LEA DX, productName 
    MOV AH, 0AH          
    INT 21H
    cmp productName+1,0 
    je jmp_modify_items1
    lea si,productName1 
    call cleardata 
    xor ch,ch
    mov cl,productName+1
    lea si,productName+2 
    lea di,productName1 
    storeProdName1:
    mov al,[si]
    mov [di],al
    inc si  
    inc di 
    loop storeProdName1

    modify_item_qty1:
    LEA DX, MSGS2             
    MOV AH, 09H
    INT 21H
    
    LEA DX, productQuantity  
    MOV AH, 0AH
    INT 21H
    cmp productQuantity+1,0 
    je modify_item_qty1
    lea si,productQuantity+2 
    mov cl,productQuantity+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productQuantity1,al
    mov tempnum,0 

    modify_item_price1:
    LEA DX, MSGS3             ;asking quantity
    MOV AH, 09H
    INT 21H

    LEA DX, productPrice  ;receive quantity
    MOV AH, 0AH
    INT 21H
    call storePrice
    cmp productPrice+1,0 
    je modify_item_price1
    call storePrice
    cmp productPrice+1,0 
    je modify_item_qty1
    lea si,productPrice+2
    mov cl,productPrice+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productPrice1,al
    mov tempnum,0 

    lea dx,modifymsg2
    mov ah,09h 
    int 21h 
    jmp items

    compareModifyProd2:
    lea si,modifyinput+2 
    lea di,productName2
    lea si,productName2
    call cleardata 
    xor ch,ch
    mov cl,modifyinput+1
    compareModifyProdLoop2:
    mov al,[si]
    cmp [di],al
    jne jmp_compareModifyProd3
    inc SI
    inc di  
    loop compareModifyProdLoop2
    LEA DX, MSGS1            
    MOV AH, 09H
    INT 21H
    jmp conModify2

    jmp_compareModifyProd3:
    jmp compareModifyProd3
    jmp_modify_items2:
    jmp modify_items

    conModify2:
    LEA DX, productName 
    MOV AH, 0AH          
    INT 21H
    cmp productName+1,0 
    je jmp_modify_items2
    xor ch,ch
    mov cl,productName+1
    lea si,productName+2 
    lea di,productName2
    storeProdName2:
    mov al,[si]
    mov [di],al
    inc si  
    inc di 
    loop storeProdName2

    modify_item_qty2:
    LEA DX, MSGS2             
    MOV AH, 09H
    INT 21H
    
    LEA DX, productQuantity  
    MOV AH, 0AH
    INT 21H
    cmp productQuantity+1,0 
    je modify_item_qty2
    lea si,productQuantity+2 
    mov cl,productQuantity+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productQuantity2,al
    mov tempnum,0 

    modify_item_price2:
    LEA DX, MSGS3             ;asking quantity
    MOV AH, 09H
    INT 21H

    LEA DX, productPrice  ;receive quantity
    MOV AH, 0AH
    INT 21H
    call storePrice
    cmp productPrice+1,0 
    je modify_item_price2
    call storePrice
    cmp productPrice+1,0 
    je modify_item_qty2
    lea si,productPrice+2
    mov cl,productPrice+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productPrice2,al
    mov tempnum,0 

    lea dx,modifymsg2
    mov ah,09h 
    int 21h 
    jmp items

    compareModifyProd3:
    lea si,modifyinput+2 
    lea di,productName3
    xor ch,ch
    mov cl,modifyinput+1
    compareModifyProdLoop3:
    mov al,[si]
    cmp [di],al
    jne jmp_compareModifyProd4
    inc SI
    inc di  
    loop compareModifyProdLoop3
    LEA DX, MSGS1            
    MOV AH, 09H
    INT 21H
    jmp conModify3

    jmp_compareModifyProd4:
    jmp compareModifyProd4
    jmp_modify_items3:
    jmp modify_items

    conModify3:
    LEA DX, productName 
    MOV AH, 0AH          
    INT 21H
    cmp productName+1,0 
    je jmp_modify_items3
    lea si,productName3
    call cleardata 
    xor ch,ch
    mov cl,productName+1
    lea si,productName+2 
    lea di,productName3
    storeProdName3:
    mov al,[si]
    mov [di],al
    inc si  
    inc di 
    loop storeProdName3

    modify_item_qty3:
    LEA DX, MSGS2             
    MOV AH, 09H
    INT 21H
    
    LEA DX, productQuantity  
    MOV AH, 0AH
    INT 21H
    cmp productQuantity+1,0 
    je modify_item_qty3
    lea si,productQuantity+2 
    mov cl,productQuantity+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productQuantity3,al
    mov tempnum,0 

    modify_item_price3:
    LEA DX, MSGS3             ;asking quantity
    MOV AH, 09H
    INT 21H

    LEA DX, productPrice  ;receive quantity
    MOV AH, 0AH
    INT 21H
    call storePrice
    cmp productPrice+1,0 
    je modify_item_price3
    call storePrice
    cmp productPrice+1,0 
    je modify_item_qty3
    lea si,productPrice+2
    mov cl,productPrice+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productPrice3,al
    mov tempnum,0 

    lea dx,modifymsg2
    mov ah,09h 
    int 21h 
    jmp items
    
    compareModifyProd4:
    lea si,modifyinput+2 
    lea di,productName4
    xor ch,ch
    mov cl,modifyinput+1
    compareModifyProdLoop4:
    mov al,[si]
    cmp [di],al
    jne jmp_compareModifyProd5
    inc SI
    inc di  
    loop compareModifyProdLoop4
    LEA DX, MSGS1            
    MOV AH, 09H
    INT 21H
    jmp conModify4

    jmp_compareModifyProd5:
    jmp compareModifyProd5
    jmp_modify_items4:
    jmp modify_items

    conModify4:
    LEA DX, productName 
    MOV AH, 0AH          
    INT 21H
    cmp productName+1,0 
    je jmp_modify_items4
    lea si,productName4
    call cleardata 
    xor ch,ch
    mov cl,productName+1
    lea si,productName+2 
    lea di,productName4
    storeProdName4:
    mov al,[si]
    mov [di],al
    inc si  
    inc di 
    loop storeProdName4

    modify_item_qty4:
    LEA DX, MSGS2             
    MOV AH, 09H
    INT 21H
    
    LEA DX, productQuantity  
    MOV AH, 0AH
    INT 21H
    cmp productQuantity+1,0 
    je modify_item_qty4
    lea si,productQuantity+2 
    mov cl,productQuantity+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productQuantity4,al
    mov tempnum,0 

    modify_item_price4:
    LEA DX, MSGS3             ;asking quantity
    MOV AH, 09H
    INT 21H

    LEA DX, productPrice  ;receive quantity
    MOV AH, 0AH
    INT 21H
    call storePrice
    cmp productPrice+1,0 
    je modify_item_price4
    call storePrice
    cmp productPrice+1,0 
    je modify_item_qty4
    lea si,productPrice+2
    mov cl,productPrice+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productPrice4,al
    mov tempnum,0 

    lea dx,modifymsg2
    mov ah,09h 
    int 21h 
    jmp items

    compareModifyProd5:
    lea si,modifyinput+2 
    lea di,productName5
    xor ch,ch
    mov cl,modifyinput+1
    compareModifyProdLoop5:
    mov al,[si]
    cmp [di],al
    jne jmp_modifynotfound
    inc SI
    inc di  
    loop compareModifyProdLoop5
    LEA DX, MSGS1            
    MOV AH, 09H
    INT 21H
    jmp conModify5

    jmp_modifynotfound:
    jmp modifynotfound
    jmp_modify_items5:
    jmp modify_items

    conModify5:
    LEA DX, productName 
    MOV AH, 0AH          
    INT 21H
    cmp productName+1,0 
    je jmp_modify_items5
    lea si,productName5
    call cleardata 
    xor ch,ch
    mov cl,productName+1
    lea si,productName+2 
    lea di,productName5
    storeProdName5:
    mov al,[si]
    mov [di],al
    inc si  
    inc di 
    loop storeProdName5

    modify_item_qty5:
    LEA DX, MSGS2             
    MOV AH, 09H
    INT 21H
    
    LEA DX, productQuantity  
    MOV AH, 0AH
    INT 21H
    cmp productQuantity+1,0 
    je modify_item_qty5
    lea si,productQuantity+2 
    mov cl,productQuantity+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productQuantity5,al
    mov tempnum,0 

    modify_item_price5:
    LEA DX, MSGS3             ;asking quantity
    MOV AH, 09H
    INT 21H

    LEA DX, productPrice  ;receive quantity
    MOV AH, 0AH
    INT 21H
    call storePrice
    cmp productPrice+1,0 
    je modify_item_price5
    call storePrice
    cmp productPrice+1,0 
    je modify_item_qty5
    lea si,productPrice+2
    mov cl,productPrice+1
    call STRING_TO_NUMBER
    mov ax,tempnum 
    mov productPrice5,al
    mov tempnum,0 

    lea dx,modifymsg2
    mov ah,09h 
    int 21h 
    jmp items

    modifynotfound:
    lea dx,noprod
    mov ah,09h 
    int 21h 
    jmp items
delete_items:     ;pending
    call display_items
    cmp productName5[0],'$'
    jne askDelete
    cmp productName4[0],'$'
    jne askDelete
    cmp productName3[0],'$'
    jne askDelete
    cmp productName2[0],'$'
    jne askDelete
    cmp productName1[0],'$'
    jne askDelete
    mov ah,01H
    int 21h
    jmp items

    deleteitems_items:
    jmp items
    askDelete:
    lea dx,enterdelete
    mov ah,09H
    int 21h
    lea dx,deleteinput
    mov ah,0Ah 
    int 21h 
    cmp deleteinput+1, 0
    je delete_items 
    cmp deleteinput+1,1
    jne continueCompareDelete
    cmp deleteinput+2,'0'
    je deleteitems_items
    continueCompareDelete:
    mov cl,deleteinput+1 
    lea si,deleteinput+2
    lea di,productName1
    deleteCompare1:
    mov al,[si]
    cmp al,[di] 
    jne compareProd2 
    inc si 
    inc di  
    loop deleteCompare1 
    
    lea dx,suredelete
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
   mov ah,09h 
   int 21h 
   lea dx,productName1
   mov ah,09h 
   int 21h 
   lea dx,prodquantity
   int 21h 
   mov ah,0
   mov al,productQuantity1
   call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
   int 21h 
   mov ah,0
   mov al,productPrice1
   call PRINT_NUMBER
   call NEWLINE
    lea dx,enterOpt 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    cmp al,'Y'
    je deleteprod1 
    cmp al,'y'
    jne prod1_delete
    deleteprod1:
    lea si,productName1 
    call cleardata 
    mov productQuantity1,0 
    mov productPrice1,0

    lea dx,successdelete
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    prod1_delete:
    call items

    compareProd2:
    mov cl,deleteinput+1 
    lea si,deleteinput+2
    lea di,productName2
    deleteCompare2:
    mov al,[si]
    cmp al,[di] 
    jne compareProd3
    inc si 
    inc di  
    loop deleteCompare2 

    lea dx,suredelete
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName2
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity2
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice2
    call PRINT_NUMBER
    call NEWLINE
    lea dx,enterOpt 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    cmp al,'Y'
    je deleteprod2
    cmp al,'y'
    jne prod2_delete
    deleteprod2:
    lea si,productName2
    call cleardata 
    mov productQuantity2,0 
    mov productPrice2,0
    lea dx,successdelete
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    prod2_delete:
    call items

    compareProd3:
    mov cl,deleteinput+1 
    lea si,deleteinput+2
    lea di,productName3
    deleteCompare3:
    mov al,[si]
    cmp al,[di] 
    jne deleteCompare4
    inc si 
    inc di  
    loop deleteCompare3
    
    lea dx,suredelete
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName3
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity3
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice3
    call PRINT_NUMBER
    call NEWLINE
    lea dx,enterOpt 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    cmp al,'Y'
    je deleteprod3
    cmp al,'y'
    jne prod3_delete
    deleteprod3:
    lea si,productName3
    call cleardata 
    mov productQuantity3,0 
    mov productPrice3,0
    lea dx,successdelete
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    prod3_delete:
    call items


    compareProd4:
    mov cl,deleteinput+1 
    lea si,deleteinput+2
    lea di,productName4
    deleteCompare4:
    mov al,[si]
    cmp al,[di] 
    jne deleteCompare5
    inc si 
    inc di  
    loop deleteCompare4
    jmp confirmDelete

    lea dx,suredelete
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    int 21h 
    lea dx,productName4
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity4
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice4
    call PRINT_NUMBER
    call NEWLINE
    lea dx,enterOpt 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    cmp al,'Y'
    je deleteprod4
    cmp al,'y'
    jne prod4_delete
    deleteprod4:
    lea si,productName4
    call cleardata 
    mov productQuantity4,0 
    mov productPrice4,0
    lea dx,successdelete
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    prod4_delete:
    call items

    compareProd5:
    mov cl,deleteinput+1 
    lea si,deleteinput+2
    lea di,productName5
    deleteCompare5:
    mov al,[si]
    cmp al,[di] 
    jne noFoundSameDelete
    inc si 
    inc di  
    loop deleteCompare5
    jmp confirmDelete
    noFoundSameDelete:
    lea dx,noprod 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp delete_items

    confirmDelete:
    lea dx,suredelete
    mov ah,09h 
    int 21h 
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName5
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity5
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice5
    call PRINT_NUMBER
    call NEWLINE
    lea dx,enterOpt 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    cmp al,'Y'
    je deleteprod5
    cmp al,'y'
    jne prod5_delete
    deleteprod5:
    lea si,productName5
    call cleardata 
    mov productQuantity5,0 
    mov productPrice5,0
    lea dx,successdelete
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    prod5_delete:
    call items

add_items:   
    cmp productName5[0],'$'
    je askAdd
    cmp productName4[0],'$'
    je askAdd
    cmp productName3[0],'$'
    je askAdd
    cmp productName2[0],'$'
    je askAdd
    cmp productName1[0],'$'
    je askAdd
    lea dx,addmsg4
    mov ah,09h 
    int 21h
    mov ah,01H
    int 21h
    jmp items

    askAdd:
    LEA DX, MSGS1             ;asking product name
    MOV AH, 09H
    INT 21H
    
    LEA DX, productName  ;receive product name
    MOV AH, 0AH              ;productQuantity = "productA"
    INT 21H
    cmp productName+1,0 
    je add_items
    call storeName

    add_items_quantity:
    LEA DX, MSGS2             ;asking quantity
    MOV AH, 09H
    INT 21H
    
    LEA DX, productQuantity  ;receive quantity
    MOV AH, 0AH
    INT 21H
    cmp productQuantity+1,0 
    je add_items_quantity
    call storeQuantity
    
    add_items_price:
    LEA DX, MSGS3             ;asking quantity
    MOV AH, 09H
    INT 21H

    LEA DX, productPrice  ;receive quantity
    MOV AH, 0AH
    INT 21H
    cmp productPrice+1,0 
    je add_items_price
    call storePrice

    lea dx,addnewmsg1 
    mov ah,09h 
    int 21h 

    mov ax,newqty 
    call print_number

    lea dx,addnewmsg2
    mov ah,09h 
    int 21h

    lea dx,newname
    mov ah,09h 
    int 21h 

    lea dx,addnewmsg3
    mov ah,09h 
    int 21h

    mov ax,newprice 
    call print_number
    
    inc productCount
    LEA DX, MSGS4             ;continue?
    MOV AH, 09H
    INT 21H

    MOV AH, 01H              ;receive 'y' or 'n'
    INT 21H
    MOV BL, AL        ;BL = 'y' or 'Y' or 'n' or 'N'
    
    CMP BL, 'Y'
    JNE check_lower_y ; If not 'Y', jump to check for 'y'
    call newline
    call add_items         ; If 'Y', jump to again

check_lower_y:
CMP BL, 'y'
JNE check_upper_n ; If not 'y', jump to check for 'N'
call newline
JMP add_items         ; If 'y', jump to again

check_upper_n:
CMP BL, 'N'
JNE check_lower_n ; If not 'N', jump to check for 'n'
JMP again2        ; If 'N', jump to again2

check_lower_n:
CMP BL, 'n'
JMP again2        ; If 'n', jump to again2
    
again2:
    MOV AH, 02H       ;Next line
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    CALL menu

main endp
display_items proc  
    LEA DX, msgD1
    MOV AH, 09H
    INT 21H 
   
    LEA DX, msgD2
    MOV AH, 09H
    INT 21H 
    
    LEA DX, msgD3
    MOV AH, 09H
    INT 21H 
    
    LEA DX, msgD4
    MOV AH, 09H
    INT 21H 
    
    cmp productName5[0],'$'
    jne display_items_5
    cmp productName4[0],'$'
    jne display_items_4
    cmp productName3[0],'$'
    jne call_display_items_3
    cmp productName2[0],'$'
    jne call_display_items_2
    cmp productName1[0],'$'
    jne call_display_items_1
    lea dx,noprod 
    mov ah,09h 
    int 21h
    jmp end_display_items
     call_display_items_3:
    jmp display_items_3
    call_display_items_2:
    jmp display_items_2
    call_display_items_1:
    jmp display_items_1
    display_items_5:
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName5
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity5
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice5
    call PRINT_NUMBER
    call NEWLINE
    display_items_4:
    cmp productName4[0],'$'
    je display_items_3
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName4
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity4
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice4
    call PRINT_NUMBER
    call NEWLINE
    display_items_3:
    cmp productName3[0],'$'
    je display_items_2
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName3
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity3
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice3
    call PRINT_NUMBER
    call NEWLINE
    display_items_2:
    cmp productName2[0],'$'
    je display_items_1
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName2
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity2
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice2
    call PRINT_NUMBER
    call NEWLINE
    display_items_1:
    cmp productName1[0],'$'
    je end_display_items
    lea dx,prodnamed 
    mov ah,09h 
    int 21h 
    lea dx,productName1
    mov ah,09h 
    int 21h 
    lea dx,prodquantity
    int 21h 
    mov ah,0
    mov al,productQuantity1
    call PRINT_NUMBER
    lea dx,prodprice
    mov ah,09h
    int 21h 
    mov ah,0
    mov al,productPrice1
    call PRINT_NUMBER
    call NEWLINE
    end_display_items:
    ret
display_items endp
storeName proc 
    xor cx,cx
    lea si,productName+2          
    cmp productName1[0],'$'
    je prodName1 
    cmp productName2[0],'$'
    je prodName2
    cmp productName3[0],'$'
    je prodName3 
    cmp productName4[0],'$'
    je prodName4 
    cmp productName5[0],'$'
    je prodName5

    prodName1:
    lea di,productName1 
    mov cl,productName+1 
    jmp storeProdName
    prodName2:
    lea di,productName2
    mov cl,productName+1 
    jmp storeProdName
    prodName3:
    lea di,productName3
    mov cl,productName+1 
    jmp storeProdName
    prodName4:
    lea di,productName4
    mov cl,productName+1 
    jmp storeProdName
    prodName5:
    lea di,productName5
    mov cl,productName+1 
    storeProdName:
    mov al,[si]
    mov [di],al
    inc si  
    inc di 
    loop storeProdName
    lea si,productName+2 
    lea di,newname 
    mov cl,productName+1
    storeProdNames:
    mov al,[si]
    mov [di],al
    inc si  
    inc di 
    loop storeProdNames
    ret
storeName endp

storeQuantity proc           
    xor cx,cx
    lea si,productQuantity+2       
    mov cl,productQuantity+1    
    cmp productQuantity1,0
    je prodQty1 
    cmp productQuantity2,0
    je prodQty2
    cmp productQuantity3,0
    je prodQty3 
    cmp productQuantity4,0
    je prodQty4 
    cmp productQuantity5,0
    je prodQty5

    prodQty1:
    lea di,productQuantity1 
    jmp storeProdQty
    prodQty2:
    lea di,productQuantity2
    jmp storeProdQty
    prodQty3:
    lea di,productQuantity3
    jmp storeProdQty
    prodQty4:
    lea di,productQuantity4
    jmp storeProdQty
    prodQty5:
    lea di,productQuantity5
    storeProdQty:
    push di
    call STRING_TO_NUMBER
    pop di
    mov ax,tempnum 
    mov [di],al
    mov newqty,ax
    mov tempnum,0
    RET                         ;return to main
    storeQuantity endp         ; End Main
       
storePrice proc           
    xor cx,cx
    lea si,productPrice+2       
    mov cl,productPrice+1    
    cmp productPrice1,0
    je prodPrice1 
    cmp productPrice2,0
    je prodPrice2
    cmp productPrice3,0
    je prodPrice3
    cmp productPrice4,0
    je prodPrice4 
    cmp productPrice5,0
    je prodPrice5

    prodPrice1:
    lea di,productPrice1 
    jmp storeProdPrice
    prodPrice2:
    lea di,productPrice2
    jmp storeProdPrice
    prodPrice3:
    lea di,productPrice3
    jmp storeProdPrice
    prodPrice4:
    lea di,productPrice4
    jmp storeProdPrice
    prodPrice5:
    lea di,productPrice5
    storeProdPrice:
    push di
    call STRING_TO_NUMBER
    pop di
    mov ax,tempnum 
    mov [di],al
    mov newprice,ax
    mov tempnum,0
    RET                         ;return to main
storePrice endp         ; End Main

add_orders proc  
    add_order_s:
    call display_items
    cmp productName5[0],'$'
    jne askOrder
    cmp productName4[0],'$'
    jne askOrder
    cmp productName3[0],'$'
    jne askOrder
    cmp productName2[0],'$'
    jne askOrder
    cmp productName1[0],'$'
    jne askOrder
    mov ah,01H
    int 21h
    jmp items

    askOrder:
    lea dx,enteradd  
    mov ah,09h 
    int 21h 

    lea dx,inputOrder 
    mov ah,0ah  
    int 21h 

    cmp inputorder+1,1
    jne compareAddProd1
    cmp inputorder+2,'0'
    jne compareAddProd1
    jmp items
    compareAddProd1:
    mov cl,inputOrder+1 
    lea si,inputOrder+2
    lea di,productName1
    addCompare1:
    mov al,[si]
    cmp al,[di] 
    jne compareAddProd2
    inc si 
    inc di  
    loop addCompare1 
    mov cartselect,1 
    call confirm_add_cart
    jmp add_order_s

    compareAddProd2:
    mov cl,inputOrder+1 
    lea si,inputOrder+2
    lea di,productName2
    addCompare2:
    mov al,[si]
    cmp al,[di] 
    jne compareAddProd3
    inc si 
    inc di  
    loop addCompare2
    mov cartselect,2
    call confirm_add_cart
    jmp add_order_s

    compareAddProd3:
    mov cl,inputOrder+1 
    lea si,inputOrder+2
    lea di,productName3
    addCompare3:
    mov al,[si]
    cmp al,[di] 
    jne compareAddProd4
    inc si 
    inc di  
    loop addCompare3
    mov cartselect,3
    call confirm_add_cart
    jmp add_order_s

    compareAddProd4:
    mov cl,inputOrder+1 
    lea si,inputOrder+2
    lea di,productName4
    addCompare4:
    mov al,[si]
    cmp al,[di] 
    jne compareAddProd5
    inc si 
    inc di  
    loop addCompare4
    mov cartselect,4
    call confirm_add_cart
    jmp add_order_s

    compareAddProd5:
    mov cl,inputOrder+1 
    lea si,inputOrder+2
    lea di,productName5
    addCompare5:
    mov al,[si]
    cmp al,[di] 
    jne noProdfoundAdd
    inc si 
    inc di  
    loop addCompare5
    mov cartselect,5
    call confirm_add_cart
    jmp add_order_s

    noProdfoundAdd:
    lea dx,noprod
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp add_order_s
add_orders endp
confirm_add_cart proc  
    cmp cartselect,1
    je addProd1 
    cmp cartselect,2
    je addProd2
    cmp cartselect,3
    je jmp_addProd3
    cmp cartselect,4
    je jmp_addProd4
    cmp cartselect,5
    je jmp_addProd5

    jmp_addProd3:
    jmp addProd3

    jmp_addProd4:
    jmp addProd4 

    jmp_addProd5:
    jmp addProd5

    addProd1: 
    lea dx,enterqty 
    mov ah,09h 
    int 21h 
    lea dx,cartqty 
    mov ah,0ah  
    int 21h 
    lea si,cartqty+2
    mov cl,cartqty+1
    call STRING_TO_NUMBER
    xor ch,ch
    mov cl, productQuantity1
    cmp tempnum,cx 
    ja notEnoughQty1
    mov ax,tempnum 
    add cart_data[0],al
    sub productQuantity1,al
    mov tempnum,0
    jmp continueadd

    notEnoughQty1:
    lea dx,nenoughQty
    mov ah,09h 
    int 21h 
    jmp add_order_s
addProd2: 
    lea dx,enterqty 
    mov ah,09h 
    int 21h 
    lea dx,cartqty 
    mov ah,0ah  
    int 21h 
    lea si,cartqty+2
    mov cl,cartqty+1
    call STRING_TO_NUMBER
    xor ch,ch
    mov cl, productQuantity2
    cmp tempnum,cx 
    ja notEnoughQty2
    mov ax,tempnum 
    add cart_data[1],al
    sub productQuantity2,al
    mov tempnum,0
    jmp continueadd

    notEnoughQty2:
    lea dx,nenoughQty
    mov ah,09h 
    int 21h 
    jmp add_order_s
addProd3: 
    lea dx,enterqty 
    mov ah,09h 
    int 21h 
    lea dx,cartqty 
    mov ah,0ah  
    int 21h 
    lea si,cartqty+2
    mov cl,cartqty+1
    call STRING_TO_NUMBER
    xor ch,ch
    mov cl, productQuantity3
    cmp tempnum,cx 
    ja notEnoughQty3
    mov ax,tempnum 
    add cart_data[2],al
    sub productQuantity3,al
    mov tempnum,0
    jmp continueadd

    notEnoughQty3:
    lea dx,nenoughQty
    mov ah,09h 
    int 21h 
    jmp add_order_s
addProd4: 
    lea dx,enterqty 
    mov ah,09h 
    int 21h 
    lea dx,cartqty 
    mov ah,0ah  
    int 21h 
    lea si,cartqty+2
    mov cl,cartqty+1
    call STRING_TO_NUMBER
    xor ch,ch
    mov cl, productQuantity4
    cmp tempnum,cx 
    ja notEnoughQty
    mov ax,tempnum 
    add cart_data[3],al
    sub productQuantity4,al
    mov tempnum,0
    jmp continueadd

addProd5: 
    lea dx,enterqty 
    mov ah,09h 
    int 21h 
    lea dx,cartqty 
    mov ah,0ah  
    int 21h 
    lea si,cartqty+2 
    mov cl,cartqty+1
    call STRING_TO_NUMBER
    xor ch,ch
    mov cl, productQuantity5
    cmp tempnum,cx 
    ja notEnoughQty
    mov ax,tempnum 
    add cart_data[4],al
    sub productQuantity5,al
    mov tempnum,0
  
    continueadd:
    mov cartqty[2],0
    mov cartqty[3],0
    mov cartqty[4],0
    lea dx,continueaddd
    mov ah,09h 
    int 21h 

    mov ah,01h 
    int 21h 

    cmp al,'Y'
    je jmp_add_orders
    cmp al,'y'
    je jmp_add_orders
    cmp al,'N'
    je payment 
    cmp al,'n'
    je payment 
    lea dx,nochoice
    mov ah,09h 
    int 21h 
    jmp continueadd

    jmp_add_orders:
    jmp add_orders 

    notEnoughQty:
    lea dx,nenoughQty
    mov ah,09h 
    int 21h 
    jmp add_order_s


confirm_add_cart endp 
payment proc 
    call calculate_total
    call show_cart
    call membership
    call show_cart
    lea dx,memberdiscountdisplay
    mov ah,09h 
    int 21h 
    call calculate_tax
    mov ax,memberdiscount
    call PRINT_NUMBER
    lea dx,pointmsg11
    mov ah,09h 
    int 21h 
    mov ax,pointdiscount 
    call print_number
    lea dx,taxtotal
    mov ah,09h 
    int 21h 
    mov ax,tax_total
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02H
    int 21h 
    mov ax,tax_total_cent
    call PRINT_NUMBER

    mov ax,memberdiscount 
    sub finalpayment,ax
    mov ax,pointdiscount
    sub finalpayment,ax

    lea dx,totalpaymsg 
    mov ah,09h 
    int 21h 
    mov ax,finalpayment
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02H
    int 21h 
    mov ax,finalpaymentCent
    call PRINT_NUMBER
    jmp payment_quest

    jmp_notenoughpayment:
    jmp notenoughpayment

    payment_quest:
    lea dx,enterpayment
    mov ah,09h 
    int 21h 
    lea dx,paymentinput
    mov ah,0ah
    int 21h 
    lea si,paymentinput+2
    mov cl,paymentinput+1
    call STRING_TO_NUMBER
    mov ax,tempnum
    mov paymentamount,ax
    mov tempnum,0
    mov bx,finalpayment
    inc bx
    cmp bx,ax
    ja jmp_notenoughpayment 
    lea dx,successpay
    mov ah,09h 
    int 21h 
    
    call invoice
    jmp menu
    notenoughpayment:
    lea dx,invalidpayment
    mov ah,09H
    int 21h
    jmp payment_quest
payment endp
invoice proc 
    call show_cart2

    lea dx,memberdiscountdisplay
    mov ah,09h 
    int 21h 
    mov ax,memberdiscount
    call PRINT_NUMBER
    lea dx,pointmsg11
    mov ah,09h 
    int 21h 
    mov ax,pointdiscount 
    call print_number
    lea dx,taxtotal
    mov ah,09h 
    int 21h 
    mov ax,tax_total
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02H
    int 21h 
    mov ax,tax_total_cent
    call PRINT_NUMBER

    lea dx,totalpaymsg 
    mov ah,09h 
    int 21h 
    mov ax,finalpayment
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02H
    int 21h 
    mov ax,finalpaymentCent
    call PRINT_NUMBER

    lea dx,balancemsg
    mov ah,09h 
    int 21h
    cmp finalpaymentCent,0
    je skipDeductCent
    dec paymentamount
    mov ax,100 
    sub ax,finalpaymentCent
    mov balanceamountcent,ax
    skipDeductCent:
    mov ax,paymentamount
    sub ax,finalpayment
    mov balanceamount,ax

    mov ax,balanceamount
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,balanceamountcent
    call PRINT_NUMBER

    call calculate_memberpoint
    lea dx,memberpointmsg 
    mov ah,09h 
    int 21h 
    mov ax,memberpoint 
    call print_number

    lea dx,thankyou
    mov ah,09h 
    int 21h
    mov ah,01h 
    int 21h
    mov cart_data[0],0
    mov cart_data[1],0
    mov cart_data[2],0
    mov cart_data[3],0
    mov cart_data[4],0
    mov totalprice,0 
    mov memberdiscount,0
    mov tax_total,0
    mov tax_total_cent,0
    mov finalpayment,0
    mov finalpaymentcent,0
    mov paymentamount,0 
    mov balanceamount,0
    mov balanceamountcent,0
    mov pointdiscount,0
    ret
invoice endp
show_cart2 proc  
    lea dx,invoice1 
    mov ah,09h 
    int 21h 
    lea dx,invoice2 
    mov ah,09h 
    int 21h 
    lea dx,invoice3 
    mov ah,09h 
    int 21h
    lea dx,invoice4 
    mov ah,09h 
    int 21h 
    call NEWLINE
    
    cmp cart_data[0],0
    je display_cart2_1
    lea dx,productName1
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[0]
    call PRINT_NUMBER
    call NEWLINE

    display_cart2_1:
    cmp cart_data[1],0
    je display_cart2_2
    lea dx,productName2
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[1]
    call PRINT_NUMBER
    call NEWLINE

    display_cart2_2:
    cmp cart_data[2],0
    je display_cart2_3
    lea dx,productName3
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[2]
    call PRINT_NUMBER
    call NEWLINE

    display_cart2_3:
    cmp cart_data[3],0
    je display_cart2_4
    lea dx,productName4
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[3]
    call PRINT_NUMBER
    call NEWLINE

    display_cart2_4:
    cmp cart_data[4],0
    je done_display2_cart
    lea dx,productName5
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[4]
    call PRINT_NUMBER
    call NEWLINE

    done_display2_cart:
    lea dx,carttotalmsg
    mov ah,09h 
    int 21h 

    mov ax,totalprice 
    call PRINT_NUMBER
    ret
 show_cart2 endp
memberpointmenu proc 
    memberpointask:
    lea dx,point1 
    mov ah,09h 
    int 21h 

    lea dx,point2 
    int 21h 

    lea dx,point3 
    int 21h 

    lea dx,point4 
    int 21h 

    lea dx,point5 
    int 21h

    lea dx,msg8 
    int 21h 

    mov ah,01h 
    int 21h 

    sub al,'0'
    mov optionMain,al  
    
    cmp optionMain,1 
    je viewPoint 
    
    cmp optionMain,2 
    je addPoint 

    cmp optionMain,3 
    je jmp_redeemPoint 

    cmp optionMain,4
    je memberpointmenu_menu 

    lea dx,nochoice
    mov ah,09h 
    int 21h 
    jmp memberpointask
    jmp_redeemPoint:
    jmp redeemPoint

    memberpointmenu_menu:
    jmp menu

    viewpoint:
    lea dx,pointmsg1 
    mov ah,09h 
    int 21h 

    lea dx,pointmsg2 
    int 21h 

    lea dx,pointmsg3 
    int 21h 

    lea dx,pointmsg4 
    int 21h 

    mov ax,memberpoint 
    call print_number
    lea dx,pressany
    mov ah,09h 
    int 21h 
    mov ah,01h  
    int 21h 
    jmp memberpointask
    addPoint:
    lea dx,pointmsg1 
    mov ah,09h 
    int 21h 

    lea dx,pointmsg2 
    int 21h 

    lea dx,pointmsg3 
    int 21h 

    lea dx,pointmsg4 
    int 21h 

    mov ax,memberpoint 
    call print_number 

    lea dx,pointmsg5 
    mov ah,09h 
    int 21h 

    lea dx,pointinput 
    mov ah,0ah  
    int 21h 

    lea si,pointinput+2 
    mov cl,pointinput+1
    call STRING_TO_NUMBER 
    mov ax,tempnum 
    add memberpoint,ax  
    mov tempnum,0 
    lea dx,pointmsg6 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp memberpointask
    redeemPoint:
    lea dx,pointmsg1 
    mov ah,09h 
    int 21h 

    lea dx,pointmsg2 
    int 21h 

    lea dx,pointmsg3 
    int 21h 

    lea dx,pointmsg4 
    int 21h 

    mov ax,memberpoint 
    call print_number 

    lea dx,pointmsg7
    mov ah,09h 
    int 21h 

    lea dx,pointmsg8 
    mov ah,09h 
    int 21h 

    lea dx,enterOpt 
    int 21h 

    mov ah,01h 
    int 21h 

    cmp al,'1'
    je redeempoint2 

    cmp al,'2'
    je jmp_memberpointask 

    lea dx,nochoice
    mov ah,09h 
    int 21h 
    jmp redeemPoint 

    jmp_memberpointask:
    jmp memberpointask

    redeempoint2:
    cmp memberpoint,10
    jl invalidpoint 
    sub memberpoint,10 
    inc pointdiscount
    lea dx,pointmsg9
    mov ah,09H
    int 21h 
    mov ah,01h  
    int 21h 
    jmp memberpointask 
    invalidpoint:
    lea dx,pointmsg10
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp memberpointask
memberpointmenu endp
calculate_memberpoint proc  
    xor dx,dx
    mov ax,finalpayment
    mov bx,7
    div bx 
    mov memberpoint,ax
    ret
calculate_memberpoint endp
calculate_tax proc 
    mov ax, totalprice
    mov bx,8
    mul bx 
    mov bx,100
    div bx 
    mov tax_total,ax 
    mov tax_total_cent,dx

    mov ax,tax_total
    add finalpayment,ax 
    mov ax,tax_total_cent 
    add finalpaymentCent,ax
    mov ax,totalprice
    add finalpayment,ax

    ret
calculate_tax endp
membership proc 
    member_quest:
    lea dx,memberask 
    mov ah,09h 
    int 21h 
    mov ah,01h  
    int 21h 
    cmp al,'Y'
    je inputmember 
    cmp al,'y'
    je inputmember 
    cmp al,'N'
    je skipMember
    cmp al,'n'
    je skipMember 
    lea dx,nochoice 
    mov ah,09h 
    int 21h 
    jmp member_quest
    inputmember:
    lea dx, memberaskid
    mov ah,09h 
    int 21h 

    lea dx,memberinput 
    mov ah,0ah  
    int 21h 

    cmp memberinput+1,5 
    jne incorrectmemberid 
    lea si,memberinput+2 
    lea di,memberid
    mov ch,0
    mov cl,memberinput+1
    comparememberloop:
    mov al,[si]
    cmp [di],al  
    jne incorrectmemberid
    inc si 
    inc di 
    loop comparememberloop
    mov memberdiscount, 5
    lea dx,qualifymember
    mov ah,09h 
    int 21h
    jmp skipMember
    incorrectmemberid:
    lea dx,wrongid 
    mov ah,09h 
    int 21h
    jmp inputmember
    skipMember:
    ret
membership endp
 show_cart proc  
    lea dx,cartmsg1 
    mov ah,09h 
    int 21h 
    lea dx,cartmsg2 
    mov ah,09h 
    int 21h 
    lea dx,cartmsg3 
    mov ah,09h 
    int 21h
    call NEWLINE

    cmp cart_data[0],0
    je display_cart_1
    lea dx,productName1
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[0]
    call PRINT_NUMBER
    call NEWLINE

    display_cart_1:
    cmp cart_data[1],0
    je display_cart_2
    lea dx,productName2
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[1]
    call PRINT_NUMBER
    call NEWLINE

    display_cart_2:
    cmp cart_data[2],0
    je display_cart_3
    lea dx,productName3
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[2]
    call PRINT_NUMBER
    call NEWLINE

    display_cart_3:
    cmp cart_data[3],0
    je display_cart_4
    lea dx,productName4
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[3]
    call PRINT_NUMBER
    call NEWLINE

    display_cart_4:
    cmp cart_data[4],0
    je done_display_cart
    lea dx,productName5
    mov ah,09h 
    int 21h 
    lea dx,addnewmsg2
    mov ah,09h 
    int 21h 
    mov ah,0
    mov al,cart_data[4]
    call PRINT_NUMBER
    call NEWLINE

    done_display_cart:
    lea dx,carttotalmsg
    mov ah,09h 
    int 21h 

    mov ax,totalprice 
    call PRINT_NUMBER
    ret
 show_cart endp
calculate_total proc  
    cmp cart_data[0],0
    je calculate_cart1 
    mov al,cart_data[0] 
    mov bl,productPrice1
    mul bl 
    add totalprice,ax

    calculate_cart1:
    cmp cart_data[1],0
    je calculate_cart2
    mov al,cart_data[1] 
    mov bl,productPrice2
    mul bl 
    add totalprice,ax

    calculate_cart2:
    cmp cart_data[2],0
    je calculate_cart3
    mov al,cart_data[2] 
    mov bl,productPrice3
    mul bl 
    add totalprice,ax

    calculate_cart3:
    cmp cart_data[3],0
    je calculate_cart4
    mov al,cart_data[3] 
    mov bl,productPrice4
    mul bl 
    add totalprice,ax

    calculate_cart4:
    cmp cart_data[4],0
    je done_calculate
    mov al,cart_data[4] 
    mov bl,productPrice5
    mul bl 
    add totalprice,ax

    done_calculate:
    ret
calculate_total endp 

STRING_TO_NUMBER proc
    xor ax, ax     
    xor bx, bx     
    xor ch,ch
    dec cx
    lea di,MULTIPLY
    add di,cx

STN_SKIP_SPACES:
    lodsb
    cmp al, ' '
    je STN_SKIP_SPACES
    cmp al, 0Dh  
    je STN_DONE
    cmp al, 0Ah  
    je STN_DONE
    dec si      
STN_LOOP:
    lodsb        
    cmp al, 13    
    je STN_DONE
    cmp al, 10    
    je STN_DONE
    cmp al, '0'
    jb STN_INVALID
    cmp al, '9'
    ja STN_INVALID
    sub al, '0'     
    mov bl,[di]
    mul bl          
    add TEMPNUM, AX    
    dec di
    jmp STN_LOOP

STN_INVALID:
    xor ax, ax
    ret

STN_DONE:
    ret
STRING_TO_NUMBER endp
PRINT_NUMBER proc
    push ax
    push bx
    push cx
    push dx

    cmp ax, 0
    jne PN_CONTINUE
    mov dl, '0'
    mov ah, 02h
    int 21h
    jmp PN_DONE

PN_CONTINUE:
    xor cx, cx      ; Digit count
    mov bx, 10

PN_DIVIDE_LOOP:
    xor dx, dx
    div bx          ; AX = AX / 10, DX = remainder
    push dx         ; Save remainder
    inc cx
    cmp ax, 0
    jne PN_DIVIDE_LOOP

PN_PRINT_LOOP:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop PN_PRINT_LOOP

PN_DONE:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
PRINT_NUMBER endp
NEWLINE PROC
    MOV AH,02H
    MOV DL,0AH
    INT 21H
    MOV DL,13
    INT 21H
    RET
NEWLINE ENDP
cleardata proc  
    mov cx,50 
    cleardata1:
    mov al,'$'
    mov [si],al 
    inc si  
    loop cleardata1 
    ret
cleardata endp
exit:

    LEA DX, exitMsg
    MOV AH, 09H
    INT 21H
    
MOV AX, 4C00H       ;Exit
INT 21H             

END MAIN            ;End Main