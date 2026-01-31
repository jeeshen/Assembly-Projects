.MODEL SMALL
.STACK 64
clearscreen macro
    mov ax, 3
    int 10h
endm
.DATA
     ; Data
;==============================================Welcome_Page================================================
  mainm1 db 10,13,"    Welcome to Shopee Food!$"
  mainm2 db 10,13,"    Press any key to start!$"
  yN_invalid db 13,10,13,10,"*Please use (Y/N) answer:$"
  prompt_user1 db 13,10,13,10,"E=Exit"
  prompt_user2 db 13, 10, " 0.Please select by (a,b,c,d): $"
  welcome db 13,10,13,10,"                     WELCOME TO SHOPEE FOOD!!" 
  menu db 10,13,13,10,"   ==============================FOOD MENU================================="
  header db       10,13,"                  Food List                               Price(RM)"
  header_linee db 10,13,"           -----------------------                  -------------------"
  product1 db 10,13,"              a.Burger                                   RM   10.00"
  product2 db 10,13,"              b.Pizza                                    RM   10.00"
  product3 db 10,13,"              c.Dessert                                  RM    5.00"
  product4 db 10,13,"              d.Drink                                    RM    3.00"
  dcmsg1 db 10,13,10,13, "[i].Spent more than RM 15 will get 6% discount."
  dcmsg2 db 10,13, "[ii].Spent more than RM 40 will get 12% discount."
   dcmsg3 db 10,13,"[iii].You can only purchase maximum 5 items.$"
    mm db 13, 10, "-Choose [C=Chicken Burger , B=Beef Burger]:$"
    mm1 db 13, 10, "-Choose [P=Pepperoni Pizza , C=Cheese Pizza]:$"
    mm2 db 13, 10, "-Choose [I=Ice Cream,A=Apple Pie]:$"
    mm3 db 13, 10, "-Choose [C=Coca Cola,P=Pepsi]:$"
   
   invalid_characther_input db 13,10,13,10,"*Please use a,b,c,d to select:$"

   cont_msg db 13,10,"-Continue Order?(Y=Yes/N=No):$"

attempt db 0
chickenBurger db 0
beefBurger db 0
Sub_burger1 db 13,10,"              -Chicken Burger x  ,"
Sub_burger2 db " Beef Burger x  ",13,10,"$"

pepperoniPizza db 0
cheesePizza db 0
Sub_pizza1 db 13,10,"              -Pepperoni Pizza x  ,"
Sub_pizza2 db " Cheese Pizza x  ",13,10,"$"

iceCream db 0
applePie db 0
Sub_dessert1 db 13,10,"              -Ice Cream x  ,"
Sub_dessert2 db "Apple Pie x  ",13,10,"$"

cocaCola db 0
pepsi db 0
Sub_drink1 db 13,10,"              -Coca Cola x  ,"
Sub_drink2 db "Pepsi x  ","$"

invalid_sub_input db 13,10,"*Invalid Input!Try again!:$"

max5 db 13,10,13,10,"-->You have ordered maximum 5 items!$"
;====================================================Login part==================================================  
	 username db "chocolate$"
     password db "hello123$"
     userName_msg   db  13,10,"Enter username (0 - Exit): $"
     passWord_msg	db 	 13,10,"Enter your password: $"
	 invalid1 db 13,10,"-->Invalid User ID !!! $"
	 invalid2 db 13,10,"-->Wrong Password !!! $"
	 valid db 13,10,"-->Login Successful ! $"
     input_user db 20,?,"$" 
	 input_pass	db	9 DUP(?) ,"$" 

;/------------------------------------------------------------------------------------------------------------------------------------------------\
;===========================================================Shipping Location======================================================================
;\------------------------------------------------------------------------------------------------------------------------------------------------/
    location_title db 13,10, "                            /-------------------\", 13,10,"                            | Shipping Location |", 13,10, "                            \-------------------/$"
    region_q db 13,10,13,10,"1.Ampang = RM 5", 13,10,"2.Bangsar = RM 7", 13,10,"3.Sentul = RM 3", 13,10,"4.Wangsa Maju = RM 2", 13,10,"5.Kepong = RM 5", 13,10,"6.Bukit Bintang = RM 3",13,10, "7.Pudu = RM 5",13,10,"-Please select your location: $" 

    ;formula: shipping_costs = item + location + shipping_methods

    msg1 db 13,10, "se20 $"
    
    ;location
    ampang dw 5
    totalShip db 6 dup("$")
    bangsar dw 7
    sentul dw 3
    wangsaMaju dw 2
    kepong dw 5
    bukitBintang dw 3
    pudu dw 5

    ampang_q db 0
    bangsar_q db 0
    sentul_q db 0
    wangsaMaju_q db 0
    kepong_q db 0
    bukitBintang_q db 0
    pudu_q db 0

    ampang_msg db 13,10,"Ampang Selected!$"
    bangsar_msg db 13,10,"Bangsar Selected!$"
    sentul_msg db 13,10,"Sentul Selected!$"
    wangsaMaju_msg db 13,10,"WangsaMaju Selected!$"
    kepong_msg db 13,10 ,"Kepong Selected!$"
    bukitBintang_msg db 13,10,"BukitBintang Selected!$"
    pudu_msg db 13,10,"Pudu Selected!$"
    
        ; error message
    errm db 13,10, "       ====================================================", 13,10, "       || !!WARNING!! PLEASE TYPE 1,2,3,4,5,6 OR 7 ONLY! ||", 13,10, "       ====================================================$"

    shipping_costs1 dw 0 ;item cost
    shipping_result1 db 6 dup(0),"$"; Result variable (enough space for a 16-bit decimal number)
    result_msg1 db 13,10,"Current Shipping Amount: RM" ; print the calculated result for location
    ;answers db 30,?,"$"
    answers db "  $"
  
     totalShipAndMethod db 6 dup("$")
     totalShipCost db 6 dup("$")
