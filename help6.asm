.MODEL SMALL
.STACK 100H
.DATA
    ; Menu structure stored as strings
    MenuLine1 DB '      *************************************************', 13, 10, '$'
    MenuLine2 DB '      *                                               *', 13, 10, '$'
    MenuLine3 DB '      *         WELCOME TO MCC RESTAURANT             *', 13, 10, '$'
    MenuLine4 DB '      *     ~ Today: Monday, Food Ordering System     *', 13, 10, '$' 
    MenuLine5 DB '      *    1. View Cart                               *', 13, 10, '$'
    MenuLine6 DB '      *    2. Food Order                              *', 13, 10, '$'
    MenuLine7 DB '      *************************************************', 13, 10, '$'

    ; Header DATA segment 
    HEADER1 DB 10, 13, "	     |----------------------------| $" 
    HEADER2 DB 10, 13, "	     |       MCC Restaurant       | $" 
    HEADER3 DB 10, 13, "	     |                            | $"
    HEADER4 DB 10, 13, "	     | Operational Hours: 6AM-6PM | $"
    HEADER5 DB 10, 13, "	     |----------------------------| $"

    ; Login module DATA segment 
    USER_ID DB 10, 13, "Please enter USER ID: $"
    INVALID DB 10, 13, "Invalid User ID !!! $"
    VALID DB 10, 13, "Login Successful ! $"
    IN_USERID DB 5 DUP(?)

    ; Continue prompt
    TXT DB 10, 13, " 	Press any key to continue ...$"

    ; Food menu options
    FoodMenuLine1 DB 13, 10, "     ************ FOOD MENU *************", 13, 10, '$'
    FoodMenuLine2 DB 13, 10, "     1. Burger                  5.00", 13, 10, '$'
    FoodMenuLine3 DB 13, 10, "     2. Pizza                   8.00", 13, 10, '$'
    FoodMenuLine4 DB 13, 10, "     3. Pasta                   7.00", 13, 10, '$'
    FoodMenuLine5 DB 13, 10, "     4. Salad                   4.00", 13, 10, '$'
    FoodMenuLine6 DB 13, 10, "     5. Soft Drink              2.00", 13, 10, '$'
    FoodMenuLine7 DB 13, 10, "     ***********************************", 13, 10, '$'

    ; Customize menu DATA segment
    NAME_PROMPT DB 10, 13, "Enter your name: $"
    PHONE_PROMPT DB 10, 13, "Enter your phone number: $"
    ORDER_PROMPT DB 10, 13, "Enter the number of the food you want to order: $"
    QUANTITY_PROMPT DB 10, 13, "Enter the quantity: $"
    ADD_MORE_PROMPT DB 10, 13, "Do you want to add more items to your order? (Y/N): $"
    NAME_BUFFER DB 30 DUP(?)
    PHONE_BUFFER DB 15 DUP(?)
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
    PAYMENT_PROMPT DB 10, 13, "Choose your payment method:", 13, 10, '$'
    PAYMENT_OPTION1 DB 10, 13, "1. Cash", 13, 10, '$'
    PAYMENT_OPTION2 DB 10, 13, "2. Credit Card", 13, 10, '$'
    PAYMENT_OPTION3 DB 10, 13, "3. Online Transfer", 13, 10, '$'
    PAYMENT_CHOICE DB 2 DUP(?)

    ; Payment confirmation
    PAYMENT_CONFIRM DB 10, 13, "Payment successful! Thank you for your order.", 13, 10, '$'

    newline db 10,13,'$'
    space db 10,13,'	     $'
    food1 db 'Burger         $'
    food2 db 'Pizza          $'
    food3 db 'Pasta          $'
    food4 db 'Salad          $'
    food5 db 'Soft Drink     $'
    foodselected db ?
.CODE
MAIN PROC FAR
    MOV AX, @DATA
    MOV DS, AX

    ; Login module 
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

