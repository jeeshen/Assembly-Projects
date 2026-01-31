.MODEL SMALL
.STACK 100H
.DATA
     ;==========Login Messages==========
    newline         DB 0Dh, 0Ah, '$' 
    line            DB " ---------------------------------", 0Dh, 0Ah,"$"
    WelcomeMessages DB "|   Welcome to ABC Restaurant !   |", 0Dh, 0Ah,"$"
	LoginMessages   DB "|         [1]. Login              |", 0Dh, 0Ah,"$"
	ExitMessages    DB "|         [2]. Exit               |", 0Dh, 0Ah,"$"
	SelectMessages  DB "	Please select an option: ","$"
	Option          DB ?                      
	
	goodbyeMessages DB 13,10,"	Thank you for using! Goodbye!$"
	ERRORMessages1  DB 13,10,"  ERROR: Please select a valid option!$"
	
	;==========Main Menu Message==========
    mainMenuMsg     DB '|           Main Menu             |', 0Dh, 0Ah, '$'
    option1Msg      DB '|       [1]. Order Food           |', 0Dh, 0Ah, '$'
    option2Msg      DB '|       [2]. Modify Food          |', 0Dh, 0Ah, '$'
    option3Msg      DB '|       [3]. Search Order         |', 0Dh, 0Ah, '$'
    option4Msg      DB '|       [4]. View Food Orders     |', 0Dh, 0Ah, '$'
    option5Msg      DB '|       [5]. Exit                 |', 0DH, 0AH, "$"
    optionPrompt    DB '    Enter your choice (1-4): $'
    invalidMsg      DB 0Dh, 0Ah, 'Invalid choice. Try again.', 0Dh, 0Ah, '$'

    ;==========Food Menu Message==========
    foodMenuMsg     DB '|          Food Menu              |', 0Dh, 0Ah, '$'
    pizzaMsg        DB '|       [1]. Pizza - RM10.75      |', 0Dh, 0Ah, '$'
    burgerMsg       DB '|       [2]. Burger - RM8.25      |', 0Dh, 0Ah, '$'
    saladMsg        DB '|       [3]. Salad - RM5.50       |', 0Dh, 0Ah, '$'
    
    ;==========Add Order Message==========
    orderPrompt      DB '  Enter your choice (1-3): $'
    quantityPrompt   DB '  Enter quantity (1-9)   : $' 
    MsgOrder         DB 'Do you want to continue or exit order(N) ? (Y/N): $  ' 
    MsgContinueOrder DB 'Do you want to continue ordering? (Y/N): $', 0
        
    ;==========Modify Order Message==========
    deletePrompt     DB 'Enter the item number to delete (1-3): $'
    modifyPrompt     DB 'Enter the item number to modify (1-3): $'
    modifyItemPrompt DB 'Enter new item by follow our menu (1-3):', "$"
    modifyQtyPrompt  DB 'Enter new quantity (1-9): $' 
    
    ;==========Display Result Message==========
    viewOrderMsg    DB '   Your current orders:', 0Dh, 0Ah, '$'
    noOrderMsg      DB '    No orders yet.', 0Dh, 0Ah, '$'
    totalPriceMsg   DB 0Dh, 0Ah, 'Total Price: RM$'     
    xMsg            DB ' x $' 
    quantityMsg     DB '|                          X   $  |'
    taxMsg          DB "Service Tax (6%) : RM","$"
    
    ;==========Search Food Message
    promptSearch    DB '    Enter food number: $'
    error1          DB '    Invalid searching number!$'
    error2          DB '    Item not found!$'
    searchqty       DB ' Total Quantity for searching item : $'
    
    ;==========Validation Message==========
    MsgInvalidChoice   DB 'Invalid choice, please enter Y or N.$', 0  
    invalidQuantityMsg DB 'Invalid choice, please enter (1-9).$',0 

    ;==========Array For Price==========
    quantities      DB 3 DUP(0) ; Stores quantity for Pizza, Burger, Salad
    prices          DB 10, 8, 5  ; Prices for Pizza, Burger, Salad
    pricesFloat     DB 75, 25, 50
    totalPrice      DW 0
    tempnum         DW 0 

    total           DW 0
    totalFloat      DW 0 
    receiptorder    DB 3 DUP(0)
    msgTotal db "Total Price(After tax) : RM","$"
    
    
    calTax          DB 6
    
    tax             DW 0  
    taxfloat        DW 0
    taxfloat2       DW 0 
    
    totalAmount      DW 0
    totalAmountFloat DW 0
     
    ;==========Login==========

	LoginVar LABEL BYTE
	MAXLoginVar DB 8
	ACTLoginVar DB ?
	InputLoginVar DB 8 DUP("$")

	PasswordEnter LABEL BYTE
	MaxPasswordEnter DB 20
	ActPasswordEnter DB ?
	InputPasswordEnter DB 20 DUP("$") 
	 
    PaymentorderPrompt DB "Selected Payment Method(1-3):", "$"
    PaymentMenu1  DB "|            [1].  TNG             |", 13, 10, "$"
    PaymentMenu2  DB "|            [2].  BANK            |", 13, 10, "$"
    PaymentMenu3  DB "|            [3].  CASH            |", 13, 10, "$"
    methodTng     DB "Payment Method: TNG", 13, 10, "$"
    methodBank    DB "Payment Method: Bank Card", 13, 10, "$"
    methodCash    DB "Payment Method: Cash", 13, 10, "$" 
    Successfull   DB 'Payment Successful ! ', 13, 10, "$"   
    AddedSuccessfulMsg DB '  Successfull Add Order ! ', 13, 10, "$"    
    paymentMethodSelected DB 0   ; To store the selected payment method  
    noPaymentMsg  DB 'You haven''t chosen the payment, please check in view order.$',13, 10, "$"
    
    confirmMsg    DB 'Do you want to make any adjustments? : $'


	PromptEnterAcc      DB 13,10,"Please enter your account number: ","$"
	PromptEnterPass     DB 13,10,"Please enter your password: ","$"
	PromptLoginSuccess  DB 13,10,"Login successfully!", 13, 10, "$"
	welcomeMainMenu     DB 13,10,"Welcome to the main menu! ", 13, 10, "$"
	errorMsg1 DB 13,10,"Please enter a valid account number", 13, 10, "$"
	errorMsg2 DB 13,10,"Wrong password! Please re-enter your password$", 13, 10, "$"

	contMsg   DB 13,10,"Press any key to continue...", 13, 10, "$"


    ;===========User Variable==========

	UserAcc1 DB '1234$'
	UserAcc2 DB '2234$'

	UserAccCount db 4

	UserName1 DB 'Sew Zhi Yeng$'
	UserName2 DB 'Yeoh Xi Yuan$'
	
	UserPassword1 DB '2309012$'
	UserPassword2 DB '1234567$'
	
	UserPasswordCount db 7

	UserInterest DW 0,0
	UserInterestFloat DW 0,0
		
	tempval db 9
	var db 99
	
	slc db 0 
	 
	 
	;=========Convert Decimal=========
	Convertdec 	db 5
				db ?
				db 5 dup("$")
	
	
	;=========Fixed Deposit Variable==========

	fixedDep dw 0
	fixedDepFloat dw 0
	interest dw 0
	interestFloat dw 0

    ;=========Print 2 Digit & 4 Digit Variable=======

	ten dw 10
	hundred dw 100
	thousand dw 1000
	convertUsed dw 1000,100,10,1
	

								
    ;=========Print 2 Digit========== 
    
    PRINT2DIGIT MACRO NUM
    	MOV AX,NUM
    	MOV BX,TEN
    	DIV BL
    	MOV BH,AH
    	
    	MOV AH,02H      ;Print ten digit
    	MOV DL,AL    
    	ADD DL,30H
    	INT 21H
    	
    	MOV AH,02H      ;Print one digit
    	MOV DL,BH
    	ADD DL,30H
    	INT 21H
    	
    ENDM
    
    ;=========Print 4 Digit==========
    
    PRINT4DIGIT MACRO NUM
    	MOV AX,NUM
    	MOV BX,hundred
    	DIV BL
    	PUSH AX         ;Save value AX to stack
    	
    	MOV AH,0
    	MOV BX,ten
    	DIV BL
    	mov bh,ah
    	
    	MOV AH,02H
    	MOV DL,AL
    	ADD DL,30H
    	INT 21H
    
    	MOV AH,02H
    	MOV DL,bh
    	ADD DL,30H
    	INT 21H
    	
    	POP  AX
    	XCHG AH,AL
    	
    	MOV AH,0
    	MOV BX,ten
    	DIV BL
    	MOV BH,AH
    	
    	MOV AH,02H
    	MOV DL,AL
    	ADD DL,30H
    	INT 21H
    	
    	
    	MOV AH,02H
    	MOV DL,BH
    	ADD DL,30H
    	INT 21H
    	
    ENDM
    
    ;==========PRINT FLOAT==========
    PRINTFLOAT Macro
    
    	MOV AH,02H
    	MOV DL,'.'
    	INT 21H
    
    ENDM
    
    
    ;==========PRINT CHAR==========
    printchar macro Input
    	mov ah,02h
    	mov dl,Input
    	int 21h
    ENDM
    
    ;==========PRINT STRING==========
    PRINTSTRING MACRO CHARINPUT
    	MOV AH,09H
    	LEA DX,CHARINPUT
    	INT 21H
    ENDM
    
    ;==========SCAN CHAR===========
    SCANCHAR MACRO
    	MOV AH,01H
    	INT 21H
    ENDM
    
    ;==========SCAN DIGIT==========
    SCANDIGIT MACRO
    	MOV AH,01H
    	int 21h
    	SUB AL,30H
    ENDM
    
    ;===========SCAN STRING==========
    SCANSTRING MACRO STRINGINPUT
    	
    	MOV AH,0AH
    	LEA DX,STRINGINPUT
    	INT 21H
    
    ENDM
    
    ;==========WAIT FOR ANY KEY PRESS==========
    PRESS MACRO
    	MOV AH, 01H
        INT 21H
    ENDM