;/------------------------------------------------------------------------------------------------------------------------------------------------\
;===========================================================Shipping Methods=======================================================================
;\------------------------------------------------------------------------------------------------------------------------------------------------/

    exp_msg db 13,10,"Express Delivery Chosen!$"
    std_msg db 13,10,"Standard Delivery Chosen!$"
    inst_msg db 13,10, "Instant Delivery Chosen!$"
    self_msg db 13,10, "Self Pickup Chosen!$"
    err db 13,10, "       ==============================================", 13,10, "       || !!WARNING!! PLEASE TYPE A,B,C OR D ONLY! ||", 13,10, "       ==============================================$"

    methods_title db 13,10,13,10, "                            /------------------\", 13,10, "                            | Shipping Methods |", 13,10, "                            \------------------/$"
    methods_t db 13,10,13,10, "A. Pickup at the Restaurant      < Ready to Pickup in 30 Minutes = FREE$"
    methods_tt db 13,10, "B. Instant Delivery              < Will be Delivered within 40 Minutes = RM 3$"
    methods_q db 13,10, "Please select your shipping methods: "
    met db "$"

    shipping_costs dw 0
    shipping_result db 6 dup(0),"$"; Result variable (enough space for a 16-bit decimal number)
    result_msg db 13,10,"Current Shipping Amount: RM"
    ;answer db 30,?,"$"

    ;shipping_methods
    pickup_d dw 0
    instantDelivery_d dw 3
    
    pickup_q db 0
    instantDelivery_q db 0

;===============================================Paymeny Details=======================================================    
ReceiptHeaderl db 13,10,13,10,"                                Receipt Summary   $"  
PayDetailsHeader db 13,10,13,10,"                                Payment Details    $"  
  liner1 db 13,10,"            --------------------------------------------------------",13,10,"              Item Name         Quantity             Price(RM)"
  liner2 db 13,10,"            --------------------------------------------------------",13,10,"$"
  liner3 db 13,10,"              Burger            RM 10 X *            "
  price1 db "RM       $"
  dod db ".000$"
  liner4 db 13,10,"              Pizza             RM 10 X *            "
  price2 db "RM       $"
  liner5 db 13,10,"              Dessert           RM  5 X *            "
  price3 db "RM       $"
  liner6 db 13,10,"              Drink             RM  3 X *            "
  price4 db "RM       $"
  liner7 db 13,10,13,10,"            --------------------------------------------------------"
  liner8 db 13,10,"              Total Price                    :     + RM **             $"
  finalresult_msg db 13,10,"              Shipping Amount                :     + RM **             $"              ;location + method
  taxp db 13,10,"              Tax(5%) not include shipping   :     + RM                $"
  discmsg6 db 13,10, "              Discount (6%)                  :     - RM    $"
  discmsg12 db 13,10,"              Discount (12%)                 :     - RM    $"
  discmsgN db 13,10, "              NO DISCOUNT PROVIDED! $"
  liner9 db 13,10,"            --------------------------------------------------------     "
  liner10 db 13,10,"              Total Amount                   :       RM       $"           
  linerL db 13,10,"            --------------------------------------------------------     $"
  proceed_payment db 13,10,13,10,"-Proceed to Payment?(Y=Yes/N=No):$"
  total_payment db 13,10,13,10,"-->Total Payment: $"
    one db 0
    ten db 0
    hundred db 0
    thousand db 0
    tenthousand db 0
    totalStr db 6 dup("$")
    TOTAL DB 16 DUP (0)
    time_purchase db 0
    View_Time	DB	16 DUP (0)
    Subtotal dw 0
   
    order_burger	db	16 DUP (0)
    burger dw 10
    burger_qty db 0
    sum_price_burger dw 0
    totalSumBurger db 6 dup("$")

    order_book db 16 DUP (0)
    pizza dw 10
    pizza_qty db 0
    sum_price_pizza dw 0
    totalSumPizza db 6 dup("$")

    order_dessert db 16 DUP (0)
    dessert dw 5
    dessert_qty db 0
    sum_price_dessert dw 0
    totalSumdessert db 6 dup("$")

    order_drink db 16 DUP (0)
    drink dw 3
    drink_qty db 0   
    sum_price_drink dw 0
    totalSumdrink db 6 dup("$")

 totalamountS db 6 dup("$")
 TotalAmount DW 0
;=====================================================Calculate_Tax and Discount======================================================
	csst1 dw 5
	csst2 dw 100
	sst1 dw	0
	sst2 dw	0
    sst3 dw	0
    sst4 dw 0 ;multiply
    point db ".$"
    p1	db ?
    p2	db ?
    p3	db ?
    p4	db ?
	beforePoint db 6 dup("$")

    d1 dw 6   ;spend over 60 ringgit
    d2 dw 12  ;spend over 100 ringgit
    Cdp1 dw 0
    Cdp2 dw 100
    dt1 dw 0
    dt2 dw 0
    dt7 dw 0
    dt9 dw 0;Multiply
    dt10 dw 0;Multiply
    dt3 dw 0
    dt4 dw 0
    dt8 dw 0
    dpt1 db ?
    dpt2 db ?
    dpt3 db ?
    dpt4 db ?
    dpt5 db ?
    dpt6 db ?
    beforePoint2 db  6 dup("$")
    cc1 dw 0
    cc2 dw 0
    c1 db ?
    c2 db ?
    c3 db ?
    amountPoint dw 0
    gain1 dw 0
    gain2 dw 0
    subt dw 0 
;============================================================Bank_card======================================================================
    prompt_BankCard db 13,10, "Enter card number: $"
	output5 db 13,10,"-->Card is valid.$"
	output6 db 13,10,"-->Card is invalid$"
    prompt_CVV db 13,10,"Enter card CVV: $"
    output7 db 13,10,"-->CVV is valid.$"
	output8 db 13,10,"-->CVV is invalid$"
	string3 db 20 dup('$')
    string4 db 20 dup('$')
	Bank_card db "1234567812345678$"
    CVV db "123$"
;============================================================Reciept======================================================================
   s1k db "  $"
   
     ampang_s db "Ampang$"
    bangsar_s db "Bangsar$"
    sentul_s db "Sentul$"
    wangsaMaju_s db "Wangsa Maju$"
    kepong_s db "Kepong$"
    bukitBintang_s db "Bukit Bintang$"
    pudu_s db "Pudu$"

    pickup_s db "Pickup at Restaurant$"
    instantDelivery_s db "Instant Delivery$"
    splus db " + $"

    summary1 db	10, 13,"	     Total Amount                 :   RM$"
    summary2 db	10, 13,"             Total Item you have ordered  :           $"
    summary3 db	10, 13,"	     Shipping location and method :   $"
    press db 10,13,10,13,"Press any key to continue ...$"
    pp db ?
 thanks db	10, 13,10,13,"	       THANK YOU FOR YOUR SUPPORT ! HAVE A NICE DAY !$"
