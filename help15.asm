; Simple POS System in Assembly Language
; Compatible with Turbo Assembler (TASM)
; Author: Your Name

.MODEL SMALL
.STACK 100H
.DATA

; Messages
main_menu_msg DB 0DH,0AH, '===== Main Menu =====', 0DH, 0AH
              DB '1. Process Transaction', 0DH,0AH
              DB '2. Registration', 0DH,0AH
              DB '3. Generate Receipt', 0DH,0AH
              DB '4. Logout', 0DH,0AH
              DB 'Select an option (1-4): $'

invalid_option_msg DB 0DH,0AH,'Invalid option! Please try again.', 0DH, 0AH, '$'

; Item details
item_list DB 'Available Items:', 0DH,0AH
          DB '1. 100 Plus - RM 3', 0DH, 0AH
          DB '2. Cola      - RM 4', 0DH, 0AH
          DB '3. Lemon Tea - RM 5', 0DH,0AH, '$'

item_names1 DB '100 Plus$'
item_names2 DB 'Cola$'
item_names3 DB 'Lemon Tea$'

item_prices DW 3, 4, 5

; Transaction variables
total_price DW 0
item_quantity DW 0
selected_item DB 0
more_items_prompt DB 0DH,0AH,'Do you want to add more items? (Y/N): $'
member_prompt DB 0DH,0AH,'Is the customer a member? (Y/N): $'
payment_prompt DB 0DH,0AH,'Enter the amount given by the customer: $'
cancel_prompt DB 0DH,0AH,'Insufficient funds. Do you want to cancel the transaction? (Y/N): $'
change_msg DB 0DH,0AH,'Change to return: RM $'

; Receipt data
purchased_items_labels DB 10 DUP(0)
purchased_items_quantities DW 10 DUP(0)
num_purchased_items DW 0
amount_given DW 0
change_returned DW 0

; Registration variables
member_names DB 200 DUP('$')   ; 10 members x 20 chars each
member_emails DB 300 DUP('$')  ; 10 members x 30 chars each
num_members DW 0
register_menu_msg DB 0DH,0AH,'===== Registration Menu =====', 0DH,0AH
                  DB '1. Register a new member', 0DH,0AH
                  DB '2. Display registered members', 0DH,0AH
                  DB '3. Return to Main Menu', 0DH,0AH
                  DB 'Select an option (1-3): $'
member_name_prompt DB 0DH,0AH,'Enter member''s name: $'
member_email_prompt DB 0DH,0AH,'Enter member''s email: $'
members_list_msg DB 0DH,0AH,'===== Registered Members =====', 0DH,0AH,'$'

; Additional Messages
dash_space_msg DB ' - $', 0
x_space_msg DB ' x $', 0
select_item_prompt DB 'Select an item number (1-3): $'
enter_quantity_prompt DB 'Enter quantity: $'
transaction_complete_msg DB 'Transaction complete. Press any key to return to Main Menu...', '$'
current_total_msg DB 'Current total: RM $', 0
member_registered_msg DB 10,13,'Member registered successfully.', 0DH,0AH,'$'
member_list_full_msg DB 'Member list is full.', 0DH,0AH,'$'
press_any_key_msg DB 'Press any key to return...', '$'
receipt_header_msg DB '===== Receipt =====', 0DH,0AH,'$'
total_price_msg DB 'Total Price: RM $', 0
amount_given_msg DB 'Amount Given: RM $', 0
change_returned_msg DB 'Change Returned: RM $', 0
press_any_key_main_menu_msg DB 'Press any key to return to Main Menu...', '$'

; Buffers for input
BUFFER_SIZE EQU 80
input_buffer DB BUFFER_SIZE DUP(0)  ; Input buffer for strings

; Miscellaneous
newline DB 0DH,0AH,'$'

; Number constants
TEN DW 10

; Variable for GET_NUMBER
total DW 0