.CODE 
    
    ;=========LOGIN==========
    LOGIN PROC  
        
    	MOV SI,0
    	MOV CL,UserAccCount
    	MOV CH,0
    	MOV BH,ACTLoginVar
    	CMP UserAccCount,BH
    	JNE DIF
    	
    	ACC1:
    	
    		MOV BL,InputLoginVar[SI]
    		CMP UserAcc1[SI],BL
    		
    		JNE ACC2		
    		INC SI
    		
    	LOOP ACC1
    	
    	mov tempval,5
    	jmp endLogin

    	ACC2:
    		MOV BL,InputLoginVar[SI]
    		CMP UserAcc2[SI],BL
    		
    		JNE DIF		
    		INC SI

    	LOOP Acc2
    	
    	mov tempval,3
    	jmp endLogin
    	
    	DIF:
    	PRINTSTRING errorMsg1
    	PRINTSTRING newline
    	jmp MainLoop
    	
    	endLogin:
        RET
    	
    LOGIN endp 
    
    ;==========Check Password==========
    passwordLogin Proc
    
    	MOV SI,0
    	MOV CL,UserPasswordCount
    	MOV CH,0
    	MOV BH,ActPasswordEnter
    	CMP UserPasswordCount,BH
    	JNE InvalidPassword
    	
    	PassAcc1:
       		cmp tempval,5
    		jne PassAcc2
    		
    		MOV BL,InputPasswordEnter[SI]
    		CMP UserPassword1[SI],BL
    		
    		JNE Acc2		
    		INC SI
    		
    	LOOP PassAcc1
    	
    	mov var,0
    	jmp endpasswordLogin
    	
    	PassAcc2:
    		cmp tempval,3
    		jne InvalidPassword
    	
    		MOV BL,InputPasswordEnter[SI]
    		CMP UserPassword2[SI],BL
    		
    		JNE InvalidPassword		
    		INC SI
    		
    	LOOP PassAcc2
    	
    	mov var,1
    	jmp endpasswordLogin
    	
    	InvalidPassword:
    	PRINTSTRING	errorMsg2
    	PRINTSTRING newline
    	jmp MainLoop
    
    	endpasswordLogin:
    	PRINTSTRING PromptLoginSuccess
    	
    	endFunc:
    	ret
    
    passwordLogin endp
    
    ;;==========Print prices==========
    PRINTPRICES proc
    	
    	MOV AL,PRICES
    	PRINT4DIGIT AX
    	
    	PRINTFLOAT
    	
    	MOV AL,PRICESFLOAT
    	PRINT2DIGIT AX
    	
    	returnUserBalance:
    		RET
    	
    PRINTPRICES ENDP
                 
                 
    
    ;==========6% Service Tax===========
     servicetax proc
        
    	mov ax,totalprice
	    MUL caltax
	    xor dx,dx           ;Clear DX register (no leftover value)
	    DIV hundred         ;AH(REMAINDER), AL(QUOTIENT)		
        MOV TAX,AX          ;Store integer part
        mov taxfloat,dx     ;Store remainder in taxfloat
	    
	
	    MOV AX,totalFLOAT
	    MUL caltax	
	    xor dx,dx
	    DIV hundred
	    add TAXFLOAT,AX     ;Add quotient to float1
        add taxfloat2,dx    ;Add remainder to float2

    	
    	ret
    
    servicetax endp       
    
    MAIN PROC
        MOV AX, @DATA
        MOV DS, AX
    
        CALL MainLoop
    
        ; End program
        MOV AH, 4Ch
        INT 21h
    MAIN ENDP
     
     
    ;==========Main For Login==========
    MainLoop Proc
        
    	PRINTSTRING NEWLINE 
        PRINTSTRING line
        PRINTSTRING WelcomeMessages     
        printstring line
        
        PRINTSTRING	LoginMessages
    	PRINTSTRING ExitMessages  
    	
    	PRINTSTRING line
    	PRINTSTRING SelectMessages
    	SCANDIGIT
    	
    	; Check if it's a numeric character
        CMP AL, 1
        JL InvalidOption
        
        CMP AL, 2
        JG INVALIDOPTION
        
    	MOV OPTION,AL
    		
    	CMP OPTION,1
    	JNE OPTIONCONT 
    	JMP LOGINFUNC
    	
    	OPTIONCONT:
    	CMP OPTION,2
    	JMP EXIT
    	
    	INVALIDOPTION:
    	PRINTSTRING ERRORMessages1
    
    	LOGINFUNC:
    	
    	PRINTSTRING NEWLINE
    	PRINTSTRING PromptEnterAcc
    	SCANSTRING LOGINVAR
    	
    	CALL LOGIN
    	PRINTSTRING NEWLINE
    	
    	PRINTSTRING PromptEnterPass
    	SCANSTRING PASSWORDENTER
    	
    	CALL PASSWORDLOGIN
    	PRESS    
    	
    	Jmp MainMenu

    MainLoop ENDP
    
    
    ;==========Display main menu options==========
    
    MainMenu PROC
        
        PRINTSTRING NEWLINE
        PRINTSTRING LINE   
        
        LEA DX, mainMenuMsg
        MOV AH, 09h
        INT 21h
        
        PRINTSTRING LINE
        LEA DX, option1Msg
        MOV AH, 09h
        INT 21h
    
        LEA DX, option2Msg
        MOV AH, 09h
        INT 21h
    
        LEA DX, option3Msg
        MOV AH, 09h
        INT 21h
    
        LEA DX, option4Msg
        MOV AH, 09h
        INT 21h   
        
        LEA DX, option5Msg
        MOV AH,09H
        INT 21H
        
        PRINTSTRING LINE 
        
        LEA DX, optionPrompt
        MOV AH, 09h
        INT 21h
    
        ; Get user input
        MOV AH, 01h
        INT 21h
        SUB AL, 30h    ; Convert ASCII to number (0-9)
        MOV BL, AL     ; Store the choice in BL
    
        CMP BL, 1
        JE OrderFood 
        
        CMP BL, 2
        JE JMP_ModifyFood
        
        CMP BL, 3
        JE JMP_SearchFood  
        
        CMP BL, 4
        JE JMP_ViewOrders  
        
        CMP BL, 5
        JE JMP_EXIT
        
        ; Invalid choice
        LEA DX, invalidMsg
        MOV AH, 09h
        INT 21h         
        
        JMP MainMenu

        JMP_ModifyFood:
        call ModifyFood

        JMP_SearchFood:
        jmp SearchFood

        JMP_ViewOrders:
        jmp ViewOrders

        JMP_EXIT:
        jmp EXIT
    MainMenu ENDP
    
    

