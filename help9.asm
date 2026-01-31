.MODEL SMALL
.STACK 100H
.DATA
    ; Menu structure stored as strings
    TENDW           DW 10

    Menu   	  DB '      *', 13, 10
			  DB '      *                                               *', 13, 10
			  DB '      *         WELCOME TO MCC RESTAURANT             *', 13, 10
			  DB '      *     ~ Today: Monday, Food Delivery System     *', 13, 10 
			  DB '      *    1. SUMMARY                                 *', 13, 10
			  DB '      *    2. Food Order                              *', 13, 10
			  DB '      *    3. Payment                                 *', 13, 10
			  DB '      *    4. Delivery                                *', 13, 10
			  DB '      *    0. Exit                                    *', 13, 10
			  DB '      *', 13, 10, '$'
			  
	USERINPUT DB ?

    ; Header DATA segment 
    HEADER  DB 10, 13, "	     |----------------------------| " 
			DB 10, 13, "	     |       MCC Restaurant       | " 
			DB 10, 13, "	     |                            | "
			DB 10, 13, "	     | Operational Hours: 6AM-6PM | "
			DB 10, 13, "	     |----------------------------| $"

    ; Login module DATA segment 
    USER_ID DB 10, 13, "Please enter password: $"
    INVALID DB 10, 13, "Invalid password !!! $"
    VALID DB 10, 13, "Login Successful ! $"
    IN_USERID DB 5 DUP(?)

    ; Continue prompt
	MMENUCHTXT	    DB "                ENTER YOUR CHOICE (0-4) : ",'$'

    ; Food menu options
    FoodMenu DB 13, 10, "     * FOOD MENU **", 13, 10
			 DB 13, 10, "     1. Burger                  5.00", 13, 10 
			 DB 13, 10, "     2. Pizza                   8.00", 13, 10
			 DB 13, 10, "     3. Pasta                   7.00", 13, 10
			 DB 13, 10, "     4. Salad                   4.00", 13, 10
			 DB 13, 10, "     5. Soft Drink              2.00", 13, 10
			 DB 13, 10, "     *", 13, 10, '$'

    ; Customize menu DATA segment
	ERRORM        DB "                  INVALID! PLEASE ENTER AGAIN! $"
    NAME_PROMPT DB 10, 13, "Enter your name: $"
    PHONE_PROMPT DB 10, 13, "Enter your phone number: $"
    ORDER_PROMPT DB 10, 13, "Enter the number of the food you want to order: $"
    QUANTITY_PROMPT DB 10, 13, "Enter the quantity: $"
    ADD_MORE_PROMPT DB 10, 13, "Do you want to add more items to your order? (Y/N): $"
    NAME_BUFFER DB 30 DUP('$')
    PHONE_BUFFER DB 20 DUP('$')
    ORDER_BUFFER DB 2 DUP(?)
    QUANTITY_BUFFER DB 0
    ORDER_LIST DB 10 DUP(?)
    QUANTITY_LIST DB 10 DUP(?)
    ORDER_COUNT DB 0
    TOTAL_PRICE db 0
    nameData db 10,13,"Your name: $"
    phoneData db 10,13,'Your phone: $'
    ; Price list
    PRICE_LIST DB 5, 8, 7, 4, 2
    ; Receipt module DATA segment
    RECEIPT_HEADER DB 10, 13, "	     |----------------------------| $" 
    RECEIPT_LINE1 DB 10, 13, "	     |       MCC Restaurant       | $" 
    RECEIPT_LINE2 DB 10, 13, "	     |                            | $"
    RECEIPT_LINE3 DB 10, 13, "	     | Operational Hours: 6AM-6PM | $"
    RECEIPT_LINE4 DB 10, 13, "	     |----------------------------| $"
    RECEIPT_LINE5 DB 10, 13, "	     | Date: Monday               | $"
    RECEIPT_LINE6 DB 10, 13, "	     |----------------------------| $"
    RECEIPT_LINE7 DB 10, 13, "	     | Item       | Qty | Price   | $"
    RECEIPT_LINE8 DB 10, 13, "	     |----------------------------| $"
	RECEIPT_LINE9 DB 10, 13, "	     |----------------------------| $"

    ; Payment options
    PAYMENT_PROMPT  DB 10, 13, "Choose your payment method:", 13, 10
					DB 10, 13, "1. Cash", 13, 10
					DB 10, 13, "2. Credit Card", 13, 10
					DB 10, 13, "3. Online Transfer", 13, 10, '$'
    PAYMENT_CHOICE DB 2 DUP(?)

    payment_question db 10,13,"Enter your payment method: $"
    paymentmethod1 db 10,13,'You have selected to pay using cash!$'
    paymentmethod2 db 10,13,'You have selected to pay using credit card!$'
    paymentmethod3 db 10,13,'You have selected to pay using online transfer!$'

    ; Payment confirmation
    PAYMENT_CONFIRM DB 10, 13, "Payment successful! Thank you for your order.", 13, 10, '$'
	
	invalidselection db 10,13,'Invalid selection!$'
    invalidinput db 10,13,'You must enter a value!$'

		; DISPWORD
	leadZeroFlag DB ?

	; SUMMARY
	SUMTITLE			DB "                           _                 _                               ",13,10
                        DB "                          (_ |  ||\/||\/| /\ |_)\/                           ",13, 10
                        DB "                          )|||  ||  |/--\| \  |                            $"
	TATXT			    DB "                           TRANSACTIONS: $"    ; UPDATE HERE AFTER EACH TRANSACTIONS
	TATXTLEN			DW 41
	TATXTCLR			DB 0AH
	TRANSACTS        	DW 0
	OPERAND             DW ?
	OPERATOR            DW ?
	THANKYOU            DB "                                  Thank you!                                   $"
	PRESSKEYCONT        DB "                         <<Press any key to continue>>                         $"   
    STRVERTBAR          DB "                    +--------------------------------------+                   $"
	QUANT DW ?


    newline db 10,13,'$'
    space db 10,13,'	     $'
    food1 db 'Burger         $'
    food2 db 'Pizza          $'
    food3 db 'Pasta          $'
    food4 db 'Salad          $'
    food5 db 'Soft Drink     $'
    foodselected db ?
	
	BYEMSG DB 10, 13,"Thank for visit our page.Bye!",13,10, '$'

    ; Delivery module DATA segment
    DELIVERY_PROMPT DB 10, 13, "Enter delivery address: $"
    DELIVERY_ADDRESS DB 50 DUP(?)
    DELIVERY_CONFIRM DB 10, 13, "Delivery details:", 13, 10, '$'
    DELIVERY_SUCCESS DB 10, 13, "Delivery successful! Thank you for choosing MCC Restaurant.", 13, 10, '$'
    delivery_no db 10,13,"No order found!$"
    delivery_print db 10,13,'Delivery Address: $'