discount_msg DB 'RM 2 discount applied for members.', 0DH, 0AH, '$'
new_total_msg DB 'New total after discount: RM $', 0

; Login variables
login_username_prompt DB 0DH,0AH,'Enter username: $'
login_password_prompt DB 0DH,0AH,'Enter password: $'
login_success_msg DB 0DH,0AH,'Login successful!',0DH,0AH,'$'
login_failure_msg DB 0DH,0AH,'Login failed! Please try again.',0DH,0AH,'$'

; Predefined correct username and password
correct_username DB 'admin',0
correct_password DB 'password',0

; Logout confirmation
logout_confirm_prompt DB 0DH,0AH,'Do you want to log out? (Y/N): $'

;added
noNumber db 'You must input a value!$'
beforeat db 0 
afterat db 0
invalidEmail db 10,13,'Invalid email format!$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV ES, AX     ; Set ES to point to the data segment

LOGIN_LOOP:
    CALL LOGIN
    CMP AL, 1
    JE MAIN_MENU
    JMP LOGIN_LOOP

MAIN_MENU:
    CALL CLEAR_SCREEN
    LEA DX, main_menu_msg
    MOV AH, 09H
    INT 21H

    ; Get user option
    CALL GET_SINGLE_CHAR
    SUB AL, '0'
    MOV BL, AL

    CMP BL, 1
    JNE NotOption1
    JMP PROCESS_TRANSACTION
NotOption1:
    CMP BL, 2
    JNE NotOption2
    JMP REGISTRATION
NotOption2:
    CMP BL, 3
    JNE NotOption3
    JMP GENERATE_RECEIPT
NotOption3:
    CMP BL, 4
    JNE INVALID_OPTION
    JMP LOGOUT

INVALID_OPTION:
    LEA DX, invalid_option_msg
    MOV AH, 09H
    INT 21H
    mov ah,01h  
    int 21h
    JMP MAIN_MENU

; Process Transaction
PROCESS_TRANSACTION:
    MOV num_purchased_items, 0
    MOV total_price, 0

; Transaction Loop
TRANSACTION_LOOP:
    CALL CLEAR_SCREEN
    LEA DX, item_list
    MOV AH, 09H
    INT 21H

    ; Ask for item selection
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    LEA DX, select_item_prompt
    MOV AH, 09H
    INT 21H
    CALL GET_SINGLE_CHAR
    SUB AL, '0'

    ; Validate item selection
    CMP AL, 1
    JAE CHECK_MAX_VALUE    ; If AL >= 1, proceed to check max value
    JMP INVALID_ITEM_LABEL

CHECK_MAX_VALUE:
    CMP AL, 3
    JBE VALID_ITEM_SELECTED   ; If AL <= 3, item is valid
    JMP INVALID_ITEM_LABEL

VALID_ITEM_SELECTED:
    MOV selected_item, AL

    ; Ask for quantity
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    LEA DX, enter_quantity_prompt
    MOV AH, 09H
    INT 21H
    MOV total, 0       ; Initialize total to 0 before calling GET_NUMBER
    
    CALL GET_NUMBER
    MOV AX, total
    MOV item_quantity, AX

    ; Calculate total
    XOR BX, BX              ; Clear BX
    MOV BL, selected_item   ; Move selected_item into BL
    DEC BX                  ; Adjust index (1-based to 0-based)
    MOV SI, OFFSET item_prices
    MOV AX, BX
    SHL AX, 1               ; Multiply BX by 2 (size of word)
    ADD SI, AX
    MOV AX, [SI]
    MUL item_quantity
    ADD total_price, AX

    ; Store purchased item details
    MOV BX, num_purchased_items
    MOV AL, selected_item
    MOV purchased_items_labels[BX], AL
    MOV SI, OFFSET purchased_items_quantities
    SHL BX, 1 ; Multiply BX by 2
    ADD SI, BX
    MOV AX, item_quantity
    MOV [SI], AX
    INC num_purchased_items

    ; Display current total
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    LEA DX, current_total_msg
    MOV AH, 09H
    INT 21H
    MOV AX, total_price
    CALL DISPLAY_NUMBER

    ; Ask to add more items
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    moreitems:
    LEA DX, more_items_prompt
    MOV AH, 09H
    INT 21H
    CALL GET_SINGLE_CHAR
    CMP AL, 'Y'
    JNE CHECK_N
    JMP TRANSACTION_LOOP