;============================================================LOGIN======================================================================
.CODE
MAIN PROC
     MOV AX, @DATA
     MOV DS, AX
   
    clearscreen
    lea dx,mainm1
    mov ah,09h
    int 21h

    lea dx,mainm2
    int 21h

    mov ah,01h
    int 21h
; Clear the screen
MOV AH, 00h     ; Set video mode
MOV AL, 03h     ; Mode 3 - 80x25 color text mode
INT 10h

; Set the background color
MOV AH, 06h     ; Scroll window up
MOV AL, 01h     ; Number of lines to scroll

prompt_userName:
    mov ah, 09h          ; Print a message to ask for username
    lea dx, userName_msg
    int 21h
    
    lea dx, input_user
    mov ah, 0Ah          ; Read the username from the user
    int 21h

    cmp input_user+1,1
    jne compareName
    cmp input_user+2,'0'
    je main
    
    compareName:
    ; count length of stringToCompare
	lea si, username
	xor cx, cx
 
    CountLength:
	cmp byte ptr [si], '$'
	je EndCountLength
	inc si
	inc cx
	jmp CountLength
   
    EndCountLength:
	; compare string length
	cmp cl, input_user + 1
	jne if_userNotEqual

	; load strings to registers
	lea si, username
	lea di, input_user + 2

	LoopCompare:
	; compare string
	mov al, byte ptr [si]
	cmp al, byte ptr [di]
	jne if_userNotEqual
	inc si
	inc di
	loop LoopCompare
	jmp if_userequal

if_userNotEqual:
	lea dx, invalid1
	mov ah, 9
	int 21h
	jmp prompt_userName

if_userequal:
    jmp prompt_Password
  
prompt_Password:	
 
	mov ah,09h	; ASK USER ENTER PASSWORD
	lea dx, passWord_msg
	int	21H

	mov cx, 8			
	mov bx,0			
  
obtainChar:	
	mov ah , 07H			
	int	21H
	mov	input_pass[BX],AL

	mov	AH , 02H	
	mov	DL , '*'
	int	21H
	inc	BX 		
	loop obtainChar		

    mov cx,8
    cmp bx,cx
    jne wrong_char
    lea si,input_pass
    lea di,password
    passwordCompare:
    mov al,[si]
    mov dl,[di]
    cmp dl,'$'
    je if_valid
    cmp al,dl
    jne wrong_char
    inc si
    inc di
    loop passwordCompare
    jmp if_valid

wrong_char:	
	mov	AH , 09H			
	lea	DX , invalid2
	int	21H
	jmp	prompt_Password			

if_valid :	
	mov	ah , 09H			
	lea DX ,valid
	INT	21H
	jmp	main_page
MAIN ENDP
main2 proc
clearscreen
;===========================================================MENU=======================================================
main_page:
     mov ah,09H
     lea dx,welcome
     int 21h

purchase:
    inc attempt
    mov al,attempt
    add al,30H
    mov prompt_user2+3,al
    mov ah, 09h
    lea dx,  prompt_user1 
    int 21h
Select_again:
    mov ah, 01h
    int 21h
    mov bl, al
    cmp bl, 'a'
    je selection_A
    cmp bl, 'b'
    je selection_B
    cmp bl, 'c'
    je Sec_C
    cmp bl, 'd'
    je Sec_D
     cmp bl, 'A'
    je Sec_A
    cmp bl, 'B'
    je selection_B
    cmp bl, 'C'
    je Sec_C
    cmp bl, 'D'
    je sec_D
    cmp bl, 'E'
    je EX
    mov ah,09H
    lea dx,invalid_characther_input
    int 21h
    jmp Select_again

Sec_A:
jmp selection_A  ; out of jump

Sec_C:
jmp selection_C

Sec_D:
 jmp selection_D ;out of jump

EX:
 jmp exits1

selection_A:
    mov ax , Subtotal			;Count the total of price
	ADD	ax , burger			
	mov	Subtotal , ax		
	inc  burger_qty			
	inc	time_purchase	
    mov ax,sum_price_burger
    add ax,burger
    mov sum_price_burger , ax	
    lea dx,mm
    mov ax, sum_price_burger
    lea si, totalSumBurger 
    call convertPlainNumToStringNum   
    mov cx,6
    lea si,totalSumBurger 
    lea di,price1+3
again_p2:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p2
	JNO	int_slct

int_slct:
    jmp input_select1

selection_B:
    mov ax , Subtotal			
	ADD	ax ,pizza		
	mov	Subtotal ,ax			
	inc   pizza_qty		
	inc	time_purchase	
    mov ax,sum_price_pizza
    add ax,pizza
    mov sum_price_pizza , ax		
    lea dx,mm1
    mov ax, sum_price_pizza
    lea si, totalSumPizza
    call convertPlainNumToStringNum   
    mov cx,6
    lea si, totalSumPizza
    lea di,price2+3
again_p3:
    mov al,[si]
    mov [di],al
    inc si
    inc di
  loop again_p3
	JNO	int_slct1	

int_slct1:
    jmp input_select2

selection_C:
    mov ax , Subtotal			
	ADD	ax ,dessert	
	mov	Subtotal , ax			
	inc  dessert_qty		
	inc	time_purchase
    mov ax,sum_price_dessert
    add ax,dessert
    mov sum_price_dessert , ax		
    lea dx,mm2
    mov ax, sum_price_dessert
    lea si, totalSumdessert
    call convertPlainNumToStringNum   
    mov cx,6
    lea si,totalSumdessert 
    lea di,price3+3
again_p4:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p4
	JNO	int_slct3

int_slct3:
    jmp  input_select3
     
