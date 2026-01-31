.MODEL SMALL
.STACK 100
.DATA
    ; Login system messages
    STR_INPUT  DB 0DH,0AH,"    INPUT: ","$"
    STR_BYEBYE DB 0DH,0AH,"              SHUAN Q TO USE OUR SYSTEM :)", "$"
    IS_MEMBER DB 0

    ; ASCII WL Logo (New Logo)
    line1 db ' __            __    __  ', 0Dh, 0Ah, '$'
    line2 db '|ww|    __    |ww|  |LL| ', 0Dh, 0Ah, '$'
    line3 db '|ww|   /ww\   |ww|  |LL| ', 0Dh, 0Ah, '$'
    line4 db '|www\_/wwww\_/www|  |LL| ',0Dh, 0Ah, '$'
    line5 db ' \wwwwwwwwwwwwww/   |LL|', 0Dh, 0Ah, '$'
    line6 db '  \ww|      |ww/    |LL|_____', 0Dh, 0Ah, '$'
    line7 db '   \_/      \_/     |LLLLLLLL|', 0Dh, 0Ah, '$'

    ; Login menu strings
    LOGIN_MENU_STR              DB 0DH,0AH,14 DUP (" "),201,30 DUP (205),187
                                DB 0DH,0Ah,14 DUP (" "),186,7 DUP (" "),"CHOOSE AN ACTION",7 DUP (" "),186
                                DB 0DH,0Ah,14 DUP (" "),200,30 DUP (205),188
                                DB 0DH,0Ah,14 DUP (" "),186," 1 ",186," LOGIN                    ",186
                                DB 0DH,0Ah,14 DUP (" "),186," 2 ",186," QUIT                     ",186
                                DB 0DH,0Ah,14 DUP (" "),200,30 DUP (205),188
                                DB 0DH,0Ah,14 DUP (" "),"ENTER CHOICE > $"

    ; Error messages
    MENU_ERROR_WARNING_STR      DB 0DH,0Ah,"  INVALID INPUT > ENTER ONLY THE INDEX SHOWN ON THE MENU (2 TO EXIT)$"
    INPUT_ERROR_CONTINUE_STR    DB 0DH,0Ah,15 DUP (' '),"> PRESS ANY KEY TO CONTINUE...$"

    ; Username and Password data
    USERNAME_PROMPT             DB 0DH,0Ah,"Please enter your username: $"
    USERNAME                    DB 20 DUP('$')  ; Buffer for the user's name
    EXPECTED_USERNAME           DB "admin$"     ; Expected username
    USERNAME_INCORRECT_STR      DB 0DH,0Ah,"USERNAME INCORRECT. PLEASE TRY AGAIN.$"

    LOGIN_STR                   DB 0DH,0Ah,"Please enter your password: $"
    PASSWORD                    DB "12345$"     ; Expected password
    PASSWORD_IN                 DB 10 DUP('$')  ; Buffer for the password input
    PASSWORD_INCORRECT_STR      DB 0DH,0Ah,"PASSWORD INCORRECT. PLEASE TRY AGAIN.$"
    INCORRECT_LOGIN_NUM         DB 0
    FORCE_LOCK_SYSTEM_STR       DB 0DH,0Ah,"EXCEEDED MAXIMUM NUMBER OF TRIES [3]. SYSTEM LOCKED.",'$'

    DELETE                      DB 8, ' ', 8, '$' ; Handle backspace in password input

    ; Success message
    LOGIN_SUCCESS_STR           DB 0DH,0Ah,"Login successfully!!!",'$'

    ;commision part
    SALESMANNAME DB 10,13,"PLEASE ENTER SALESMAN NAME > $"

    COMNMENU DB  10,13,"======================================================================",13,10
                DB "||                        C O M N   M E N U                ||",13,10
                DB  "======================================================================", 13, 10, '$'

    M1 DB 10,13,'1. | PRODUCT(5%)                |$'
    M2 DB 10,13,'2. | EXTRA WARRANTY (10%)       |$'
    M3 DB 10,13,'3. | EXIT                       |$'
    M4 DB 10,13,10,13,'PLEASE ENTER YOUR CHOICE > $'

    SUM_PROMPT_TEXT   DB 10,13,10,13,"PROCEED TO SUM? (Y/N): $"

    ERRORMSGMENU1    DB 10,13,"INVALID INPUT! PLEASE ENTER A VALID NUMBER.$ "
    ERRORMSGSUM      DB 10,13,"INVALID INPUT! PLEASE ENTER ONLY 'Y' OR 'N'.$ "
    INSERT_AGAIN     DB 10,13,"Do you want to add on another order (Y/N)? $"
    INSERT_SALES     DB 10,13,"Enter The Amount Of Product Sales (RMXXX) > $"
    INSERT_EXTRAWAR  DB 10,13,"Enter The Amount Of EXTRA WARRANTY (RMXXX) > $"
    SUM_ERROR        DB 10,13,"Invalid Input, Please Try Again! $"
    PAY_MSG1         DB 10,13,"Product Sales Total: RM $"
    PAY_MSG2         DB 10,13,"Product Commission (5%): RM $"
    PAY_MSG3         DB 10,13,"Extra Warranty Commission (10%): RM $"
    PAY_MSG4         DB 10,13,"Total Commission: RM $"
    PAY_MSG5         DB 10,13,'Name: $'
    PAY_MSG6         DB 10,13,'Extra Warranty Total: RM $'
    PAY_ERROR        DB 10,13,"Invalid Input, Please Try Again! $"
    PRESS_ANY        DB 10,13,"Press any key to continue$"
    ; Buffers for Input
    ; For DOS function 0Ah, buffer format:
    ; Offset 0: Max length (BYTE)
    ; Offset 1: Actual length of input (BYTE)
    ; Offset 2 onwards: Buffer for characters

    SALESMAN_NAME_BUFFER DB 50,0,50 DUP('$')

    PROD_SALES_BUFFER DB 10,0,10 DUP(?)

    EXTRA_WARRANTY_BUFFER DB 10,0,10 DUP(?)

    ; Variables to hold numeric values
    PROD_SALES_AMOUNT                DW 0
    EXTRA_WARRANTY_AMOUNT            DW 0
    TOTAL_PRODUCT_COMMISSION         DW 0
    TOTAL_PRODUCT_COMMISSION_CENT    DW 0 
    TOTAL_EXTRA_WARRANTY_COMMISSION  DW 0
    TOTAL_EXTRA_WARRANTY_CENT DW 0
    TOTAL_ALL_COMMISSION             DW 0
    TOTAL_ALL_COMMISSION_CENT        DW 0

    ; Constants
    PER_PROD_COMMISSION          EQU 5     ; 5%
    PER_EXTRA_WARRANTY_COMMISSION EQU 10   ; 10%

    ; Temporary storage
    TEMP    DB ?
    TEMPNUM DW ?
    MULTIPLY DB 1,10,100

    ;payslip part
    ; Salary and EPF data
    basicSalary      DW 1500                ; Define basic salary
    EPF_percentage   DW 11                  ; Define EPF as 11%
    EPF              DW 0                   ; Storage for calculated EPF
    totalSalary      DW 0                   ; Storage for total salary after EPF deduction

    ; Strings for report
    PAYSLIP_HEADER        DB "============== STAFF PAYSLIP ==================$", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT1    DB " NAME: $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT2    DB " ----------                                         $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT3    DB " BASIC SALARY: $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT4    DB " ---------------------                              $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT5    DB " EPF(11%): $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT6    DB " ------------------                                 $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT7    DB "                 TOTAL: $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT8    DB "                          -----------------        $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT9    DB "--------------------------------------------       $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT10   DB " TOTAL COMMISSION: $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT11   DB "=============================================$", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT12   DB " TOTAL AMOUNT: $", 0Dh, 0Ah, '$'
    PAYSLIP_STATEMENT13   DB "=====================$", 0Dh, 0Ah, '$'
    NEWLINE2              DB 0Dh, 0Ah, '$'     ; Define a newline string