.CODE
MAIN PROC FAR
    MOV AX, @DATA
    MOV DS, AX

    ; Login module 
    CALL LOGIN

;-----------------------------------------DISPLAY HEADER----------------------------------------------	

    CALL CLEAR_SCREEN
    MOV AH, 09H            ; DISPLAY VALID MSG
    LEA DX, VALID
    INT 21H
HOME:	
    MOV AH, 09H
    LEA DX, HEADER      ; display HEADER1
    INT 21H
	
    ; Extra CR LF characters
    CALL NEXT_LINE
    CALL DISPLAY_MENU

    ; Check user input and jump to corresponding section
    CMP USERINPUT, '1'
    JE SUM
    CMP USERINPUT, '2'
    JE Food_Menu
    CMP USERINPUT, '3'
    JE Pay
    CMP USERINPUT, '4'
    JE CheckDelivery
    CMP USERINPUT, '0'
    JE Exit
    JMP CONTINUE   ; If input is invalid, continue the loop

SUM:
    CALL CLEAR_SCREEN
    CALL SUMMARY
    CALL NEXT_LINE
    JMP HOME  ; Return to the main menu after displaying the summary

Food_Menu:
    CALL CLEAR_SCREEN
    CALL Food_ORDER
    JMP HOME  ; Return to the main menu after ordering food