CHECK_N:
    CMP AL, 'y'
    JNE CONTINUE_TRANSACTION
    JMP TRANSACTION_LOOP
CONTINUE_TRANSACTION:
    cmp al,'n'
    je CONTINUE_TRANSACTION2
    cmp al,'N'
    je CONTINUE_TRANSACTION2
    lea dx,invalid_option_msg
    mov ah,09h 
    int 21h 
    jmp moreitems

CONTINUE_TRANSACTION2:
    ; Apply discount for members
    LEA DX, member_prompt
    MOV AH, 09H
    INT 21H
    CALL GET_SINGLE_CHAR
    CMP AL, 'Y'
    JNE CHECK_MEMBER_N
    JMP APPLY_MEMBER_DISCOUNT
CHECK_MEMBER_N:
    CMP AL, 'y'
    JNE PAYMENT
    JMP APPLY_MEMBER_DISCOUNT

APPLY_MEMBER_DISCOUNT:
    LEA DX, newline
    MOV AH, 09H
    INT 21H

    LEA DX, discount_msg ; Show that a discount is being applied
    MOV AH, 09H
    INT 21H

    SUB total_price, 2   ; Apply discount of RM 2 to total price

    ; Show the new total after discount
    LEA DX, new_total_msg
    MOV AH, 09H
    INT 21H
    MOV AX, total_price
    CALL DISPLAY_NUMBER
    JMP PAYMENT_LOOP

PAYMENT:
    cmp al,'n'
    je PAYMENT_LOOP
    cmp al,'N'
    je PAYMENT_LOOP
    lea dx,invalid_option_msg
    mov ah,09h 
    int 21h 
    jmp CONTINUE_TRANSACTION2
PAYMENT_LOOP:
    LEA DX, payment_prompt
    MOV AH, 09H
    INT 21H
    MOV total, 0       ; Initialize total to 0 before calling GET_NUMBER
    CALL GET_NUMBER
    MOV AX, total
    MOV amount_given, AX
    CMP AX, total_price
    JB INSUFFICIENT_FUNDS

    ; Calculate change
    MOV AX, amount_given
    SUB AX, total_price
    MOV change_returned, AX
    ; Display change
    LEA DX, change_msg
    MOV AH, 09H
    INT 21H
    MOV AX, change_returned
    CALL DISPLAY_NUMBER

    ; Transaction complete
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    LEA DX, transaction_complete_msg
    MOV AH, 09H
    INT 21H
    MOV AH, 08H
    INT 21H
    JMP MAIN_MENU

INSUFFICIENT_FUNDS:
    ; Ask to cancel transaction
    LEA DX, cancel_prompt
    MOV AH, 09H
    INT 21H
    CALL GET_SINGLE_CHAR
    CMP AL, 'Y'
    JNE CHECK_CANCEL_N
    JMP MAIN_MENU
CHECK_CANCEL_N:
    CMP AL, 'y'
    JNE PAYMENT_LOOP
    JMP MAIN_MENU

INVALID_ITEM_LABEL:
    LEA DX, invalid_option_msg
    MOV AH, 09H
    INT 21H
    mov ah,01h  
    int 21h
    JMP TRANSACTION_LOOP

; Registration
REGISTRATION:
REGISTRATION_MENU:
    CALL CLEAR_SCREEN
    LEA DX, register_menu_msg
    MOV AH, 09H
    INT 21H

    ; Get user option
    CALL GET_SINGLE_CHAR
    SUB AL, '0'
    MOV BL, AL

    CMP BL, 1
    JNE RegOption2
    JMP REGISTER_MEMBER