.CODE
MAIN PROC   
    ; Initialize data segment
    MOV AX,@DATA
    MOV DS,AX

    ; Display the main menu
    RESTART_IF_INVALID_INPUT:
        CALL LOGIN_MENU  ; Display the login menu

        ; LOGIN MENU USER INPUT CHOICE
        MOV AH,01H  ; Prepare to read a single character input
        INT 21H

        ; Check user input against menu options
        CMP AL,'1'
        JNE CHECK_OPTION_2 ; Check next option if not 1
        JMP RESTART_LOGIN_PROCESS ; Restart login process if option 1

    CHECK_OPTION_2:
        CMP AL,'2'
        JNE INVALID_INPUT ; Check for invalid input
        JMP EXIT ; Jump directly to EXIT if option 2

    INVALID_INPUT:
        ; Handle invalid input
        MOV BL, 04H        ; Red text color on black background
        LEA DX,MENU_ERROR_WARNING_STR   
        CALL PRINT_STRING_COLOR
        CALL INPUT_ERROR_CONTINUE
        JMP RESTART_IF_INVALID_INPUT

    MAIN_MENU_SECTION:
        ; Display "Login successfully!!!" in green text
        CALL NEWLINE
        MOV BL, 0Ah        ; Bright green text color on black background
        LEA DX, LOGIN_SUCCESS_STR
        CALL PRINT_STRING_COLOR

        ; Proceed to main menu
        CALL MAIN_MENU  ; Display the main menu

        MOV AH,01H  ; Prepare to read a single character input
        INT 21H

    EXIT:
        CALL EXIT_PROGRAM  ; Exit the program
    MAIN ENDP