Pay:
    CALL PAYMENT
    JMP HOME  ; Return to the main menu after payment

CheckDelivery:
    CALL DELIVERY
    JMP HOME  ; Return to the main menu after delivery

Exit:
    CALL CLEAR_SCREEN
    CALL SUMMARY         ; Show the summary before exiting
    JMP ENDPROG          ; Terminate the program after showing the summary

CONTINUE:
    LOOP HOME
	
    ; Exit program
    ENDPROG:
    MOV AX, 4C00H
    INT 21H

MAIN ENDP

LOGIN PROC
ASKID:	
    MOV AH, 09H            ; ASK USER ENTER USERID
    LEA DX, USER_ID
    INT 21H

    MOV CX, 3              ; ACCEPT 3 characters for USER ID
    MOV BX, 0              ; Reset BX for indexing

ACCEPT_ID:	
    MOV AH, 07H            ; ACCEPT USER_ID W/echo
    INT 21H
    MOV IN_USERID[BX], AL

    MOV AH, 02H            ; DISPLAY '*' AFTER ENTERING A CHARACTER
    MOV DL, '*'
    INT 21H

    INC BX                 ; INCREMENT BX FOR NEXT CHARACTER
    LOOP ACCEPT_ID         ; LOOP UNTIL 3 CHARACTERS ARE ENTERED

    MOV BX, 0		

; ------------------------------------CHECK USERID 'mcd'------------------------------------------------

    CMP IN_USERID[BX], 'm'				
    JNE INMSG              ; IF WRONG, JMP TO INMSG (display invalid msg)
    INC BX

    CMP IN_USERID[BX], 'c'				
    JNE INMSG	
    INC BX

    CMP IN_USERID[BX], 'd'				
    JNE INMSG		
    INC BX
    JMP CORRECT_MSG        ; IF CORRECT, JMP TO CORRECT_MSG (display valid msg)

; ----------------------------------------IF WRONG USERID------------------------------------------

INMSG:	
    MOV AH, 09H            ; DISPLAY INVALID MSG
    LEA DX, INVALID
    INT 21H
    JMP ASKID              ; JMP TO ASKID: ASK USER ENTER ID	


; ----------------------------------------IF CORRECT USERID-----------------------------------------------
CORRECT_MSG:	
    MOV AH, 09H            ; DISPLAY VALID MSG
    LEA DX, VALID
    INT 21H
    JMP HOME
	

LOGIN ENDP

DISPLAY_MENU PROC

    MOV AH, 09H
    LEA DX, HEADER      ; display HEADER1
    INT 21H
	
    CALL NEXT_LINE
	
    ; Display the menu
    LEA DX, Menu
    MOV AH, 09H
    INT 21H

    ; Prompt to press any key to continue
    LEA DX, MMENUCHTXT
    MOV AH, 09H
    INT 21H

    ; Wait for a key press
    MOV AH, 01H
    INT 21H
    MOV USERINPUT, AL
    RET

DISPLAY_MENU ENDP

SUMMARY PROC
    ; Print title
    CALL next_line	
    MOV	AH, 09H
    LEA DX, sumTitle
    INT 21H
    
    CALL next_line
    
    ; Print bar (decoration)
    MOV AH, 09H
    LEA DX, STRVERTBAR
    INT 21H

    ; Change color
    MOV AH, 09H
    MOV BH, 0
    MOV BL, TATXTCLR
    MOV CX, TATXTLEN
    INT 10H

    ; Print total actions
    MOV	AH, 09H
    LEA DX, taTxt
    INT 21H

    ; display al (quotient)
    MOV BX, TRANSACTS
    CALL DISPWORD
    
    CALL next_line
    CALL next_line

    ; Print bar (decoration)
    MOV AH, 09H
    LEA DX, STRVERTBAR
    INT 21H
    
    CALL next_line
    
    ; display thank you note
    MOV AH, 09H
    LEA DX, THANKYOU
    INT 21H
    
    ; Press any key to continue
    CALL PRESS_KEY_CON
    
    RET