selection_D:
    mov ax , Subtotal			
	ADD	ax ,drink		
	mov	Subtotal , ax		
	inc   drink_qty		
	inc	time_purchase
    mov ax,sum_price_drink
    add ax,drink
    mov sum_price_drink , ax			
    lea dx,mm3
    mov ax, sum_price_drink
    lea si, totalSumdrink 
    call convertPlainNumToStringNum   
    mov cx,6
    lea si, totalSumdrink 
    lea di,price4+3
again_p5:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p5
	JNO	int_slct4

 int_slct4:
    jmp input_select4

input_select1:
        mov ah,09H
        int 21h
        mov ah,01h
        int 21H
        cmp al,'c'
        je choose_chickenBurger
        cmp al,'b'
        je choose_beefBurger
        cmp al,'C'
        je choose_chickenBurger
        cmp al,'B'
        je  choose_beefBurger
        lea dx,invalid_sub_input
        int 21h
        jmp input_select1

 choose_chickenBurger:
      inc chickenBurger
      jmp next

choose_beefBurger:
      inc beefBurger
      jmp next

input_select2:
        mov ah,09H
        int 21h
        mov ah,01h
        int 21H
        cmp al,'p'
        je  choose_pepperoniPizza
        cmp al,'c'
        je  choose_cheesePizza 
        cmp al,'P'
        je  choose_pepperoniPizza
        cmp al,'C'
        je  choose_cheesePizza
        lea dx,invalid_sub_input
        int 21h
        jmp input_select2

choose_pepperoniPizza:
     inc pepperoniPizza              
     jmp next

choose_cheesePizza:
     inc cheesePizza
     jmp next

input_select3:
        mov ah,09H
        int 21h
        mov ah,01h
        int 21H
        cmp al,'i'
        je  choose_iceCream
        cmp al,'a'
        je  choose_applePie
        cmp al,'I'
        je  choose_iceCream
        cmp al,'A'
        je  choose_applePie
        lea dx,invalid_sub_input
        int 21h
        jmp input_select3

choose_iceCream:
     inc iceCream
     jmp next

choose_applePie:
     inc applePie
     jmp next

input_select4:
        mov ah,09H
        int 21h
        mov ah,01h
        int 21H
        cmp al,'c'
        je  choose_cola
        cmp al,'p'
        je  choose_pepsi
        cmp al,'C'
        je choose_cola
        cmp al,'P'
        je choose_pepsi
        lea dx,invalid_sub_input
        int 21h
        jmp input_select4

choose_cola:
     inc cocaCola
     jmp next

choose_pepsi:
     inc pepsi
     jmp next

next:
    mov al,cocaCola
    add al,30h
    mov Sub_drink1+29,al
    mov al,pepsi
    add al,30h
    mov Sub_drink2+8,al
    mov al,iceCream
    add al,30h
    mov Sub_dessert1+29,al
    mov al,applePie
    add al,30h
    mov Sub_dessert2+12,al
    mov al,pepperoniPizza 
    add al,30h
    mov Sub_pizza1+35,al
    mov al,cheesePizza
    add al,30h
    mov Sub_pizza2+16,al
    mov al,chickenBurger
    add al,30h
    mov Sub_burger1+34,al
    mov al,beefBurger
    add al,30h
    mov Sub_burger2+15,al
    jmp cont_purchase

cont_purchase:
    mov al,attempt
    cmp al,4
    jg max_item5
    jmp int_YN 
    
max_item5:
    mov ah,09H
    lea dx,max5
    int 21h
    jmp again2

int_YN: 
    mov ax,0h
    mov ah,09H
    lea dx,cont_msg
    int 21h
    mov ah,01H
    int 21H
    mov bl,al
    cmp bl,'y'
    je orde                                               ;+++++++++++++++++==========================================================================
    cmp bl,'n'                                            ;+++++++++++++++++==========================================================================
    je again2;                                ;+++++++++++++++++==========================================================================
    cmp bl,'Y'
    je orde
    cmp bl,'N'
    je again2;
    mov ah,09H
    lea dx,yN_invalid
    int 21H
    jmp cont_purchase

orde:
   jmp order   ;out of jump

againk:
  jmp again2   ; out of jump

;===========================================================Shipping Location======================================================================
;\------------------------------------------------------------------------------------------------------------------------------------------------/

again2: ;prompt location question
    mov ah,09h
    lea dx, location_title
    int 21h
    lea dx,region_q
    int 21h
    mov ah ,1
    int 21H
    ;check if the input is valid or not
    cmp al,"1"
    je ampang_calc
    cmp al,"2"
    je bangsar_calc
    cmp al,"3"
    je sentul_calc
    cmp al,"4"
    je wangsaMaju_calc
    cmp al, "5"
    je  kepong_cal
    cmp al, "6"
    je  bukitBintang_cal
    cmp al, "7"
    je pudu_cal
    jne err_msg

kepong_cal:
 jmp kepong_calc

bukitBintang_cal:
   jmp bukitBintang_calc

pudu_cal:
   jmp pudu_calc

err_msg: ;error message for location question
    mov ah, 09h
    lea dx, errm
    int 21h
    jmp again2
;-----Calculation for each region-----

ampang_calc:
    inc ampang_q
    mov ax,shipping_costs1
    add ax, ampang
    mov shipping_costs1,ax     
    mov ah, 09h
    lea dx, ampang_msg
    int 21h
    jmp region_end

bangsar_calc:
    inc bangsar_q
    mov ax,shipping_costs1
    add ax, bangsar
    mov shipping_costs1,ax 
    mov ah, 09h
    lea dx, bangsar_msg
    int 21h
    jmp region_end

sentul_calc:
    inc sentul_q
    mov ax,shipping_costs1
    add ax,sentul
    mov shipping_costs1,ax 
    mov ah, 09h
    lea dx, sentul_msg
    int 21h
    jmp region_end

wangsaMaju_calc:
    inc wangsaMaju_q
    mov ax,shipping_costs1
    add ax, wangsaMaju
    mov shipping_costs1,ax 
    mov ah, 09h
    lea dx, wangsaMaju_msg
    int 21h
    jmp region_end

kepong_calc:
    inc kepong_q
    mov ax,shipping_costs1
    add ax, kepong
    mov shipping_costs1,ax 
    mov ah, 09h
    lea dx, kepong_msg
    int 21h
    jmp region_end