; LOGIN MENU PROCEDURE
LOGIN_MENU PROC
    CALL CLEAR_SCREEN  ; Clear the screen

      ; Display the ASCII logo
    MOV AH,09H
    MOV BL,0DH
    MOV CX,25
    INT 10H

    ; Print each line of the logo
    mov ah, 09h        ; DOS interrupt to print string
    lea dx, line1      ; Load address of the first line
    int 21h            ; Call DOS interrupt

    MOV AH,09H
    MOV BL,0DH
    MOV CX,24
    INT 10H

    lea dx, line2      ; Load address of the second line
    int 21h            ; Call DOS interrupt
    
    MOV AH,09H
    MOV BL,0DH
    MOV CX,24
    INT 10H

    lea dx, line3      ; Load address of the third line
    int 21h            ; Call DOS interrupt
    
    MOV AH,09H
    MOV BL,0DH
    MOV CX,24
    INT 10H

    lea dx, line4      ; Load address of the fourth line
    int 21h            ; Call DOS interrupt

    MOV AH,09H
    MOV BL,0DH
    MOV CX,24
    INT 10H

    lea dx, line5     ; Load address of the fifth line
    int 21h            ; Call DOS interrupt

    MOV AH,09H
    MOV BL,0DH
    MOV CX,29
    INT 10H

    lea dx, line6     ; Load address of the sixth line
    int 21h            ; Call DOS interrupt

    MOV AH,09H
    MOV BL,0DH
    MOV CX,30
    INT 10H
    
    lea dx, line7     ; Load address of the seventh line
    int 21h            ; Call DOS interrupt

    ; Print login menu options
    MOV AH,09H
    LEA DX,LOGIN_MENU_STR
    INT 21H


    RET
LOGIN_MENU ENDP

; Start the login process
RESTART_LOGIN_PROCESS:
    CALL GET_USERNAME_AND_PASSWORD

; GET USERNAME AND PASSWORD PROCEDURE
GET_USERNAME_AND_PASSWORD PROC
    ; Clear the screen and prompt for username
    CALL CLEAR_SCREEN
    MOV AH,09H
    LEA DX,USERNAME_PROMPT
    INT 21H

    ; Read username
    MOV SI,0 ; INITIAL INDEX FOR 'USERNAME'

    GET_USERNAME_INPUT:
        MOV AH,01H
        INT 21H
        CMP AL,0DH ; CARRIAGE RETURN KEY
        JE CHECK_USERNAME
        CMP SI,20 ; LIMIT USERNAME LENGTH
        JE GET_USERNAME_INPUT ; IGNORE EXTRA INPUTS
        MOV USERNAME[SI],AL
        INC SI
        JMP GET_USERNAME_INPUT

    CHECK_USERNAME:
        MOV USERNAME[SI],'$' ; NULL TERMINATE THE USERNAME STRING

        ; Compare entered username with the expected username "admin"
        LEA SI, USERNAME
        LEA DI, EXPECTED_USERNAME
    COMPARE_USERNAME:
        MOV AL, [SI]
        MOV BL, [DI]
        CMP AL, BL
        JNE INVALID_USERNAME
        CMP AL, '$'
        JE VALID_USERNAME
        INC SI
        INC DI
        JMP COMPARE_USERNAME

    INVALID_USERNAME:
        MOV BL, 04H        ; Red text color on black background
        LEA DX,USERNAME_INCORRECT_STR
        CALL PRINT_STRING_COLOR
        CALL INPUT_ERROR_CONTINUE
        JMP RESTART_LOGIN_PROCESS

    VALID_USERNAME:
        ; Username is valid, prompt for password on the next line
        CALL NEWLINE
        MOV AH,09H
        LEA DX,LOGIN_STR
        INT 21H
        CALL GET_PASSWORD ; Proceed to get password
        RET