; ========== Display food menu ==========    
OrderFood PROC

    ;----Display Menu----
    PRINTSTRING NEWLINE
    PRINTSTRING LINE

    LEA DX, foodMenuMsg
    MOV AH, 09h
    INT 21h 

    PRINTSTRING LINE

    LEA DX, pizzaMsg
    MOV AH, 09h
    INT 21h

    LEA DX, burgerMsg
    MOV AH, 09h
    INT 21h

    LEA DX, saladMsg
    MOV AH, 09h
    INT 21h

    PRINTSTRING LINE

    ;----Get user choice----                   
    GetFoodChoice:     
    
        LEA DX, newline
        MOV AH, 09h
        INT 21h
        
        LEA DX, orderPrompt
        MOV AH, 09h
        INT 21h
    
        MOV AH, 01h    ; Get user input
        INT 21h
        SUB AL, 30h    ; Convert from ASCII to integer        
        

        
        ; Validate input range
        CMP AL, 1
        JB InvalidOrderChoice  ; Jump to error if input is below 1       
        
        CMP AL, 3
        JA InvalidOrderChoice  ; Jump to error if input is above 3
    
        MOV BL, AL 
        push bx           
        JMP GetQuantity        
        
    ;----Display invalid message----
    InvalidOrderChoice: 
    
        LEA DX, newline
        MOV AH, 09h
        INT 21h
        
        LEA DX, invalidMsg
        MOV AH, 09h
        INT 21h    
        
        LEA DX, newline
        MOV AH, 09h
        INT 21h   
    
    
        ; Validate response for retry
        JMP ValidateRetryChoice 
        
        LEA DX, newline
        MOV AH, 09h
        INT 21h      
        
    ;----Get quantity input----