bukitBintang_calc:
    inc bukitBintang_q
    mov ax,shipping_costs1
    add ax, bukitBintang
    mov shipping_costs1,ax 
    mov ah, 09h
    lea dx, bukitBintang_msg
    int 21h
    jmp region_end

pudu_calc:
    inc pudu_q
    mov ax,shipping_costs1
    add ax, pudu
    mov shipping_costs1,ax 
    mov ah, 09h
    lea dx, pudu_msg
    int 21h
    jmp region_end

region_end: ; calculate item with location   
    mov ax, shipping_costs1
    lea si, totalShipCost
    call convertPlainNumToStringNum   
    mov cx,6
    lea si ,totalShipCost
    lea di,answers+2
again_p20:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p20
    mov ah, 09h
    lea dx, result_msg1
    int 21h
    jmp method

;/------------------------------------------------------------------------------------------------------------------------------------------------\
;===========================================================Shipping Methods=======================================================================
;\------------------------------------------------------------------------------------------------------------------------------------------------/

method: ;prompt user for delivery methods question
    mov ah, 09h
    lea dx, methods_title
    int 21h
    lea dx, methods_t
    int 21h
    lea dx, methods_tt
    int 21h
    lea dx, methods_q
    int 21h
    mov ah, 01h
    int 21h
    cmp al, "A"
    je pickup
    cmp al, "B"
    je instantDelivery
    cmp al, "a"
    je pickup
    cmp al, "b"
    je instantDelivery
    jne error_msg
   
;Calculation for each delivery methods

pickup:
    inc pickup_q
    mov ax,shipping_costs1
    add ax, pickup_d
    mov shipping_costs1,ax
    mov ah, 09h
    lea dx, exp_msg
    int 21h
    jmp method_end

instantDelivery:
    inc instantDelivery_q
    mov ax,shipping_costs1
    add ax, instantDelivery_d
    mov shipping_costs1,ax
    mov ah, 09h
    lea dx, std_msg
    int 21h
    jmp method_end

error_msg:
    mov ah, 09h
    lea dx, err
    int 21H
    jmp method

method_end: ;add selected method with location selected
    mov ax, shipping_costs1
    lea si, totalShipAndMethod
    call convertPlainNumToStringNum   
    mov cx,6
    lea si ,totalShipAndMethod
    lea di, finalresult_msg+58
again_p21:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p21
    jmp payDetail_scree


payDetail_scree:
  jmp payDetail_screen      ;out of jump

;===========================================================Display payment detail and calculate TAX ,DISCOUNT=======================================================
 payDetail_screen:
    mov ah,09h
    lea dx,PayDetailsHeader
    int 21h
    mov ah,09h
    lea dx,liner1
    int 21h
    jmp confirm

order:
   jmp purchase  ;out of jump

output_payment2:
    mov ax, Subtotal
    lea si, totalStr
    call convertPlainNumToStringNum   
    mov cx,10
    lea si,totalStr
    lea di,liner8+58
again_p:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p
    mov ah,09H
      lea dx,liner7
      int 21h    
      lea dx,dod
      int 21H
      lea dx,finalresult_msg
      int 21h
      lea dx,dod
      int 21H
;------------------------------------------------------------------------CALCULATE TAX PROCEED----------------------------
    ;mov ah , 00
	mov	ax , Subtotal
	mov cx ,csst1
	mul	cx
  
    mov sst4,ax

    mov bx, csst2    ; Load the value 100 into the BX register as a divisor
    XOR DX, DX        ; Clear the DX register
    div	bx
     
    MOV	sst2 , AX ;DIVIDE RESULT
    MOV sst1 , DX ;REMAINDER TO SST1

    mov ax,sst3
    add ax,sst1
    mov sst3,ax

    mov ax, sst2
    lea si, beforePoint                                     ; ======================================================09999999990=============00========================00000000=============
    call convertPlainNumToStringNum                         ;                CALCULATE TAX PROCEED
                                                             ; ======================================================09999999990=============00========================00000000=============

	mov cx,6    
    lea si,beforePoint 
    lea di,taxp+58
again_p25:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p25

       ;------------Display_DecimalPlace--------------

    XOR AX, AX
	mov	ax , sst1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div csst2

	mov	p1 , al ;DIVIDE RESULT 1
	add	p1 , 30H
	mov	sst1 , DX ;REMAINDER TO SST1

	;----------------------------
    XOR AX, AX
	mov	ax , sst1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div csst2

	mov	p2 , al ;DIVIDE RESULT 2
	add	p2 , 30H
	mov	sst1 , DX ;REMAINDER TO SST1	

	;---------------------------

      XOR AX, AX
	mov	ax , sst1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div csst2

	mov	p3 , al ;DIVIDE RESULT 3
	add	p3 , 30H
	mov	sst1 , DX ;REMAINDER TO SST1	

	;---------------------------
    ;CHECK 3RD DECIMAL POINT TO ROUND
    CMP SST1, 5
    JG ROUND
    JMP DISPLAY

ROUND:
    ADD p2, 1
    CMP p2, 40H
    JNE DISPLAY
    ADD p1, 1
    SUB p2, 10
    CMP p1, 40H
    JNE DISPLAY
    ADD SST2, 1

DISPLAY:   ;Display the part of discounnt ,tax ,total amount
                                 
    mov ah,09H
    lea dx,taxp
    int 21h
    MOV	AH , 02H
	MOV	DL , point			; display point/dod (.)
	INT 	21H

	MOV 	AH , 02H
	MOV	DL , p1				; display quotient store in p1
	INT 	21h

	MOV 	AH , 02H
	MOV	DL , p2			; display quotient store in p2
	INT 	21h

	MOV 	AH , 02H
	MOV	DL , p3			; display quotient store in p3
	INT 	21h
    mov ah,09H
    jmp check_discount
;==================================================================DISCOUNT CALCULATION=============================================================================================
    check_discount:
    mov ax, Subtotal                       
    cmp ax, 40     ; Compare if greater than 40 for 12% discount
    jA dis12
    cmp ax, 15      ; Compare if greater than 15 for 6% discount
    jAE disc6  
    cmp ax, 60      ; no discount
    jB discount_no  

    dis12:
      jmp disc12