GET_USERNAME_AND_PASSWORD ENDP

; GET PASSWORD PROCEDURE
GET_PASSWORD PROC
    ; Handle password input after username is validated
    MOV SI,0 ; INITIAL INDEX FOR 'PASSWORD_IN'
    ENTER_PASSWORD:
        MOV AH,07H  ; READ CHAR
        INT 21H

        CMP AL,0DH ; CARRIAGE RETURN KEY
        JE ENTER_PASSWORD_FINISH

        CMP AL,08H ; BACKSPACE 
        JE ENTER_PASSWORD_BACKSPACE

        CMP SI,5    ; EXCEED MAX INPUT
        JE ENTER_PASSWORD ; IGNORE INPUT

        MOV PASSWORD_IN[SI],AL ; STORE INPUT

        MOV AH, 02H	; PRINT * TO HIDE PASSWORD 
        MOV DL, "*" 
        INT 21H

        INC SI
        JMP ENTER_PASSWORD ; LOOP BACK
    
    ENTER_PASSWORD_BACKSPACE:
        CMP SI, 0			; IF NEVER INPUT BEFORE
        JE  ENTER_PASSWORD	; IGNORE BACKSPACE INPUT
    
        MOV AH,09H	
        LEA DX,DELETE
        INT 21H
        
        DEC SI
        MOV PASSWORD_IN[SI], "$"
        JMP ENTER_PASSWORD

    ENTER_PASSWORD_FINISH:
        MOV PASSWORD_IN[SI], '$' ; NULL TERMINATE PASSWORD INPUT

        ; Compare entered password with the expected password "12345"
        LEA SI, PASSWORD
        LEA DI, PASSWORD_IN

    COMPARE_PASSWORD:
        MOV AL,[SI]
        MOV BL,[DI]
        CMP AL,BL
        JNE PASSWORD_INCORRECT

        CMP BL,'$'
        JNE NOT_END_OF_STRING
        MOV AL,1
        MOV IS_MEMBER,AL
        JMP MAIN_MENU_SECTION

    NOT_END_OF_STRING:
        INC SI
        INC DI
        JMP COMPARE_PASSWORD

    PASSWORD_INCORRECT:
        ; Increment incorrect password attempts counter
        INC INCORRECT_LOGIN_NUM
        ; Check if the number of incorrect attempts has reached 3
        MOV AL, INCORRECT_LOGIN_NUM
        CMP AL, 3
        JE LOCK_SYSTEM

        CALL NEWLINE
        MOV BL, 04H        ; Red text color on black background
        LEA DX,PASSWORD_INCORRECT_STR   ; PRINT INCORRECT PASSWORD MSG
        CALL PRINT_STRING_COLOR

        CALL NEWLINE
        MOV AH,09H
        LEA DX,LOGIN_STR    ; Prompt to re-enter password without clearing the username
        INT 21H
        JMP GET_PASSWORD ; Re-enter password again

    LOCK_SYSTEM:
        CALL FORCE_LOCK_PROGRAM
        JMP EXIT_SYSTEM
GET_PASSWORD ENDP

; Main menu procedure
MAIN_MENU PROC
    CALL INPUT_ERROR_CONTINUE
    CALL CLEAR_SCREEN
    SALESMAN_NAME:
    ; Display prompt
    mov ah, 09h
    mov dx, offset SALESMANNAME
    int 21h

    ; Read input
    mov dx, offset SALESMAN_NAME_BUFFER
    mov ah, 0Ah
    int 21h

    ; Proceed to menu display
    jmp COMMENU_DISPLAY