GetQuantity:
    ; Display a newline
    LEA DX, newline
    MOV AH, 09h
    INT 21h
    
    ; Display quantity prompt
    LEA DX, quantityPrompt
    MOV AH, 09h
    INT 21h

    ; Clear CX to use as a counter
    XOR CX, CX                  ; Counter for digits read
    XOR AX, AX                  ; Clear AX to hold the final quantity
    mov tempnum,0
GetQuantityLoop:
    MOV AH, 01h                 ; Read character
    INT 21h                     ; Get character into AL
    xor ah,ah
    CMP AL, 13                  ; Check for Enter key (ASCII 13)
    JE EndGetQuantity           ; If Enter pressed, finish input

    SUB AL, 30h                 ; Convert ASCII to digit (0-9)
    CMP AL, 1                   ; Check if valid digit
    JB InvalidQuantityChoice     ; If below 1, jump to error
    CMP AL, 9                   ; Check if valid digit
    JA InvalidQuantityChoice     ; If above 9, jump to error
    CMP CX,1 
    jne skipMultiply

    ; Multiply current quantity by 10
    MOV BX, 10                  ; BX = 10
    MUL BX                      ; AX = AX * 10

    skipMultiply:
    ; Move the valid digit into DL and add to AX
    add tempnum,ax

    INC CX                      ; Increment character count
    JMP GetQuantityLoop         ; Loop for next character