discount_no :
    mov ah,09H
    lea dx, discmsgN
    int 21H
    jmp output_payment3

disc6:
    ; 6% discount
  
    mov ah , 00
	mov	ax ,Subtotal       
	mov cx ,d1
	mul	cx

    mov dt9,ax

    mov bx, Cdp2    ; Load the value 100 into the BX register as a divisor
    XOR DX, DX        ; Clear the DX register
    div	bx
    MOV	dt2 , AX ;DIVIDE RESULT
    MOV dt1 , DX ;REMAINDER TO dt1
   
    mov ax, dt2
    lea si, beforePoint2
    call convertPlainNumToStringNum
	mov cx,6
    lea si,beforePoint2
    lea di,  discmsg6+58
again_p28:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p28
	;------------Display_DecimalPlace--------------
    XOR AX, AX
	mov	ax , dt1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2

	mov	dpt1 , al ;DIVIDE RESULT 1
	add	dpt1 , 30H
	mov	dt1 , DX ;REMAINDER TO SST1

	;----------------------------
    XOR AX, AX
	mov	ax , dt1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2
	mov	dpt2 , al ;DIVIDE RESULT 2
	add	dpt2 , 30H
	mov	dt1 , DX ;REMAINDER TO dt1	
	;---------------------------
    XOR AX, AX
	mov	ax , dt1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2
	mov	dpt3 , al ;DIVIDE RESULT 3
	add	dpt3 , 30H
	mov	dt1 , DX ;REMAINDER TO dt1
	;---------------------------
    ;CHECK 3RD DECIMAL POINT TO ROUND
    CMP dt1, 5
    JG ROUND1
    JMP DISPLAY1
ROUND1:
    ADD dpt2, 1
    CMP dpt2, 40H
    JNE DISPLAY1
    ADD dpt1, 1
    SUB dpt2, 10
    CMP dpt1, 40H
    JNE DISPLAY1
    ADD dt2, 1
DISPLAY1:
    mov ah, 09
    lea dx, discmsg6
    int 21H
	MOV	AH , 02H
	MOV	DL , point			; display point/dod (.)
	INT 	21H
	MOV 	AH , 02H
	MOV	DL , dpt1				; display quotient store in dpt1
	INT 	21h
	MOV 	AH , 02H
	MOV	DL , dpt2			; display quotient store in dpt2
	INT 	21h
	MOV 	AH , 02H
	MOV	DL , dpt3			; display quotient store in dpt3
	INT 	21h
    jmp output_payment3

disc12:             
    ; 12% discount
    mov ah , 00
	mov	ax ,Subtotal 
	mov cx ,d2
	mul	cx

    mov dt9,ax

    mov bx, Cdp2    ; Load the value 100 into the BX register as a divisor
    XOR DX, DX        ; Clear the DX register
    div	bx
    MOV	dt4 , AX ;DIVIDE RESULT
    MOV dt3 , DX ;REMAINDER TO dt3
   
    mov ax, dt4
    lea si, beforePoint2
    call convertPlainNumToStringNum
	mov cx,6
    lea si,beforePoint2
    lea di, discmsg12+58
again_p30:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p30
	;------------Display_DecimalPlace--------------
    XOR AX, AX
	mov	ax , dt3
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2
	mov	dpt4 , al ;DIVIDE RESULT 1
	add	dpt4 , 30H
	mov	dt3 , DX ;REMAINDER TO dt3
	;----------------------------
    XOR AX, AX
	mov	ax , dt3
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2
	mov	dpt5 , al ;DIVIDE RESULT 2
	add	dpt5, 30H
	mov	dt3 , DX ;REMAINDER TO dt1
	;---------------------------
    XOR AX, AX
	mov	ax , dt3
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2
	mov	dpt6 , al ;DIVIDE RESULT 3
	add	dpt6 , 30H
	mov	dt3 , DX ;REMAINDER TO dt1
	;---------------------------
    ;CHECK 3RD DECIMAL POINT TO ROUND
    CMP dt1, 5
    JG ROUND2
    JMP DISPLAY2

ROUND2:
    ADD dpt5, 1
    CMP dpt5, 40H
    JNE DISPLAY2
    ADD dpt4, 1
    SUB dpt5, 10
    CMP dpt4, 40H
    JNE DISPLAY2
    ADD dt4, 1

DISPLAY2:
    mov ah,09h
    lea dx, discmsg12
    int 21H
	MOV	AH , 02H
	MOV	DL , point			
	INT 	21H
	MOV 	AH , 02H
	MOV	DL , dpt4				
	INT 	21h
	MOV 	AH , 02H
	MOV	DL , dpt5			
	INT 	21h
	MOV 	AH , 02H
	MOV	DL , dpt6			
	INT 	21h
    jmp output_payment3
;=================================================Calculate_TotalAmount===================================
output_payment3:
    mov ah , 00


    mov ax ,Subtotal
	mov cx ,100
	mul	cx
    add subt,ax

    mov ax ,shipping_costs1
	mov cx ,100
	mul	cx
    add subt,ax
 
    mov ax,subt
    add ax,sst4
    mov subt,ax

    mov ax,subt
    sub ax,dt9
    mov subt,ax

    mov bx, Cdp2    ; Load the value 100 into the BX register as a divisor
    XOR DX, DX        ; Clear the DX register
    div	bx
    MOV	gain2 , AX 
    MOV gain1 , DX 
      

    mov ax, gain2
    lea si, totalamountS
    call convertPlainNumToStringNum
    mov cx,6
    lea si, totalamountS 
    lea di,liner10+58
again_p36:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop again_p36  

    XOR AX, AX
	mov	ax , gain1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2

	mov	c1 , al ;DIVIDE RESULT 1
	add	c1 , 30H
	mov	gain1 , DX ;REMAINDER TO SST1
	;----------------------------
    XOR AX, AX
	mov	ax , gain1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2
	mov	c2 , al ;DIVIDE RESULT 2
	add	c2 , 30H
	mov	gain1 , DX ;REMAINDER TO dt1	
	;---------------------------
    XOR AX, AX
	mov	ax , gain1
	mov	dx , 0
	mov	bx , 10 ; = ADD 0 BEHIND THEN DEVIDE
	mul	bx
    div Cdp2
	mov	c3 , al ;DIVIDE RESULT 3
	add	c3 , 30H
	mov	gain1 , DX ;REMAINDER TO dt1
	;---------------------------
    ;CHECK 3RD DECIMAL POINT TO ROUND
    CMP gain1, 5
    JG ROUND3
    JMP DISPLAY3