; ------------------- COMMENU_DISPLAY -------------------
COMMENU_DISPLAY:
    ; Display the menu
    mov ah, 09h
    mov dx, offset COMNMENU
    int 21h

    mov ah, 09h
    mov dx, offset M1
    int 21h

    mov ah, 09h
    mov dx, offset M2
    int 21h

    mov ah, 09h
    mov dx, offset M3
    int 21h

ORDER_LOOP:
    ; Display choice prompt
    mov ah, 09h
    mov dx, offset M4
    int 21h

    ; Read choice
    mov ah, 01h
    int 21h
    mov TEMP, al

    ; Validate choice
    cmp TEMP, '1'
    je PRODUCT_SALES_MENU
    cmp TEMP, '2'
    je EXTRA_WARRANTY_MENU
    cmp TEMP, '3'
    je ORDER_LOOP_EXIT
    jmp INVALID_MENU_NUMBER

ORDER_LOOP_EXIT:
call EXIT_PROGRAM
; ------------------- PRODUCT_SALES_MENU -------------------
PRODUCT_SALES_MENU:
    ; Display prompt
    mov ah, 09h
    mov dx, offset INSERT_SALES
    int 21h

    ; Read input
    mov dx, offset PROD_SALES_BUFFER
    mov ah, 0Ah
    int 21h

    ; Convert input to number
    lea si, PROD_SALES_BUFFER+2
    mov cl,PROD_SALES_BUFFER+1
    call STRING_TO_NUMBER
    mov ax,TEMPNUM 
    mov TEMPNUM,0
    ADD PROD_SALES_AMOUNT, ax

    jmp COMFORM_COMM

; ------------------- EXTRA_WARRANTY_MENU -------------------
EXTRA_WARRANTY_MENU:
    ; Display prompt
    mov ah, 09h
    mov dx, offset INSERT_EXTRAWAR
    int 21h

    ; Read input
    mov dx, offset EXTRA_WARRANTY_BUFFER
    mov ah, 0Ah
    int 21h

    ; Convert input to number
    lea si, EXTRA_WARRANTY_BUFFER+2
    mov cl,EXTRA_WARRANTY_BUFFER+1
    call STRING_TO_NUMBER
    mov ax,TEMPNUM 
    mov TEMPNUM,0
    ADD EXTRA_WARRANTY_AMOUNT, ax

    jmp COMFORM_COMM

; ------------------- COMFORM_COMM -------------------
COMFORM_COMM:
    mov ah, 09h
    mov dx, offset INSERT_AGAIN
    int 21h

    ; Read response
    mov ah, 01h
    int 21h
    and al, 0DFh   ; Convert to uppercase
    cmp al, 'Y'
    je COMFORM_COMM_ORDER_LOOP
    cmp al, 'N'
    je PROCEED_SUM
    ; Invalid input
    mov ah, 09h
    mov dx, offset PAY_ERROR
    int 21h
    jmp COMFORM_COMM

    COMFORM_COMM_ORDER_LOOP:
    call ORDER_LOOP

; ------------------- PROCEED_SUM -------------------
PROCEED_SUM:
    ; Display proceed to sum prompt
    mov ah, 09h
    mov dx, offset SUM_PROMPT_TEXT
    int 21h

    ; Read response
    mov ah, 01h
    int 21h
    and al, 0DFh   ; Convert to uppercase
    cmp al, 'Y'
    je BILLING
    cmp al, 'N'
    je PROCEED_COMMENU_DISPLAY
    ; Invalid input
    mov ah, 09h
    mov dx, offset SUM_ERROR
    int 21h
    jmp PROCEED_SUM

    PROCEED_COMMENU_DISPLAY:
    call COMMENU_DISPLAY