SUMMARY ENDP 
	

Food_ORDER PROC
    ; Display the food menu after key press
    LEA DX, FoodMenu
    MOV AH, 09H
    INT 21H

    ; Customize menu
CUSTOMIZE_MENU:
    ; Prompt for name
    MOV AH, 09H
    LEA DX, NAME_PROMPT
    INT 21H

ACCEPT_NAME:
    lea dx,NAME_BUFFER
    mov ah,0ah 
    int 21h
    
    cmp name_buffer+1,0
    jne NAME_DONE
    lea dx,invalidinput 
    mov ah,09H
    int 21h
    jmp CUSTOMIZE_MENU
    
NAME_DONE:
    ; Prompt for phone number
    MOV AH, 09H
    LEA DX, PHONE_PROMPT
    INT 21H

    lea dx,PHONE_BUFFER
    mov ah,0ah
    int 21h

    cmp PHONE_BUFFER+1,0
    jne PHONE_DONE
    lea dx,invalidinput 
    mov ah,09H
    int 21h
    jmp NAME_DONE

PHONE_DONE:

    ; Prompt for food order
ORDER_LOOP:
    MOV AH, 09H
    LEA DX, ORDER_PROMPT
    INT 21H

    MOV AH, 01H            ; Accept character with echo
    INT 21H
    
    cmp al,'0'
    jbe errororder2
    cmp al,'5'
    ja errorOrder2
    jmp enterQty
    errororder2:
    lea dx,invalidselection
    mov ah,09H
    int 21h
    jmp ORDER_LOOP

    enterQty:
    MOV foodselected, AL
    ; Prompt for quantity
    MOV AH, 09H
    LEA DX, QUANTITY_PROMPT
    INT 21H

    MOV AH, 01H            ; Accept character with echo
    INT 21H
    cmp al,'0'
    jbe errororder
    cmp al,'9'
    ja errorOrder
    jmp doneOrder
    errororder:
    lea dx,invalidselection
    mov ah,09H
    int 21h
    jmp enterQty
    doneOrder:
    MOV QUANTITY_BUFFER, AL
    
    ; Calculate total price
    XOR BX, BX
    MOV BL, foodselected
    SUB BL, '1'
    SUB AL, '0'
    ADD [quantity_list + BX], AL
    MOV CL, [price_list + BX]
    MUL CL
    ADD TOTAL_PRICE, AL

    ; Prompt to add more items
    MOV AH, 09H
    LEA DX, ADD_MORE_PROMPT
    INT 21H

    MOV AH, 01H            ; Accept character with echo
    INT 21H

    CMP AL, 'Y'            ; Check if user wants to add more items
    JE ADD_MORE_ITEMS
    CMP AL, 'y'
    JE ADD_MORE_ITEMS
    JMP EXIT_ORDER_LOOP    ; Use a near jump to exit the loop

ADD_MORE_ITEMS:
    INC BX
    JMP ORDER_LOOP         ; Use a near jump to go back to the order loop

EXIT_ORDER_LOOP:
    ; Display receipt
    CALL DISPLAY_RECEIPT
    CALL PRESS_KEY_CON
	inc order_count
    RET
Food_ORDER ENDP

; Receipt module CODE segment
DISPLAY_RECEIPT PROC
    ; Display receipt header
    MOV AH, 09H
    LEA DX, RECEIPT_HEADER
    INT 21H

    LEA DX, RECEIPT_LINE1
    INT 21H

    LEA DX, RECEIPT_LINE2
    INT 21H

    LEA DX, RECEIPT_LINE3
    INT 21H

    LEA DX, RECEIPT_LINE4
    INT 21H

    LEA DX, RECEIPT_LINE5
    INT 21H

    LEA DX, RECEIPT_LINE6
    INT 21H

    LEA DX, RECEIPT_LINE7
    INT 21H

    LEA DX, RECEIPT_LINE8
    INT 21H
    
    LEA DX, newline 
    INT 21H 
    ; Display ordered items
    MOV CX, 0
    MOV CL, 5
    MOV BX, 0