EndGetQuantity:
    cmp cx,2 
    jne EndGetQuantity2
    xor dx,dx
    mov ax,tempnum
    mov bx,10
    div bx 
    mov tempnum,ax 
    mov ax,dx 
    mov bx,10 
    mul bx
    add tempnum,ax
    EndGetQuantity2:
    ; Prepare to store the quantity in the array
    pop bx
    xor bh,bh
    DEC BL                      ; Convert to 0-based index (quantities[2] -> 1)

    mov ax,tempnum
    mov tempnum,0
    ; Store the value in the quantities array
    ADD [quantities + BX], AL ; Store AX (16-bit quantity) into the array
    JMP ContinueOrder
          
 
    ;----Display invalid quantity message----         
    InvalidQuantityChoice:     
        LEA DX, newline
        MOV AH, 09h
        INT 21h    
        
        LEA DX, invalidQuantityMsg
        MOV AH, 09h
        INT 21h  
        
        LEA DX, newline
        MOV AH, 09h
        INT 21h   
    
        JMP GetQuantity
    
    ContinueOrder:    
        PRINTSTRING NEWLINE
        LEA DX, AddedSuccessfulMsg
        MOV AH, 09h
        INT 21h
    
        LEA DX, newline
        MOV AH, 09h
        INT 21h
    
        ; Now ask if they want to continue
        LEA DX, MsgContinueOrder ; Load continue order message
        MOV AH, 09h
        INT 21h                  ; Display the message  

        ; Get user input
        MOV AH, 01h   ; Get a single character input for retry
        INT 21h
    
        ; Check if the user wants to retry
        CMP AL, 'Y'   ; Check if user wants to continue
        JE JMP_GetFoodChoice ; Retry food choice   
    
        CMP AL, 'y'
        JE JMP_GetFoodChoice
    
        CMP AL, 'N'   ; Check if user wants to exit
        JE JMP_MainMenu   ; Go to main menu
        
        CMP AL, 'n'
        
        
        
        JE JMP_MainMenu
        
        ; If input is invalid, prompt again
        LEA DX, newline
        MOV AH, 09h
        INT 21h
    
        ; Display invalid choice message
        LEA DX, MsgInvalidChoice 
        MOV AH, 09h
        INT 21h                  
        JMP ContinueOrder   ; Re-ask for retry choice 
        
    ValidateRetryChoice:  
        
        LEA DX, newline
        MOV AH, 09h
        INT 21h    
    
        LEA DX,MsgOrder
        MOV AH,09H
        INT 21H 
    
        MOV AH, 01h   ; Get a single character input for retry
        INT 21h
        CMP AL, 'Y'   ; Check if the user wants to retry
        JE JMP_GetFoodChoice ; Retry food choice   

        CMP AL,'y'
        JE JMP_GetFoodChoice
        
        CMP AL, 'N'   ; Check if the user wants to continue
        JE JMP_MainMenu   ; Go to continue order       
        
        CMP AL,'n'
        JE JMP_MainMenu
        
        LEA DX, newline
        MOV AH, 09h
        INT 21h
    
        ; If neither, invalid input
        LEA DX, MsgInvalidChoice ; Load invalid choice message
        MOV AH, 09h
        INT 21h                  ; Display invalid choice message
        JMP ValidateRetryChoice   ; Re-ask for retry choice  
        
        LEA DX, newline
        MOV AH, 09h
        INT 21h
    
        JMP_MainMenu:
        jmp MainMenu

        JMP_GetFoodChoice:
        jmp GetFoodChoice
    OrderFood ENDP



    ;==========Delete Order==========
      
    DeleteFood PROC
        ; Get item to delete
        LEA DX, newline
        MOV AH, 09h
        INT 21h
        
        LEA DX, newline
        MOV AH, 09h
        INT 21h
        
        LEA DX, deletePrompt
        MOV AH, 09h
        INT 21h
    
        MOV AH, 01h
        INT 21h
        SUB AL, 30h     
        
        CMP AL, 1
        JB JMP_InvalidDeleteChoice 
        
        CMP AL, 3
        JA JMP_InvalidDeleteChoice
        MOV BL, AL
    
        ; Delete the selected item (set quantity to 0)
        DEC BL               
        MOV quantities[BX], 0 
    
    
        JMP MainMenu

        JMP_InvalidDeleteChoice:
        jmp InvalidDeleteChoice
    DeleteFood ENDP
                    
    JMP_EmptyOrderMessage:
    jmp EmptyOrderMessage

    JMP_InvalidModifyChoice:
    jmp InvalidModifyChoice
    ;==========Modify Order==========
                   
     ModifyFood PROC       
        
        LEA DX, newline
        MOV AH, 09h
        INT 21h
       
        
        MOV CX,3
        MOV SI,0
        
        CHECKORDER:
        
            CMP QUANTITIES[SI],1
            JLE  CONTMODIFY
              
            INC SI    
            
        LOOP CHECKORDER
        
        
        
        CMP totalprice, 0
        JE JMP_EmptyOrderMessage
        
        
        CONTMODIFY:       
                                      
        CALL ViewOrders
        
        
        ;-----START MODIFY-----
        Modify:
            LEA DX, NEWLINE 
            MOV AH, 09H
            INT 21H
            
            PRINTSTRING NEWLINE
            LEA DX, modifyItemPrompt
            MOV AH, 09h
            INT 21h
        
            MOV AH, 01h
            INT 21h
            SUB AL, 30h   
            
            CMP AL, 1
            JB JMP_InvalidModifyChoice          
            
            CMP AL, 3
            JA JMP_InvalidModifyChoice    
            

            MOV BL, AL
            push bx
            ;GET NEW ITEM AND QUANTITY
            getModify:
            LEA DX, newline
            MOV AH, 09h
            INT 21h
            
            
            LEA DX, modifyQtyPrompt
            MOV AH, 09h
            INT 21h
        
    ; Clear CX to use as a counter
    XOR CX, CX                  ; Counter for digits read
    XOR AX, AX                  ; Clear AX to hold the final quantity
    mov tempnum,0