; ------------------- BILLING -------------------
BILLING:
    ; Calculate product commission
    mov ax, PROD_SALES_AMOUNT
    mov bx, PER_PROD_COMMISSION
    mul bx          ; DX:AX = AX * BX
    mov bx, 100
    div bx          ; AX = total commission
    mov TOTAL_PRODUCT_COMMISSION, ax
    mov TOTAL_PRODUCT_COMMISSION_CENT, dx

    ; Calculate extra warranty commission
    mov ax, EXTRA_WARRANTY_AMOUNT
    mov bx, PER_EXTRA_WARRANTY_COMMISSION
    mul bx
    mov bx, 100
    div bx
    mov TOTAL_EXTRA_WARRANTY_COMMISSION, ax
    mov TOTAL_EXTRA_WARRANTY_CENT, dx

    ; Calculate total commission
    mov ax, TOTAL_PRODUCT_COMMISSION
    add ax, TOTAL_EXTRA_WARRANTY_COMMISSION
    mov TOTAL_ALL_COMMISSION, ax

    mov ax,TOTAL_PRODUCT_COMMISSION_CENT
    add ax,TOTAL_EXTRA_WARRANTY_CENT
    mov TOTAL_ALL_COMMISSION_CENT, ax

    cmp TOTAL_ALL_COMMISSION_CENT, 99
    ja addOne 
    jmp doneAddOne
    addOne:
    sub TOTAL_ALL_COMMISSION_CENT,100 
    inc TOTAL_ALL_COMMISSION
    doneAddOne:
    ; Display results
    ; Display Sub Total (Product Sales Amount)
    lea dx, PAY_MSG5 
    mov ah,09h 
    int 21h
    lea dx,SALESMAN_NAME_BUFFER+2 
    mov ah,09H
    int 21h

    mov ah, 09h
    mov dx, offset PAY_MSG1
    int 21h
    mov ax, PROD_SALES_AMOUNT
    call PRINT_NUMBER

    ; Display Product Commission
    mov ah, 09h
    mov dx, offset PAY_MSG2
    int 21h
    mov ax, TOTAL_PRODUCT_COMMISSION
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,TOTAL_PRODUCT_COMMISSION_CENT
    call PRINT_NUMBER

    mov ah, 09h
    mov dx, offset PAY_MSG6
    int 21h
    mov ax, EXTRA_WARRANTY_AMOUNT
    call PRINT_NUMBER

    ; Display Extra Warranty Commission
    mov ah, 09h
    mov dx, offset PAY_MSG3
    int 21h
    mov ax, TOTAL_EXTRA_WARRANTY_COMMISSION
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,TOTAL_EXTRA_WARRANTY_CENT
    call PRINT_NUMBER

    ; Display Total Commission
    mov ah, 09h
    mov dx, offset PAY_MSG4
    int 21h
    mov ax, TOTAL_ALL_COMMISSION
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,TOTAL_ALL_COMMISSION_CENT
    call PRINT_NUMBER

    lea dx,PRESS_ANY
    mov ah,09H
    int 21h
    mov ah,01H
    int 21h
    call CLEAR_SCREEN
    ; End of program
    call PAYSLIPPROC

; ------------------- INVALID_MENU_NUMBER -------------------
INVALID_MENU_NUMBER:
    mov ah, 09h
    mov dx, offset ERRORMSGMENU1
    int 21h
    call COMMENU_DISPLAY

; ------------------- EXIT_PROGRAM -------------------
    RET
MAIN_MENU ENDP

; Display input error message and wait for key press
INPUT_ERROR_CONTINUE PROC
    MOV BL, 04H        ; Red text color on black background
    LEA DX,INPUT_ERROR_CONTINUE_STR ; PRINT PRESS ANY KEY TO CONTINUE
    CALL PRINT_STRING_COLOR
    MOV AH,07H ; NO ECHO INPUT CHARACTER
    INT 21H
    RET
INPUT_ERROR_CONTINUE ENDP

; Print a newline
NEWLINE PROC
    MOV AH,02H
    MOV DL,0AH
    INT 21H
    MOV DL,13
    INT 21H
    RET
NEWLINE ENDP

; Clear the screen
CLEAR_SCREEN PROC
    MOV AX,03H
    INT 10H	
    RET
CLEAR_SCREEN ENDP

; Force lock the program after too many failed login attempts
FORCE_LOCK_PROGRAM PROC
    MOV BL, 04H        ; Red text color on black background
    LEA DX,FORCE_LOCK_SYSTEM_STR
    CALL PRINT_STRING_COLOR
    CALL INPUT_ERROR_CONTINUE
    JMP EXIT_SYSTEM
FORCE_LOCK_PROGRAM ENDP