;-----------------------------------------DISPLAY HEADER----------------------------------------------	
HOME:
    MOV AH, 09H
    LEA DX, HEADER1        ; display HEADER1
    INT 21H
	
    LEA DX, HEADER2        ; display HEADER2
    INT 21H

    LEA DX, HEADER3        ; display HEADER3
    INT 21H	

    LEA DX, HEADER4        ; display HEADER4
    INT 21H

    LEA DX, HEADER5        ; display HEADER5
    INT 21H	

    ; Extra CR LF characters
    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    ; Display the menu
    LEA DX, MenuLine1
    MOV AH, 09H
    INT 21H

    LEA DX, MenuLine2
    MOV AH, 09H
    INT 21H

    LEA DX, MenuLine3
    MOV AH, 09H
    INT 21H

    LEA DX, MenuLine4
    MOV AH, 09H
    INT 21H

    LEA DX, MenuLine5
    MOV AH, 09H
    INT 21H

    LEA DX, MenuLine6
    MOV AH, 09H
    INT 21H

    LEA DX, MenuLine7
    MOV AH, 09H
    INT 21H

    ; Prompt to press any key to continue
    LEA DX, TXT
    MOV AH, 09H
    INT 21H

    ; Wait for a key press
    MOV AH, 01H
    INT 21H

    ; Display the food menu after key press
    LEA DX, FoodMenuLine1
    MOV AH, 09H
    INT 21H

    LEA DX, FoodMenuLine2
    MOV AH, 09H
    INT 21H

    LEA DX, FoodMenuLine3
    MOV AH, 09H
    INT 21H

    LEA DX, FoodMenuLine4
    MOV AH, 09H
    INT 21H

    LEA DX, FoodMenuLine5
    MOV AH, 09H
    INT 21H

    LEA DX, FoodMenuLine6
    MOV AH, 09H
    INT 21H

    LEA DX, FoodMenuLine7
    MOV AH, 09H
    INT 21H

    ; Customize menu
CUSTOMIZE_MENU:
    ; Prompt for name
    MOV AH, 09H
    LEA DX, NAME_PROMPT
    INT 21H

    MOV CX, 30             ; Maximum 30 characters for name
    MOV BX, 0              ; Reset BX for indexing

ACCEPT_NAME:
    MOV AH, 01H            ; Accept character with echo
    INT 21H
    CMP AL, 0DH            ; Check for Enter key
    JE NAME_DONE
    MOV NAME_BUFFER[BX], AL
    INC BX
    LOOP ACCEPT_NAME

NAME_DONE:
    MOV NAME_BUFFER[BX], '$' ; Null-terminate the string

    ; Prompt for phone number
    MOV AH, 09H
    LEA DX, PHONE_PROMPT
    INT 21H

    MOV CX, 15             ; Maximum 15 characters for phone number
    MOV BX, 0              ; Reset BX for indexing

ACCEPT_PHONE:
    MOV AH, 01H            ; Accept character with echo
    INT 21H
    CMP AL, 0DH            ; Check for Enter key
    JE PHONE_DONE
    MOV PHONE_BUFFER[BX], AL
    INC BX
    LOOP ACCEPT_PHONE

PHONE_DONE:
    MOV PHONE_BUFFER[BX], '$' ; Null-terminate the string

    ; Prompt for food order
ORDER_LOOP:
    MOV AH, 09H
    LEA DX, ORDER_PROMPT
    INT 21H


ACCEPT_ORDER:
    MOV AH, 01H            ; Accept character with echo
    INT 21H
    MOV foodselected, AL

    ; Prompt for quantity
    MOV AH, 09H
    LEA DX, QUANTITY_PROMPT
    INT 21H

    MOV AH, 01H            ; Accept character with echo
    INT 21H
    MOV QUANTITY_BUFFER, AL
    
    xor bx,bx
    mov bl,foodselected
    sub bl,'1'
    sub al,'0'
    add [quantity_list+bx],al
    mov cl,[price_list+bx]
    mul cl
    add total_price,al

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
    inc bx
    JMP ORDER_LOOP         ; Use a near jump to go back to the order loop

EXIT_ORDER_LOOP:
    ; Display receipt
    CALL DISPLAY_RECEIPT

    ; Call the payment function after displaying the receipt
    CALL PAYMENT

    ; Exit program
    MOV AX, 4C00H
    INT 21H

MAIN ENDP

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
    
    lea dx,newline 
    int 21h 
    ; Display ordered items
    MOV CX, 0
    MOV CL, 5
    MOV BX, 0

DISPLAY_ORDER_LOOP:
    CMP CX, 0
    JE DISPLAY_TOTAL_PRICE
    mov dl,quantity_list[bx]
    cmp dl,0  
    je continueDisplayOrder

    lea dx,space
    mov ah,09h 
    int 21h
    ; Display item name
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    call printFood

    ; print item name 

    ; Display quantity
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    MOV DL, QUANTITY_LIST[BX]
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
    MOV AL, PRICE_LIST[BX] 
    MUL QUANTITY_LIST[BX]
    CALL DISPLAY_PRICE

    MOV AH, 02H
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
continueDisplayOrder:
    ; Move to the next line

    INC BX
    LOOP DISPLAY_ORDER_LOOP