DISPLAY_ORDER_LOOP:
    CMP CX, 0
    JE DISPLAY_TOTAL_PRICE
    MOV DL, quantity_list[BX]
    CMP DL, 0  
    JE CONTINUE_DISPLAY_ORDER

    LEA DX, space
    MOV AH, 09H 
    INT 21H
    ; Display item name
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    CALL PRINT_FOOD

    ; Display quantity
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    MOV DL, quantity_list[BX]
    ADD DL, '0'
    INT 21H

    ; Pad quantity to 3 characters
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    MOV DL, ' '
    INT 21H

    ; Display price
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    MOV AL, price_list[BX] 
    MUL quantity_list[BX]
    CALL DISPLAY_PRICE

    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
CONTINUE_DISPLAY_ORDER:
    ; Move to the next line

    INC BX
    LOOP DISPLAY_ORDER_LOOP

DISPLAY_TOTAL_PRICE:
    ; Display total price
    MOV AH, 09H
    LEA DX, RECEIPT_LINE9
    INT 21H
 
    LEA DX, newline 
    MOV AH, 09H 
    INT 21H 
    LEA DX, space  
    INT 21H
    MOV DL, 'T'
    MOV AH, 02H
    INT 21H
    MOV DL, 'o'
    INT 21H
    MOV DL, 't'
    INT 21H
    MOV DL, 'a'
    INT 21H
    MOV DL, 'l'
    INT 21H
    MOV DL, ':'
    INT 21H
    MOV DL, ' '
    INT 21H
    XOR AH, AH
    MOV AL, TOTAL_PRICE
    CALL DISPLAY_PRICE

    RET
DISPLAY_RECEIPT ENDP

; Subroutine to display price
DISPLAY_PRICE PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    CMP AL, 9
    JA TWO_DIGITS
    MOV DL, AL
    ADD DL, '0'
    MOV AH, 02H 
    INT 21H 
    JMP END_DISPLAY_PRICE
    TWO_DIGITS:
    MOV BL, 10 
    DIV BL  
    MOV CL, AH   
    MOV DL, AL   
    ADD DL, '0'
    MOV AH, 02H 
    INT 21H 
    MOV DL, CL   
    ADD DL, '0' 
    MOV AH, 02H  
    INT 21H

    END_DISPLAY_PRICE:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DISPLAY_PRICE ENDP

; Payment function
PAYMENT PROC
    cmp order_count,0 
    jne canPrint2
    lea dx,delivery_no 
    mov ah,09H
    int 21h 
    mov ah,01H
    int 21h
    call home
    canPrint2:
    ; Display payment options
    MOV AH, 09H
    LEA DX, PAYMENT_PROMPT
    INT 21H

    lea dx,payment_question
    mov ah,09H
    int 21h 

    ; Accept payment choice
    MOV AH, 01H
    INT 21H

    cmp al,'1'
    je printCash 
    cmp al,'2'
    je printCard
    cmp al,'3'
    je printOnline
    lea dx,invalidselection
    mov ah,09H
    int 21h
    call payment
    printCash:
    lea dx,paymentmethod1 
    mov ah,09h
    int 21h
    jmp donePrintEnd
    printCard:
    lea dx,paymentmethod2 
    mov ah,09h
    int 21h
    jmp donePrintEnd
    printOnline:
    lea dx,paymentmethod3
    mov ah,09h
    int 21h
    donePrintEnd:
    ; Display user details and ordered items
    CALL DISPLAY_USER_DETAILS
    CALL DISPLAY_ORDERED_ITEMS

    ; Display payment confirmation
    MOV AH, 09H
    LEA DX, PAYMENT_CONFIRM
    INT 21H

    mov ah,01H
    int 21h
    ; Increment the transaction count
    INC TRANSACTS

    RET
PAYMENT ENDP

; Subroutine to display user details
DISPLAY_USER_DETAILS PROC
    ; Display name
    MOV AH, 09H
    LEA DX, nameData
    INT 21H

    LEA DX, NAME_BUFFER
    INT 21H

    ; Display phone number
    MOV AH, 09H
    LEA DX, phoneData
    INT 21H

    LEA DX, PHONE_BUFFER
    INT 21H

    RET