; Procedure to print a string with specified color
PRINT_STRING_COLOR PROC NEAR
    ; Inputs:
    ; DS:DX -> $-terminated string
    ; BL = attribute (color code)
    ; Output:
    ; The string is printed with the specified attribute
    PUSH AX
    PUSH BX      ; Save BX because we're modifying BL and BH
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    MOV SI, DX  ; SI points to the string

    ; Get current cursor position
    MOV AH, 03h   ; Get cursor position
    MOV BH, 0     ; Display page 0
    INT 10h
    ; Save cursor position in DH (row) and DL (column)
    ; Cursor position is already in DH (row) and DL (column)

PRINT_STRING_COLOR_LOOP:
    LODSB       ; Load byte from [SI] to AL, increment SI
    CMP AL, '$'
    JE PRINT_STRING_COLOR_DONE

    CMP AL, 0Dh ; Check for carriage return
    JE PRINT_STRING_COLOR_CARRIAGE_RETURN
    CMP AL, 0Ah ; Check for line feed
    JE PRINT_STRING_COLOR_LINE_FEED

    ; Print character at current position
    MOV AH, 09h ; BIOS write character and attribute at cursor
    MOV BH, 0   ; Page number 0
    MOV CX, 1   ; Write character once
    INT 10h

    ; Advance cursor position
    INC DL       ; Move to next column
    CMP DL, 80   ; Check if at end of line
    JL SET_CURSOR_POSITION
    ; Move to next line
    MOV DL, 0
    INC DH
    CMP DH, 25
    JL SET_CURSOR_POSITION
    ; Scroll screen up if at the bottom
    MOV AH, 06h  ; Scroll up function
    MOV AL, 1    ; Number of lines to scroll
    MOV BH, 0    ; Attribute for blank line (black)
    MOV CH, 0    ; Upper left row
    MOV CL, 0    ; Upper left column
    MOV DH, 24   ; Lower right row
    MOV DL, 79   ; Lower right column
    INT 10h
    DEC DH       ; Adjust row after scrolling
SET_CURSOR_POSITION:
    ; Set new cursor position
    MOV AH, 02h
    MOV BH, 0
    MOV DH, DH   ; Row
    MOV DL, DL   ; Column
    INT 10h

    JMP PRINT_STRING_COLOR_LOOP

PRINT_STRING_COLOR_CARRIAGE_RETURN:
    MOV DL, 0    ; Reset column to 0
    JMP SET_CURSOR_POSITION

PRINT_STRING_COLOR_LINE_FEED:
    INC DH       ; Move to next row
    CMP DH, 25
    JL SET_CURSOR_POSITION
    ; Scroll screen up if at the bottom
    MOV AH, 06h  ; Scroll up function
    MOV AL, 1    ; Number of lines to scroll
    MOV BH, 0    ; Attribute for blank line (black)
    MOV CH, 0    ; Upper left row
    MOV CL, 0    ; Upper left column
    MOV DH, 24   ; Lower right row
    MOV DL, 79   ; Lower right column
    INT 10h
    DEC DH       ; Adjust row after scrolling
    JMP SET_CURSOR_POSITION

PRINT_STRING_COLOR_DONE:
    POP DI
    POP SI
    POP DX
    POP CX
    POP BX      ; Restore BX
    POP AX
    RET
PRINT_STRING_COLOR ENDP

; Subroutine to scroll screen up by one line
SCROLL_SCREEN_UP PROC NEAR
    MOV AH, 06h  ; Scroll up function
    MOV AL, 1    ; Number of lines to scroll
    MOV BH, 07h  ; Attribute for blank line (white on black)
    MOV CH, 0    ; Upper left row
    MOV CL, 0    ; Upper left column
    MOV DH, 24   ; Lower right row (0-based index)
    MOV DL, 79   ; Lower right column
    INT 10h
    RET
SCROLL_SCREEN_UP ENDP

; ------------------- STRING_TO_NUMBER Subroutine -------------------
; Converts string at DS:SI to number in AX
STRING_TO_NUMBER proc
    xor ax, ax      ; Clear AX
    xor bx, bx      ; Clear BX (will be used as total)
    xor ch,ch
    dec cx
    lea di,MULTIPLY
    add di,cx
    ; Remove leading spaces or control characters