RegOption2:
    CMP BL, 2
    JNE RegOption3
    JMP DISPLAY_MEMBERS
RegOption3:
    CMP BL, 3
    JNE INVALID_REG_OPTION
    JMP MAIN_MENU

INVALID_REG_OPTION:
    LEA DX, invalid_option_msg
    MOV AH, 09H
    INT 21H
    mov ah,01h 
    int 21h
    JMP REGISTRATION_MENU

JMP_MEMBER_LIST_FULL:
jmp member_list_full 

REGISTER_MEMBER:
    ; Check if member list is full
    MOV AX, num_members
    CMP AX, 10
    JGE JMP_MEMBER_LIST_FULL

    lea si,member_names+2 
    mov cx,98
    clearname:
    mov al,'$'
    mov [si],al  
    inc si
    loop clearname

    ; Get member name
    LEA DX, member_name_prompt
    MOV AH, 09H
    INT 21H

    lea dx,member_names 
    mov ah,0ah 
    int 21h

    lea si,member_emails+2 
    mov cx,98
    clearemail:
    mov al,'$'
    mov [si],al  
    inc si
    loop clearemail

    enterEmail:
    ; Get member email
    LEA DX, member_email_prompt
    MOV AH, 09H
    INT 21H
    lea dx,member_emails
    mov ah,0ah 
    int 21h

    lea si,member_emails+2 
    xor ch,ch
    mov cl,member_emails+1
    loopEmail:
    mov al,[si]  
    cmp al,'@'
    je afteratloop
    inc si 
    inc beforeat
    loop loopEmail
    jmp checkEmailFormat

    wrongEmailFormat:
    lea dx,invalidEmail
    mov ah,09h 
    int 21h 
    jmp enterEmail

    afteratloop:
    mov al,[si] 
    inc afterat 
    loop afteratloop
    dec afterat
    checkEmailFormat:
    cmp beforeat,0
    je wrongEmailFormat 
    cmp afterat,0
    je wrongEmailFormat 

    ; Increment number of members
    INC num_members

    ; Registration complete
    LEA DX, member_registered_msg
    MOV AH, 09H
    INT 21H
    mov ah,01h  
    int 21h
    JMP REGISTRATION_MENU

MEMBER_LIST_FULL:
    LEA DX, member_list_full_msg
    MOV AH, 09H
    INT 21H
    JMP REGISTRATION_MENU

DISPLAY_MEMBERS:
    ; Display all registered members
    CALL CLEAR_SCREEN
    LEA DX, members_list_msg
    MOV AH, 09H
    INT 21H

DISPLAY_MEMBER_LOOP:

    ; Display member name
    LEA DX, member_names+2
    MOV AH, 09H
    INT 21H

    lea dx,newline 
    int 21h

    ; Display member email
    LEA DX, member_emails+2
    INT 21H

END_DISPLAY_MEMBERS:
    ; Wait for key press
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    LEA DX, press_any_key_msg
    MOV AH, 09H
    INT 21H
    MOV AH, 08H
    INT 21H
    JMP REGISTRATION_MENU

; Generate Receipt
GENERATE_RECEIPT:
    CALL CLEAR_SCREEN
    LEA DX, receipt_header_msg
    MOV AH, 09H
    INT 21H

    MOV BX, 0