DISPLAY_USER_DETAILS ENDP

; Subroutine to display ordered items
DISPLAY_ORDERED_ITEMS PROC
    ; Display ordered items
    MOV AH, 09H
    LEA DX, RECEIPT_LINE7
    INT 21H

    LEA DX, RECEIPT_LINE8
    INT 21H
    
    LEA DX, newline 
    INT 21H 
    ; Display ordered items
    MOV CX, 0
    MOV CL, 5
    MOV BX, 0

DISPLAY_ORDERED_ITEM:
    CMP CX, 0
    JE DISPLAY_TOTAL_PRICE2
    MOV DL, quantity_list[BX]
    CMP DL, 0  
    JE CONTINUE_DISPLAY_ORDER2

    LEA DX, space
    MOV AH, 09H 
    INT 21H
    ; Display item name
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    CALL PRINT_FOOD

    ; Display quantity
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    MOV DL, quantity_list[BX]
    ADD DL, '0'
    INT 21H

    ; Pad quantity to 3 characters
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    MOV DL, ' '
    INT 21H

    ; Display price
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    MOV AL, price_list[BX] 
    MUL quantity_list[BX]
    CALL DISPLAY_PRICE 
    
    CONTINUE_DISPLAY_ORDER2:
    INC BX 
    LOOP DISPLAY_ORDERED_ITEM

DISPLAY_TOTAL_PRICE2:
    ; Display total price
    MOV AH, 09H
    LEA DX, RECEIPT_LINE9
    INT 21H
 
    LEA DX, newline 
    MOV AH, 09H 
    INT 21H 
    LEA DX, space  
    INT 21H
    MOV DL, 'T'
    MOV AH, 02H
    INT 21H
    MOV DL, 'o'
    INT 21H
    MOV DL, 't'
    INT 21H
    MOV DL, 'a'
    INT 21H
    MOV DL, 'l'
    INT 21H
    MOV DL, ':'
    INT 21H
    MOV DL, ' '
    INT 21H
    XOR AH, AH
    MOV AL, TOTAL_PRICE
    CALL DISPLAY_PRICE

    RET
DISPLAY_ORDERED_ITEMS ENDP

PRINT_FOOD PROC   
    CMP BX, 0 
    JE PRINT_BURGER 
    CMP BX, 1 
    JE PRINT_PIZZA
    CMP BX, 2
    JE PRINT_PASTA
    CMP BX, 3
    JE PRINT_SALAD
    CMP BX, 4
    JE PRINT_SOFT_DRINK

    PRINT_BURGER:
    LEA DX, food1  
    MOV AH, 09H 
    INT 21H 
    JMP PRINT_FOOD_END 
    PRINT_PIZZA:
    LEA DX, food2 
    MOV AH, 09H 
    INT 21H 
    JMP PRINT_FOOD_END 
    PRINT_PASTA:
    LEA DX, food3
    MOV AH, 09H 
    INT 21H 
    JMP PRINT_FOOD_END 
    PRINT_SALAD:
    LEA DX, food4  
    MOV AH, 09H 
    INT 21H 
    JMP PRINT_FOOD_END 
    PRINT_SOFT_DRINK:
    LEA DX, food5 
    MOV AH, 09H 
    INT 21H  
    PRINT_FOOD_END:
    RET
PRINT_FOOD ENDP 

PRESS_KEY_CON PROC
    CALL NEXT_LINE
	
    MOV AH, 09H
    LEA DX, PRESSKEYCONT
    INT 21H

    MOV AH, 01H
    INT 21H
	
    CALL CLEAR_SCREEN
	
    RET

PRESS_KEY_CON ENDP

BYE PROC
    MOV AH, 09H
    LEA DX, BYEMSG
    INT 21H
    CALL PRESS_KEY_CON
    JMP ENDPROG
	
    RET
BYE ENDP

NEXT_LINE PROC
    MOV AH, 02H
    MOV DL, 0DH		; CR
    INT 21H
    MOV DL, 0AH		; LF
    INT 21H
    RET