GetModifyLoop:
    MOV AH, 01h                 ; Read character
    INT 21h                     ; Get character into AL
    xor ah,ah
    CMP AL, 13                  ; Check for Enter key (ASCII 13)
    JE EndGetModify           ; If Enter pressed, finish input

    SUB AL, 30h                 ; Convert ASCII to digit (0-9)
    CMP AL, 1                   ; Check if valid digit
    JB InvalidModifyChoice2     ; If below 1, jump to error
    CMP AL, 9                   ; Check if valid digit
    JA InvalidModifyChoice2     ; If above 9, jump to error
    CMP CX,1 
    jne skipMultiply2

    ; Multiply current quantity by 10
    xor ah,ah
    MOV BX, 10                  ; BX = 10
    MUL BX                      ; AX = AX * 10

    skipMultiply2:
    ; Move the valid digit into DL and add to AX
    add tempnum,ax

    INC CX                      ; Increment character count
    JMP GetModifyLoop         ; Loop for next character



EndGetModify:
    cmp cx,2 
    jne EndGetModify2
    xor dx,dx
    mov ax,tempnum
    mov bx,10
    div bx 
    mov tempnum,ax 
    mov ax,dx 
    mov bx,10 
    mul bx
    add tempnum,ax
    EndGetModify2:
        ; Update the quantity based on choice
        pop bx
        xor bh,bh
        DEC BL              
        mov ax,tempnum
        xor ah,ah 
        mov tempnum,0
        MOV [quantities + BX], AL 
        
        JMP MainMenu   
        
        
    EmptyOrderMessage:
        LEA DX, noOrderMsg    
        MOV AH, 09h
        INT 21h 
        
        JMP MainMenu          
        
    InvalidDeleteChoice:
        LEA DX, newline
        MOV AH, 09h
        INT 21h
        
        LEA DX, invalidMsg
        MOV AH, 09h
        INT 21h 
            
    InvalidModifyChoice:  
        LEA DX, newline
        MOV AH, 09h
        INT 21h
        
        LEA DX, invalidMsg
        MOV AH, 09h
        INT 21h 
        
        JMP MainMenu 
        
    InvalidModifyChoice2:  
        LEA DX, newline
        MOV AH, 09h
        INT 21h
        
        LEA DX, invalidMsg
        MOV AH, 09h
        INT 21h 
        jmp getModify

    ModifyFood ENDP 
    
    
     ;==========Search Food==========
    SearchFood PROC
        LEA DX, newline
        MOV AH, 09h
        INT 21h            
        
        LEA DX, promptSearch
        MOV AH, 09h
        INT 21h
    
        ; Get item number
        MOV AH, 01h
        INT 21h
        SUB AL, 30h
    
        ; Validate item number
        CMP AL, 1
        JB JMP_InvalidItemNumber     
        
        CMP AL, 3
        JA JMP_InvalidItemNumber
    
        ; Use if-else statements to display the corresponding item
        CMP AL, 1
        JE DisplayPizza 
        
        CMP AL, 2
        JE DisplayBurger 
        
        CMP AL, 3
        JE DisplaySalad
    
        ; Default message for invalid item
        LEA DX, newline
        MOV AH, 09h
        INT 21h          
        
        LEA DX, error1
        MOV AH, 09h
        INT 21h           
        
        JMP EndSearch
    JMP_InvalidItemNumber:
    jmp InvalidItemNumber
    DisplayPizza:
    
        PRINTSTRING NEWLINE
        PRINTSTRING LINE 
        LEA DX, pizzaMsg
        MOV AH, 09h
        INT 21h             
       PRINTSTRING LINE
        
        
        
        PRINTSTRING SEARCHQTY
        MOV AL, quantities[0]
        MOV AH, 0   
        CALL DisplayNumber
    
        LEA DX, newline
        MOV AH, 09h
        INT 21h 
        
        JMP MainMenu
    
    DisplayBurger:
    
        PRINTSTRING NEWLINE
        PRINTSTRING LINE    
        
        LEA DX, burgerMsg
        MOV AH, 09h
        INT 21h         
        
        PRINTSTRING LINE
        
        PRINTSTRING SEARCHQTY
        
        MOV AL, quantities[1]
        MOV AH, 0
        
        CALL DisplayNumber
    
        LEA DX, newline
        MOV AH, 09h
        INT 21h  
        
        JMP MainMenu
    
    DisplaySalad:
    
        PRINTSTRING NEWLINE
        PRINTSTRING LINE 
        LEA DX, saladMsg
        MOV AH, 09h
        INT 21h 
        
        PRINTSTRING LINE 
        
        PRINTSTRING SEARCHQTY 
        MOV AL, quantities[2]
        MOV AH, 0
                                          
        CALL DisplayNumber
    
        LEA DX, newline
        MOV AH, 09h
        INT 21h     
        
        JMP MainMenu
    
    InvalidItemNumber:
        LEA DX, newline
        MOV AH, 09h
        INT 21h      
        
        LEA DX, error1
        MOV AH, 09h
        INT 21h
    
    ItemNotFound:
        LEA DX, newline
        MOV AH, 09h
        INT 21h 
        
        LEA DX, error2
        MOV AH, 09h
        INT 21h 
        
    EndSearch:
        
        RET
    SearchFood ENDP
    
    ;==========View Order==============
    ViewOrders PROC 
        ; Existing code to display the order
        PRINTSTRING NEWLINE
        
        LEA DX, viewOrderMsg
        MOV AH, 09h
        INT 21h
         
        printstring line 
    
        XOR AX, AX
        MOV [totalPrice], AX
        MOV totalfloat, 0
    
        ; Initialize counters
        MOV CX, 3  ; Total number of items (Pizza, Burger, Salad)
        MOV SI, 0  ; Start from the first item
    
   PrintOrdersLoop:
    xor ah,ah
    MOV AL,quantities[SI]   ; Load the multi-digit quantity into AX
    CMP AX, 0                   ; Check if quantity is 0
    JE SkipItem                 ; Skip if no item was ordered

    ; Continue with the rest of the code to display the item name and quantity...
    ; Display item name based on index (Pizza, Burger, Salad)
    CMP SI, 0
    JE DisplayQtyPizza
    CMP SI, 1
    JE DisplayQtyBurger
    CMP SI, 2
    JE DisplayQtySalad

    ; Display the quantity
    MOV AL, [quantities + SI]   ; Load quantity from array
    CALL DisplayNumber          ; Display the multi-digit quantity
    
    DisplayQtyPizza:
        LEA DX, pizzaMsg
        MOV AH, 09h
        INT 21h
        JMP PrintQuantity
    
    DisplayQtyBurger:
        LEA DX, burgerMsg
        MOV AH, 09h
        INT 21h
        JMP PrintQuantity
    
    DisplayQtySalad:
        LEA DX, saladMsg
        MOV AH, 09h
        INT 21h
        JMP PrintQuantity
    
    PrintQuantity:
        LEA DX, QuantityMsg          ; Display ' x '
        MOV AH, 09h
        INT 21h
        
        MOV AL, quantities[SI] 
        MOV AH, 0
        CALL DisplayNumber       ; Display quantity
    
        LEA DX, newline
        MOV AH, 09h
        INT 21h
    
        ; Add to total price
        MOV AL, quantities[SI]   ; Quantity
        MOV BL, prices[SI]       ; Price per unit
        MUL BL                   ; Multiply quantity by price
        ADD totalprice, AX       ; Add to total price
    
        ; Calculate total float
        MOV AL, quantities[SI]
        MOV BL, pricesfloat[SI]
        MUL BL
        ADD totalfloat, AX   
        
        PRINTSTRING LINE
    SkipItem:
        INC SI                    ; Move to the next item
        LOOP PrintOrdersLoop      ; Repeat for all items
    
        ; If no orders were made, check total price
        CMP totalprice, 0
        JNE AskOrderConfirmation
        LEA DX, noOrderMsg
        MOV AH, 09h
        INT 21h
        JMP EndViewOrders
    
    AskOrderConfirmation:
        ; Ask the customer to confirm the order
        LEA DX, newline              ; Load address of newline
        MOV AH, 09h
        INT 21h
                       
        LEA DX, confirmMsg      ; "             Do you confirm the order? (Y/N)"
        MOV AH, 09h
        INT 21h
    
        ; Get user input
        MOV AH, 01h                  ; Get a single character input
        INT 21h
    
        ; Check if the customer confirms
        CMP AL, 'Y'                  ; If 'Y' or 'y'
        JE JMP_Modify
    
        CMP AL, 'y'
        JE JMP_Modify
    
        CMP AL, 'N'                  ; If 'N' or 'n', return to main menu
        JE CallPaymentMethod
    
        CMP AL, 'n'
        JE CallPaymentMethod
    
        ; If input is invalid, ask again
        LEA DX, MsgContinueOrder
        MOV AH, 09h
        INT 21h
        JMP AskOrderConfirmation  ; Repeat confirmation
    JMP_Modify:
    jmp modify
    CallPaymentMethod:
        CALL DisplayTotalPrice          ; Call the payment procedure
    
    EndViewOrders:
        JMP MainMenu
    
    ViewOrders ENDP
 

    
    ;==========Display total price==========
    DisplayTotalPrice:  
            
        LEA DX,newline
        MOV AH,09H
        INT 21H      
     
        
        LEA DX, totalPriceMsg
        MOV AH, 09h
        INT 21h
        
        MOV AX, CX              ; Move total price into AX    
              
        ;carryFloatToPrice
    
        mov ax,totalfloat
        mov bl,100 
        div bl
        mov ah,0
            
    
        add totalprice,ax

       
        PRINT4DIGIT  totalprice
        
        PRINTFLOAT
        
        mov ax,totalfloat
        mov bl,100
        div bl 
        
        mov al,0
        mov al,ah
        mov ah,0
   
        mov totalfloat,ax
        
        PRINT2DIGIT totalfloat
        
        

        PRINTSTRING NEWLINE
        PRINTSTRING NEWLINE
        
        
        MOV AH,09H
        LEA DX,taxMsg
        INT 21H

        
        call servicetax
        
        PRINT2DIGIT tax
        PRINTFLOAT
        PRINT2DIGIT taxfloat
        print2digit taxfloat2 
        
        
        MOV bx,totalprice
        mov totalamount, bx
        mov bx,tax
        add totalamount,bx
        
        mov bx,totalfloat
        mov totalamountfloat,bx
        mov bx,taxfloat
        add totalamountfloat,bx
        
        mov ax,totalamountfloat
        mov bl,100 
        div bl
        mov ah,0
        
        add totalamount,ax 
        
        mov ax,totalamountfloat
        mov bl,100
        div bl  
        
        mov al,0
        mov al,ah
        mov ah,0 
        
        mov totalamountfloat,ax
            
   
        printstring newline
        printstring newline
        
        printstring msgtotal
        print4digit totalamount
        printfloat
        print2digit totalamountfloat 
        