DISPLAY_TOTAL_PRICE:
    ; Display total price
    MOV AH, 09H
    LEA DX, RECEIPT_LINE9
    INT 21H
 
    lea dx,newline 
    mov ah,09h 
    int 21h 
    lea dx,space  
    int 21h
    MOV DL, 'T'
    mov ah,02h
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
    xor ah,ah
    MOV Al, TOTAL_PRICE
    CALL DISPLAY_PRICE

    RET
DISPLAY_RECEIPT ENDP

; Subroutine to display price
DISPLAY_PRICE PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    cmp al,9
    ja twoDigits
    mov dl,al
    add dl,'0'
    mov ah,02H 
    int 21h 
    jmp end_display_price
    twoDigits:
    mov bl,10 
    div bl  
    mov cl,ah   
    mov dl,al   
    add dl,'0'
    mov ah,02h 
    int 21h 
    mov dl,cl   
    add dl,'0' 
    mov ah,02h  
    int 21h

    end_display_price:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DISPLAY_PRICE ENDP

; Payment function
PAYMENT PROC
    ; Display payment options
    MOV AH, 09H
    LEA DX, PAYMENT_PROMPT
    INT 21H

    LEA DX, PAYMENT_OPTION1
    INT 21H

    LEA DX, PAYMENT_OPTION2
    INT 21H

    LEA DX, PAYMENT_OPTION3
    INT 21H

    ; Accept payment choice
    MOV AH, 01H
    INT 21H
    MOV PAYMENT_CHOICE[0], AL

    ; Display user details and ordered items
    CALL DISPLAY_USER_DETAILS
    CALL DISPLAY_ORDERED_ITEMS

    ; Display payment confirmation
    MOV AH, 09H
    LEA DX, PAYMENT_CONFIRM
    INT 21H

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
    
    lea dx,newline 
    int 21h 
    ; Display ordered items
    MOV CX, 0
    MOV CL, 5
    MOV BX, 0

display_ordered_item:
    CMP CX, 0
    JE DISPLAY_TOTAL_PRICE2
    mov dl,quantity_list[bx]
    cmp dl,0  
    je continueDisplayOrder2

    lea dx,space
    mov ah,09h 
    int 21h
    ; Display item name
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    call printFood

    ; print item name 

    ; Display quantity
    MOV AH, 02H
    MOV DL, ' '
    INT 21H
    MOV DL, QUANTITY_LIST[BX]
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
    MOV AL, PRICE_LIST[BX] 
    MUL QUANTITY_LIST[BX]
    CALL DISPLAY_PRICE 
    
    continueDisplayOrder2:
    inc bx 
loop display_ordered_item
DISPLAY_TOTAL_PRICE2:
    ; Display total price
    MOV AH, 09H
    LEA DX, RECEIPT_LINE9
    INT 21H
 
    lea dx,newline 
    mov ah,09h 
    int 21h 
    lea dx,space  
    int 21h
    MOV DL, 'T'
    mov ah,02h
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
    xor ah,ah
    MOV Al, TOTAL_PRICE
    CALL DISPLAY_PRICE
DISPLAY_ORDERED_ITEMS_END:
    RET
DISPLAY_ORDERED_ITEMS ENDP
printFood proc   
    cmp bx, 0 
    je printBurger 
    cmp bx, 1 
    je printPizza
    cmp bx,2
    je printPasta
    cmp bx,3
    je printSalad
    cmp bx,4
    je printSoftDrink

    printBurger:
    lea dx, food1  
    mov ah,09h 
    int 21h 
    jmp printFoodEnd 
    printPizza:
    lea dx, food2 
    mov ah,09h 
    int 21h 
    jmp printFoodEnd 
    printPasta:
    lea dx, food3
    mov ah,09h 
    int 21h 
    jmp printFoodEnd 
    printSalad:
    lea dx, food4  
    mov ah,09h 
    int 21h 
    jmp printFoodEnd 
    printSoftDrink:
    lea dx, food5 
    mov ah,09h 
    int 21h  
    printFoodEnd:
    ret
printFood endp 
END MAIN