NEXT_LINE ENDP

DISP_ERROR PROC
    MOV AH, 09H
    LEA DX, ERRORM
    INT 21H
	
    CALL NEXT_LINE 
	
    RET
    
DISP_ERROR ENDP

; Usage: General purpose
; Purpose: Display 5 digit integers (up to 65,535)
; WARNING: Save all contents of registers to proper variables before calling function
DISPWORD PROC
    ; Main process
    MOV DX, 0
    MOV CX, 5 ; 5 digits, change along with operand
    MOV operand, 10000
	
    ; Setup
    MOV AL, 1
    MOV leadZeroFlag, AL
	
    ; Check if AX is 0 to begin with
    CMP BX, 0
    JNZ DWDIVDISP
    
    ; If so, print 0
    MOV AH, 02H
    MOV DL, "0"
    INT 21H
    JMP ENDDISPWORD
	
    DWDIVDISP:
        ; divide
        MOV AX, BX
        DIV operand
        MOV operator, DX
		
        ; Check if leading zero
        CMP leadZeroFlag, 0
        JE DWPRINTNUM
	    
        ; Check if zero
        CMP AX, 0
        JZ DWCONTDISPWORD
		
        ; set no longer leading zero
        MOV BL, 0
        MOV leadZeroFlag, BL
		
        ; print number
        DWPRINTNUM:
            MOV DX, AX
            MOV AH, 02H
            ADD DL, "0"
            INT 21H
		
        ; ready for next print
        DWCONTDISPWORD:
            MOV AX, operand
            MOV DX, 0
            DIV TENDW
            MOV OPERAND, AX
            MOV AX, OPERATOR
            MOV BX, AX  

        LOOP DWDIVDISP
    
    ; Cleanup
    ENDDISPWORD:
        RET
DISPWORD ENDP

CLEAR_SCREEN PROC
    MOV AH, 00H    ; 06 TO SCROLL & 00 FOR FULL SCREEN
    MOV AL, 03H
    MOV BH, 07    ; ATTRIBUTE 7 FOR BACKGROUND AND 1 FOR FOREGROUND
    MOV CX, 0000H    ; STARTING COORDINATES
    MOV DX, 184FH    ; ENDING COORDINATES
    INT 10H        ; FOR VIDEO DISPLAY
  
    RET  
    
CLEAR_SCREEN ENDP 

DELIVERY PROC
    cmp order_count,0 
    jne canPrint
    lea dx,delivery_no 
    mov ah,09H
    int 21h 
    mov ah,01H
    int 21h
    call home
    canPrint:
    ; Display delivery prompt
    MOV AH, 09H
    LEA DX, DELIVERY_PROMPT
    INT 21H

    ; Accept delivery address
    MOV CX, 50             ; Maximum 50 characters for delivery address
    MOV BX, 0              ; Reset BX for indexing

ACCEPT_DELIVERY_ADDRESS:
    MOV AH, 01H            ; Accept character with echo
    INT 21H
    CMP AL, 0DH            ; Check for Enter key
    JE DELIVERY_ADDRESS_DONE
    MOV DELIVERY_ADDRESS[BX], AL
    INC BX
    LOOP ACCEPT_DELIVERY_ADDRESS

DELIVERY_ADDRESS_DONE:
    MOV DELIVERY_ADDRESS[BX], '$' ; Null-terminate the string

    ; Display delivery confirmation
    MOV AH, 09H
    LEA DX, DELIVERY_CONFIRM
    INT 21H

    ; Display user details
    CALL DISPLAY_USER_DETAILS

    lea dx,delivery_print 
    mov ah,09H
    int 21h
    ; Display delivery address
    LEA DX, DELIVERY_ADDRESS
    INT 21H

    ; Display ordered items
    CALL DISPLAY_ORDERED_ITEMS

    ; Display delivery success message
    MOV AH, 09H
    LEA DX, DELIVERY_SUCCESS
    INT 21H

    ; Increment the transaction count
    INC TRANSACTS

    ; Press any key to continue
    CALL PRESS_KEY_CON

    RET
DELIVERY ENDP

END MAIN