STN_SKIP_SPACES:
    lodsb
    cmp al, ' '
    je STN_SKIP_SPACES
    cmp al, 0Dh  ; Carriage return
    je STN_DONE
    cmp al, 0Ah  ; Line feed
    je STN_DONE
    dec si       ; Adjust SI back to start of the digit
STN_LOOP:
    lodsb           ; Load byte from [SI] into AL
    cmp al, 13      ; Carriage return?
    je STN_DONE
    cmp al, 10      ; Line feed?
    je STN_DONE
    cmp al, '0'
    jb STN_INVALID
    cmp al, '9'
    ja STN_INVALID
    sub al, '0'     ; Convert ASCII to digit
    mov bl,[di]
    mul bl          ; DX:AX = AX * 10
    add TEMPNUM, AX      ; AX = AX + previous total
    dec di
    jmp STN_LOOP

STN_INVALID:
    ; Handle invalid input (set AX = 0)
    xor ax, ax
    ret

STN_DONE:
    mov ax, bx      ; Move total to AX
    ret
STRING_TO_NUMBER endp

; ------------------- PRINT_NUMBER Subroutine -------------------
; Prints the number in AX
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

PAYSLIPPROC proc  
; Display header
    LEA DX, PAYSLIP_HEADER
    CALL PRINT_STRING
    CALL PRINT_NEWLINE            ; Print a newline

    LEA DX, PAYSLIP_STATEMENT1
    CALL PRINT_STRING
    LEA DX, SALESMAN_NAME_BUFFER+2
    CALL PRINT_STRING
    CALL PRINT_NEWLINE            ; Print a newline

    ; Display basic salary statement
    LEA DX, PAYSLIP_STATEMENT3
    CALL PRINT_STRING
    MOV AX, basicSalary
    CALL PRINT_NUMBER
    CALL PRINT_NEWLINE            ; Print a newline

    ; Calculate EPF
    MOV AX, basicSalary
    MOV CX, EPF_percentage
    MUL CX                        ; AX = AX * CX (EPF calculation)
    MOV BX, 100                   ; Store 100 in BX for division
    DIV BX                        ; Divide by 100 to get percentage value
    MOV EPF, AX                   ; Store EPF value

    ; Display EPF
    LEA DX, PAYSLIP_STATEMENT5
    CALL PRINT_STRING
    MOV AX, EPF
    CALL PRINT_NUMBER
    CALL PRINT_NEWLINE            ; Print a newline

    ; Calculate total salary after EPF deduction
    MOV AX, basicSalary
    SUB AX, EPF                   ; Total salary after deduction
    MOV totalSalary, AX

    ; Display total salary
    LEA DX, PAYSLIP_STATEMENT7
    CALL PRINT_STRING
    MOV AX, totalSalary
    CALL PRINT_NUMBER
    CALL PRINT_NEWLINE            ; Print a newline

    CALL PRINT_NEWLINE
    LEA DX, PAYSLIP_STATEMENT10
    CALL PRINT_STRING
    mov ax, TOTAL_ALL_COMMISSION
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,TOTAL_ALL_COMMISSION_CENT
    call PRINT_NUMBER
    CALL PRINT_NEWLINE

    mov ax,TOTAL_ALL_COMMISSION
    add totalSalary,ax

    LEA DX, PAYSLIP_STATEMENT12
    CALL PRINT_STRING
    mov ax, totalSalary
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,TOTAL_ALL_COMMISSION_CENT
    call PRINT_NUMBER
    CALL PRINT_NEWLINE

    LEA DX, PRESS_ANY
    CALL PRINT_STRING
    mov ah,01H
    int 21h
    
    call EXIT_PROGRAM
PAYSLIPPROC endp

PRINT_STRING PROC
    MOV AH, 09h
    INT 21h
    RET
PRINT_STRING ENDP

; Routine to print a newline
PRINT_NEWLINE PROC
    LEA DX, NEWLINE2
    CALL PRINT_STRING
    RET
PRINT_NEWLINE ENDP

; Exit the program gracefully
EXIT_PROGRAM PROC
    CALL NEWLINE
    MOV AH,09H
    LEA DX,STR_BYEBYE
    INT 21H
EXIT_PROGRAM ENDP

; Terminate the program
EXIT_SYSTEM:
    MOV AX,4C00H
    INT 21H

END MAIN  ; Added "Login successfully!!!" with green text when successful login