GENERATE_RECEIPT_LOOP:
    CMP BX, num_purchased_items
    JGE END_GENERATE_RECEIPT

    ; Get item label
    MOV AL, purchased_items_labels[BX]
    cmp al,1 
    je printName1 
    cmp al,2 
    je printName2 
    cmp al,3 
    je printName3 
    printName1:
    lea dx,item_names1 
    MOV AH, 09H
    INT 21H
    jmp printQuantity
    printName2:
    lea dx,item_names2
    MOV AH, 09H
    INT 21H
    jmp printQuantity
    printName3:
    lea dx,item_names3
    MOV AH, 09H
    INT 21H
    jmp printQuantity

    printQuantity:
    ; Display quantity
    LEA DX, x_space_msg
    MOV AH, 09H
    INT 21H
    MOV SI, OFFSET purchased_items_quantities
    MOV AX, BX
    SHL AX, 1 ; Multiply BX by 2
    ADD SI, AX
    MOV AX, [SI]
    CALL DISPLAY_NUMBER

    ; New line
    LEA DX, newline
    MOV AH, 09H
    INT 21H

    INC BX
    JMP GENERATE_RECEIPT_LOOP

END_GENERATE_RECEIPT:
    ; Display total price after discount
    LEA DX, total_price_msg
    MOV AH, 09H
    INT 21H
    MOV AX, total_price
    CALL DISPLAY_NUMBER

    ; Display amount given by the customer
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    LEA DX, amount_given_msg
    MOV AH, 09H
    INT 21H
    MOV AX, amount_given
    CALL DISPLAY_NUMBER

    ; Display change returned
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    LEA DX, change_returned_msg
    MOV AH, 09H
    INT 21H
    MOV AX, change_returned
    CALL DISPLAY_NUMBER

    ; Wait for key press to return to main menu
    LEA DX, newline
    MOV AH, 09H
    INT 21H
    LEA DX, press_any_key_main_menu_msg
    MOV AH, 09H
    INT 21H
    MOV AH, 08H
    INT 21H
    JMP MAIN_MENU

; Logout
LOGOUT:
    ; Ask for logout confirmation
    LEA DX, logout_confirm_prompt
    MOV AH, 09H
    INT 21H
    CALL GET_SINGLE_CHAR
    CMP AL, 'Y'
    JE LOGOUT_CONFIRMED
    CMP AL, 'y'
    JE LOGOUT_CONFIRMED
    cmp al,'N'
    je LOGOUT_MAIN_MENU
    cmp al,'n'
    je LOGOUT_MAIN_MENU
    lea dx,invalid_option_msg
    mov ah,09h 
    int 21h
    mov ah,01h 
    int 21h
    ; If not 'Y' or 'y', return to main menu
    JMP LOGOUT

LOGOUT_MAIN_MENU:
    jmp MAIN_MENU
    
LOGOUT_CONFIRMED:
    JMP LOGIN_LOOP

; Exit Program
EXIT_PROGRAM:
    MOV AH, 4CH
    INT 21H

; Close the MAIN procedure
MAIN ENDP

; Clear Screen Procedure
CLEAR_SCREEN PROC
    MOV AH, 06H
    MOV AL, 0
    MOV BH, 07H
    MOV CX, 0
    MOV DX, 184FH
    INT 10H
    MOV AH, 02H
    MOV BH, 00H
    MOV DH, 00H
    MOV DL, 00H
    INT 10H
    RET
CLEAR_SCREEN ENDP

; Get String Procedure (Corrected)
GET_STRING PROC
    ; Reads a string from keyboard into input_buffer
    ; Null-terminates the string
    ; On return, the string is in input_buffer, and null-terminated

    LEA DI, input_buffer
    MOV CX, BUFFER_SIZE
    DEC CX              ; Reserve space for null terminator
GET_STRING_LOOP:
    MOV AH, 01h         ; DOS function 01h - input character with echo
    INT 21h
    CMP AL, 0Dh         ; Check for Enter key
    JE GET_STRING_DONE
    STOSB               ; Store AL into [DI], increment DI
    LOOP GET_STRING_LOOP
    JMP GET_STRING_LOOP

GET_STRING_DONE:
    MOV BYTE PTR [DI], 0 ; Null-terminate the string
    RET
GET_STRING ENDP

; Get Single Character Procedure
GET_SINGLE_CHAR PROC
    MOV AH, 01H
    INT 21H
    RET
GET_SINGLE_CHAR ENDP