ROUND3:
    ADD c2, 1
    CMP c2, 40H
    JNE DISPLAY3
    ADD c1, 1
    SUB c2, 10
    CMP c1, 40H
    JNE DISPLAY3
    ADD gain2, 1

 DISPLAY3:             
    mov ah,09h                                                          ;++++++++++++++++++++++++++++++++++++++++++++++++++++++KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK
    lea dx,liner9
    int 21h
    lea dx,point
    int 21h   
    mov ah, 02h
    mov dl, c1 ; display quotient stored in c1
    int 21h
    mov ah, 02h
    mov dl, c2 ; display quotient stored in c2
    int 21h
    mov ah, 02h
    mov dl, c3 ; display quotient stored in c3
    int 21h

    mov ah,09h 
    lea dx,linerL
    int 21h
    jmp proceed_pay

confirm:  
	mov al,burger_qty
	cmp al,0
	jg burgerR
    jmp confirm2

 burgerR:
    mov ah,0
    mov bl,10
    div bl
    add al,30H
    mov liner3+42,al
    add ah,30H
    mov liner3+43,ah  
    jmp display_caseR

display_caseR:
    mov ah,09H
    lea dx,liner3
    int 21H
    lea dx,dod
    int 21H
    mov ah,09H
    lea dx,Sub_burger1
    int 21h
    jmp confirm2

confirm2:
    mov al, pizza_qty
	cmp al,0
	jg Book_storyR
    jmp confirm3
    
Book_storyR:
    mov ah,0
    mov bl,10
    div bl
    add al,30H
    mov liner4+42,al
    add ah,30H
    mov liner4+43,ah
	jmp display_bookR

display_bookR:
    mov ah,09H
	lea dx,liner4
	int 21H
    lea dx,dod
	int 21H
    mov ah,09H
    lea dx,Sub_pizza1
    int 21h
    jmp confirm3

confirm3:
    mov al,dessert_qty
	cmp al,0
	jg dessert_qtyR
    jmp confirm4

 dessert_qtyR:
    mov ah,0
    mov bl,10
    div bl
    add al,30H
    mov liner5+42,al
    add ah,30H
    mov liner5+43,ah
	jmp display_dessertR
    
display_dessertR:
    mov ah,09H
	lea dx,liner5
	int 21H
    lea dx,dod
	int 21H
    mov ah,09H
    lea dx, Sub_dessert1
    int 21h
	jmp confirm4

confirm4:
    mov al,drink_qty
	cmp al,0
	jg drink_qtyR
    jmp output_payment2

 drink_qtyR:
    mov ah,0
    mov bl,10
    div bl
    add al,30H
    mov liner6+42,al
    add ah,30H
    mov liner6+43,ah
	jmp display_end

display_end:
    mov ah,09H
	lea dx,liner6
	int 21H
    lea dx,dod
	int 21H
    mov ah,09H
    lea dx,Sub_drink1
    int 21h
    jmp output_payment2
;========================================================================================================================================================================================================================================
proceed_pay:
        mov ah,09
        lea dx , proceed_payment
        int 21H
        mov ah,01h
        int 21h
        mov bl,al
       cmp bl,'y'
        je pay_now                                               ;+++++++++++++++++==========================================================================
        cmp bl,'n'                                            ;+++++++++++++++++==========================================================================
        je menu_pag                                   ;+++++++++++++++++==========================================================================
        cmp bl,'Y'
        je pay_now
        cmp bl,'N'
        je menu_pag
        mov ah,09H
        lea dx,yN_invalid
        int 21H
        jmp proceed_pay

menu_pag:
   jmp menu_page

pay_now:
    MOV AH, 00h     ; Set video mode
    MOV AL, 03h     ; Mode 3 - 80x25 color text mode
    INT 10h
    mov ah,09H
    lea dx,total_payment
    int 21h
    mov ah,09H
    lea dx,totalamountS
    int 21h
    lea dx,point
    int 21h   
    mov ah, 02h
    mov dl, c1 ; display quotient stored in c1
    int 21h
    mov ah, 02h
    mov dl, c2 ; display quotient stored in c2
    int 21h
    mov ah, 02h
    mov dl, c3 ; display quotient stored in c3
    int 21h
    jmp promptBank

promptBank:
	; enter string
	lea dx, prompt_BankCard
	mov ah, 09h
	int 21h

	; scan string3
	lea dx, string3
	mov ah, 0Ah
	int 21h

	; count length of Bank_card
	lea si, Bank_card
	xor cx, cx
CountLength2:
	cmp byte ptr [si], '$'
	je EndCountLength2
	inc si
	inc cx
	jmp CountLength2

EndCountLength2:
	; compare string length
	cmp cl, string3 + 1
	jne NotEqual3
	; load strings to registers
	lea si, Bank_card
	lea di, string3 + 2

LoopCompare3:
	; compare string3
	mov al, byte ptr [si]
	cmp al, byte ptr [di]
	jne NotEqual3
	inc si
	inc di
	loop LoopCompare3
	jmp Equal3
NotEqual3:
	lea dx, output6
	mov ah, 9
	int 21h
	jmp promptBank
Equal3:
	lea dx, output5
	mov ah, 9
	int 21h
     jmp cvvcmp

cvvcmp:
     
     lea dx, prompt_CVV
	mov ah, 09h
	int 21h

	; scan string4
	lea dx, string4
	mov ah, 0Ah
	int 21h

	; count length of  CVV
	lea si,  CVV
	xor cx, cx
CountLength6:
	cmp byte ptr [si], '$'
	je EndCountLength6
	inc si
	inc cx
	jmp CountLength6

EndCountLength6:
	; compare string length
	cmp cl, string4 + 1
	jne NotEqual6
	; load strings to registers
	lea si, CVV
	lea di, string4 + 2