;======Chhose Payemnt Method======
    PaymentMethod PROC
       
        PaymentMenu: 
    
            LEA DX,newline
            MOV AH,09H
            INT 21H
            
            LEA DX,line
            MOV AH,09H
            INT 21H
            
            LEA DX,PaymentMenu1
            MOV AH,09H
            INT 21H
            
            LEA DX,newline
            MOV AH,09H
            INT 21H
        
            LEA DX,PaymentMenu2
            MOV Ah,09H
            INT 21H
                   
            LEA DX,newline
            MOV AH,09H
            INT 21H
             
            LEA DX,PaymentMenu3
            MOV AH,09H
            INT 21H 
            
            LEA DX,line
            MOV AH,09H
            INT 21H
        
                
            LEA DX,newline
            MOV AH,09H
            INT 21H
        
            LEA DX,PaymentorderPrompt 
            MOV AH,09H
            INT 21H  
                   
            ; Get user choice
            MOV AH, 01h    ; Get user input
            INT 21h
            SUB AL, 30h    ; Convert from ASCII to integer  
        
            CMP AL, 1
            JB InvalidPaymentChoice
            
            CMP AL, 3
            JA InvalidPaymentChoice 
            
            MOV paymentMethodSelected, AL   ; Store the selected payment method
            
            CMP AL,1
            JE paymentTng
            
            CMP AL,2
            JE paymentBank
            
            CMP AL,3
            JE paymentCash           
                      
        paymentTng: 
            
            LEA DX,newline
            MOV AH,09H
            INT 21H
            
            mov ah, 09h
            lea dx, methodTng
            int 21h
            jmp DisplaySuccessfull
        
        paymentBank:
            
            LEA DX,newline
            MOV AH,09H
            INT 21H
            
            mov ah, 09h
            lea dx, methodBank
            int 21h
            jmp DisplaySuccessfull
        
        paymentCash:
                
            LEA DX,newline
            MOV AH,09H
            INT 21H
            
            mov ah, 09h
            lea dx, methodCash
            int 21h
            jmp DisplaySuccessfull
        
        invalidpaymentChoice:
            mov ah, 09h
            lea dx, invalidMsg
            int 21h 
        
 
    PaymentMethod ENDP 
            
    
    ;==========Payment Successfull==========    
    DisplaySuccessfull:
    
        LEA DX,newline
        MOV AH,09H
        INT 21H
        
        LEA DX,Successfull
        MOV AH,09H
        INT 21H
                  
        LEA DX,newline
        MOV AH,09H
        INT 21H
       
                  
        MOV CX, 3        ; We have 3 items: Pizza, Burger, Salad
        MOV SI, 0        ; Start from the first item
                    
        CopyToReceipt:
        MOV AL, quantities[SI]      ; Load quantity from quantities array
        MOV receiptorder[SI], AL    ; Copy to receipt array
        INC SI                      ; Move to the next item
        LOOP CopyToReceipt       
    
        ; Clear the quantities array after copying to the receipt
        MOV CX, 3        ; Reset counter for clearing
        MOV SI, 0        ; Start from the first item
    
    ClearQuantities:
        MOV [quantities + SI], 0  ; Clear quantities
        MOV [receiptorder + SI], 0  ; Clear receiptorder
        INC SI                 ; Move to the next item
        LOOP ClearQuantities
    

    DisplayDigit PROC
        ADD BL, 30h     ; Convert number to ASCII
        MOV DL, BL
        MOV AH, 02h
        INT 21h
        RET
    DisplayDigit ENDP
    
    
    DisplayNumber PROC
               PUSH AX                 ; Save AX
        PUSH BX                 ; Save BX
        PUSH CX                 ; Save CX
        PUSH DX                 ; Save DX
    
        ; Check if AX is 0, print '0' and return
        CMP AX, 0
        JNE NotZero
        MOV DL, '0'
        MOV AH, 02h
        INT 21h
        JMP DisplayNumberEnd
    
    NotZero:
        MOV CX, 0               ; Initialize digit count
        MOV BX, 10              ; Divisor for base 10
    
        ; Extract digits and push onto stack
    ExtractDigits:
        XOR DX, DX              ; Clear DX before division
        DIV BX                  ; AX = AX / 10, remainder in DX
        PUSH DX                 ; Push remainder (digit) onto stack
        INC CX                  ; Increment digit count
        CMP AX, 0
        JNE ExtractDigits
    
        ; Pop digits and display
    DisplayDigits:
        POP DX                  ; Get next digit from stack
        ADD DL, '0'             ; Convert to ASCII
        MOV AH, 02h             ; Prepare for DOS interrupt to print character
        INT 21h                 ; Print character in DL
        LOOP DisplayDigits       ; Decrement CX and loop if CX != 0
    
    DisplayNumberEnd:
        POP DX                  ; Restore DX
        POP CX                  ; Restore CX
        POP BX                  ; Restore BX
        POP AX                  ; Restore AX
        RET
    DisplayNumber ENDP

        
    
    ;==========Exit==========
    Exit:
        PRINTSTRING GOODBYEMESSAGES
        PRESS
              
        MOV AX, 4CH
        INT 21H
    
    END MAIN