; Get Number Procedure
GET_NUMBER PROC
    ; Initialize variables
    XOR AX, AX       ; Clear AX
    MOV total, AX
GET_NUMBER_LOOP:
    MOV AH, 01H
    INT 21H
    CMP AL, 0DH      ; Check for Enter key
    JE GET_NUMBER_DONE
    CMP AL, '0'
    JB GET_NUMBER_LOOP
    CMP AL, '9'
    JA GET_NUMBER_LOOP
    SUB AL, '0'      ; Convert ASCII to numeric value
    CBW              ; Extend AL to AX
    MOV BX, AX       ; BX = current digit
    MOV AX, total
    MOV CX, 10
    MUL CX           ; AX = AX * 10
    ADD AX, BX       ; AX = AX + BX
    MOV total, AX
    JMP GET_NUMBER_LOOP
GET_NUMBER_DONE:
    cmp total,0 
    je emptyNumber
    MOV AX, total    ; Return the final number in AX
    RET
emptyNumber:
    lea dx,noNumber
    mov ah,09h 
    int 21h
    jmp GET_NUMBER_LOOP
GET_NUMBER ENDP

; Display Number Procedure
DISPLAY_NUMBER PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0     ; Initialize digit count to 0
    CMP AX, 0
    JNE DISPLAY_NUMBER_LOOP
    ; If AX is 0
    MOV DL, '0'
    MOV AH, 02H
    INT 21H
    JMP DISPLAY_NUMBER_DONE

DISPLAY_NUMBER_LOOP:
    MOV BX, 10
    XOR DX, DX
    DIV BX       ; AX = AX / 10, DX = remainder
    PUSH DX      ; Save the remainder (digit)
    INC CX       ; Increment digit count
    CMP AX, 0
    JNE DISPLAY_NUMBER_LOOP

DISPLAY_DIGITS:
    POP DX
    ADD DL, '0'  ; Convert digit to ASCII
    MOV AH, 02H
    INT 21H
    LOOP DISPLAY_DIGITS

DISPLAY_NUMBER_DONE:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
DISPLAY_NUMBER ENDP

; String Compare Procedure
STRCMP PROC
    PUSH SI
    PUSH DI
COMPARE_LOOP:
    MOV AL, [SI]
    MOV BL, [DI]
    CMP AL, BL
    JNE STRCMP_NOT_EQUAL
    CMP AL, 0
    JE STRCMP_EQUAL
    INC SI
    INC DI
    JMP COMPARE_LOOP
STRCMP_NOT_EQUAL:
    MOV AL, 1        ; Strings are not equal
    JMP STRCMP_DONE
STRCMP_EQUAL:
    MOV AL, 0        ; Strings are equal
STRCMP_DONE:
    POP DI
    POP SI
    RET
STRCMP ENDP

; Login Procedure
LOGIN PROC
    CALL CLEAR_SCREEN
LOGIN_ATTEMPT:
    ; Ask for username
    LEA DX, login_username_prompt
    MOV AH, 09H
    INT 21H
    CALL GET_STRING

    ; Compare input username with correct_username
    LEA SI, input_buffer       ; SI points to the input username
    LEA DI, correct_username   ; DI points to correct_username
    CALL STRCMP
    CMP AL, 0
    JNE LOGIN_FAILED

    ; Ask for password
    LEA DX, login_password_prompt
    MOV AH, 09H
    INT 21H
    CALL GET_STRING

    ; Compare input password with correct_password
    LEA SI, input_buffer       ; SI points to the input password
    LEA DI, correct_password   ; DI points to correct_password
    CALL STRCMP
    CMP AL, 0
    JNE LOGIN_FAILED

    ; Login successful
    LEA DX, login_success_msg
    MOV AH, 09H
    INT 21H
    MOV AL, 1
    RET

LOGIN_FAILED:
    LEA DX, login_failure_msg
    MOV AH, 09H
    INT 21H
    JMP LOGIN_ATTEMPT
LOGIN ENDP

END MAIN