LoopCompare6:
	; compare string4
	mov al, byte ptr [si]
	cmp al, byte ptr [di]
	jne NotEqual6
	inc si
	inc di
	loop LoopCompare6
	jmp Equal6
NotEqual6:
	lea dx, output8
	mov ah, 9
	int 21h
	jmp cvvcmp
Equal6:
	lea dx, output7
	mov ah, 9
	int 21h
     jmp end_proceed


end_proceed:

    mov ah,09H
    lea dx,ReceiptHeaderl
    int 21h
    mov ah,09H
    lea dx,linerL
    int 21h

    mov ah,09H
    lea dx,summary1
    int 21h
    mov ah,09H
    lea dx,totalamountS
    int 21h
    lea dx,point
    int 21h   
    mov ah, 02h
    mov dl, c1 ; display quotient stored in c1
    int 21h
    mov ah, 02h
    mov dl, c2 ; display quotient stored in c2
    int 21h
    mov ah, 02h
    mov dl, c3 ; display quotient stored in c3
    int 21h

    mov al,attempt
    add al,30H
    mov summary2+50,al
    mov ah,09H
    lea dx,summary2
    int 21h

    mov ah,09H
    lea dx,summary3
    int 21h
    jmp check_ship
  
check_ship:
     mov al,ampang_q
     cmp al,1
     je display_ampang

    mov al,bangsar_q
     cmp al,1
     je display_bangsar

     mov al,sentul_q
     cmp al,1
     je display_sentul

     mov al,wangsaMaju_q
     cmp al,1
     je display_wangsaMaju

     mov al,kepong_q
     cmp al,1
     je display_kepong

     mov al,bukitBintang_q
     cmp al,1
     je display_bukitBintang

     mov al,pudu_q
     cmp al,1
     je display_pudu
    

display_ampang:
   mov ah,09H
   lea dx,ampang_s
   int 21h
   jmp display_plus

display_bangsar:
   mov ah,09H
   lea dx,bangsar_s
   int 21h
   jmp display_plus

display_sentul:
   mov ah,09H
   lea dx,sentul_s
   int 21h
   jmp display_plus

display_wangsaMaju:
   mov ah,09H
   lea dx,wangsaMaju_s
   int 21h
   jmp display_plus

display_kepong:
   mov ah,09H
   lea dx,kepong_s
   int 21h
   jmp display_plus

display_bukitBintang:
   mov ah,09H
   lea dx,bukitBintang_s
   int 21h
   jmp display_plus

display_pudu:
   mov ah,09H
   lea dx,pudu_s
   int 21h
   jmp display_plus


display_plus:
   mov ah,09H
   lea dx,splus
   int 21H
   jmp method_check

method_check:
     mov al,pickup_q
     cmp al,1
     je display_pickup

    mov al,instantDelivery_q
     cmp al,1
     je display_instantDelivery
    
display_pickup:
   mov ah,09H
   lea dx,pickup_s
   int 21h
   jmp end_proceed2

display_instantDelivery:
    mov ah,09H
   lea dx,instantDelivery_s
   int 21h
   jmp end_proceed2

end_proceed2:
    mov ah,09H
    lea dx,linerL
    int 21h

    mov ah,09H
    lea dx,thanks
    int 21h

    mov ah,09H
    lea dx,press
    int 21h

    MOV	AH , 01H				; accept a character
	INT	21H				; the char accepted will be store automatically to AL register

    mov attempt,0
    mov chickenBurger,0
    mov beefBurger,0
    mov pepperoniPizza,0
    mov cheesePizza,0
    mov iceCream,0
    mov applePie,0
    mov cocacola,0
    mov pepsi,0
    mov ampang_q,0
    mov bangsar_q,0
    mov sentul_q,0
    mov wangsaMaju_q,0
    mov kepong_q,0
    mov bukitBintang_q,0
    mov pudu_q,0
    mov pickup_q,0
    mov instantdelivery_q,0
    mov subtotal,0
    mov burger_qty,0
    mov sum_price_burger,0
    mov pizza_qty,0
    mov sum_price_pizza,0
    mov dessert_qty,0
    mov sum_price_dessert,0
    mov drink_qty,0
    mov sum_price_drink,0
    mov totalamount,0
    call main2
menu_page:		
   call main2

exits1:
     MOV AH, 00h     ; Set video mode
     MOV AL, 03h     ; Mode 3 - 80x25 color text mode
     INT 10h
     MOV AH, 4Ch ;
     INT 21H
main2 endp
convertPlainNumToStringNum proc
    mov tenthousand, 0
    mov thousand, 0
    mov hundred, 0
    mov ten, 0
    mov one, 0

numberrepeatnumber:
    cmp ax, 10
    jae numberincrementTen
    mov one, al
    jmp numberdonerepeatnumber

numberincrementTen:
    inc ten
    sub ax, 10
    cmp ten, 10
    jae numberincrementHundred
    jmp numberrepeatnumber

numberincrementHundred:
    inc hundred
    sub ten, 10
    cmp hundred, 10
    jae numberincrementThousand
    jmp numberrepeatnumber

numberincrementThousand:
    inc thousand
    sub hundred, 10
    cmp thousand, 10
    jae numberincrementTenThousand
    jmp numberrepeatnumber

numberincrementTenThousand:
    inc tenthousand
    sub thousand, 10
    jmp numberrepeatnumber

numberdonerepeatnumber:
    cmp tenthousand, 0
    jne numberprintTenThousand
    cmp thousand, 0
    jne numberprintThousand
    cmp hundred, 0
    jne numberprintHundred
    cmp ten, 0
    jne numberprintTen
    jmp numberprintOne

numberprintTenThousand:
    add tenthousand, 30h
    mov al, tenthousand
    mov byte ptr [si], al
    inc si

numberprintThousand:
    add thousand, 30h
    mov al, thousand
    mov byte ptr [si], al
    inc si

numberprintHundred:
    add hundred, 30h
    mov al, hundred
    mov byte ptr [si], al
    inc si

numberprintTen:
    add ten, 30h
    mov al, ten
    mov byte ptr [si], al
    inc si

numberprintOne:
    add one, 30h
    mov al, one
    mov byte ptr [si], al
    inc si
    ret
convertPlainNumToStringNum endp
end
