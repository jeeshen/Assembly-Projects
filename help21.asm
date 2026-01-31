.MODEL SMALL
.STACK 64h

.DATA
    WELCOME_MSG DB 'Electricity Bill Calculator$'
    MENU_MSG        DB 13,10,'MENU:$'
    OPTION1_MSG     DB 13,10,'1. Input Electricity Units$'
    OPTION2_MSG     DB 13,10,'2. Make Payment$'
    OPTION3_MSG     DB 13,10,'3. View Current Bill$'
    OPTION4_MSG     DB 13,10,'4. Exit$'
    ENTER_CHOICE    DB 13,10,'Enter your choice: $'
    UNITS_PROMPT    DB 13,10,'Enter number of electricity units: $'
    RATE_PROMPT     DB 13,10,'Enter cost per unit: $'
    PAYMENT_PROMPT  DB 13,10,'Enter payment amount: $'
    PEOPLE_PROMPT   DB 13,10,'Enter number of people sharing bill: $'
    ERROR_INPUT     DB 13,10,'Invalid input. Please enter numeric value.$'
    TOTAL_BILL_MSG  DB 13,10,'Total Bill (including 6% SST): $'
    REMAINING_MSG   DB 13,10,'Remaining Bill: $'
    EACH_SHARE_MSG  DB 13,10,'Bill per person: $'

    UNITS           DW  0
    UNIT_RATE       DW  0
    TOTAL_BILL      DW  0
    PAYMENT         DW  0
    NUM_PEOPLE      DW  0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    CALL DISPLAY_WELCOME

MENU_LOOP:
    CALL DISPLAY_MENU
    CALL GET_USER_CHOICE

    CMP AL, '1'
    JE INPUT_UNITS
    CMP AL, '2'
    JE MAKE_PAYMENT
    CMP AL, '3'
    JE VIEW_BILL
    CMP AL, '4'
    JE EXIT_PROGRAM
    
    JMP MENU_LOOP

INPUT_UNITS:
    CALL INPUT_ELECTRICITY_UNITS
    JMP MENU_LOOP

MAKE_PAYMENT:
    CALL PROCESS_PAYMENT
    JMP MENU_LOOP

VIEW_BILL:
    CALL DISPLAY_CURRENT_BILL
    JMP MENU_LOOP

EXIT_PROGRAM:
    MOV AH, 4Ch
    INT 21h

MAIN ENDP

DISPLAY_WELCOME PROC
    MOV AH, 09h
    LEA DX, WELCOME_MSG
    INT 21h
    RET
DISPLAY_WELCOME ENDP

DISPLAY_MENU PROC
    MOV AH, 09h
    LEA DX, MENU_MSG
    INT 21h

    LEA DX, OPTION1_MSG
    INT 21h
    LEA DX, OPTION2_MSG
    INT 21h
    LEA DX, OPTION3_MSG
    INT 21h
    LEA DX, OPTION4_MSG
    INT 21h
    LEA DX, ENTER_CHOICE
    INT 21h
    RET
DISPLAY_MENU ENDP

GET_USER_CHOICE PROC
    MOV AH, 01h
    INT 21h
    RET
GET_USER_CHOICE ENDP

INPUT_ELECTRICITY_UNITS PROC
    MOV AH, 09h
    LEA DX, UNITS_PROMPT
    INT 21h

    CALL READ_NUMERIC_INPUT
    MOV UNITS, AX

    MOV AH, 09h
    LEA DX, RATE_PROMPT
    INT 21h

    CALL READ_NUMERIC_INPUT
    MOV UNIT_RATE, AX

    ; Calculate Total Bill (including 6% SST)
    ; Total = Units * Rate * 1.06

    MOV AX, UNITS       ; Units in AX
    MUL UNIT_RATE      ; Units * Rate in DX:AX

    ; --- Multiply by 106 ---
    PUSH AX             ; Save the low word of Units * Rate
    MOV AX, DX           ; Move the high word of Units * Rate to AX
    MOV BX, 106         ; Prepare to multiply by 106
    MUL BX             ; Multiply the high word by 106
    MOV CX, AX             ; Store the low word of this result in CX
    MOV BP, DX             ; Store the high word of this result in BP
    POP AX             ; Retrieve the low word of Units * Rate
    MUL BX             ; Multiply the low word by 106
    ADD CX, AX             ; Add the low word result to CX
    ADD BP, DX             ; Add the high word result to BP with carry

    ; --- Divide by 100 ---
    MOV AX, CX             ; Move the low word to AX for division
    MOV DX, BP             ; Move the high word to DX for division
    MOV BX, 100
    DIV BX             ; Divide by 100

    ; The result (quotient) is now in AX
    MOV TOTAL_BILL, AX ; Store the final result in TOTAL_BILL

    RET
INPUT_ELECTRICITY_UNITS ENDP

PROCESS_PAYMENT PROC
    MOV AH, 09h
    LEA DX, PAYMENT_PROMPT
    INT 21h

    CALL READ_NUMERIC_INPUT
    MOV PAYMENT, AX

    MOV AX, TOTAL_BILL
    SUB AX, PAYMENT
    MOV TOTAL_BILL, AX

    RET
PROCESS_PAYMENT ENDP

DISPLAY_CURRENT_BILL PROC
    MOV AH, 09h
    LEA DX, TOTAL_BILL_MSG
    INT 21h

    ; Check if the TOTAL_BILL is negative
    CMP TOTAL_BILL, 0
    JNS DISPLAY_TOTAL_BILL ; Jump if not negative

    ; Negate the TOTAL_BILL to make it positive for display
    NEG TOTAL_BILL

DISPLAY_TOTAL_BILL:
    MOV AX, TOTAL_BILL
    CALL DISPLAY_NUMBER

    MOV AH, 09h
    LEA DX, PEOPLE_PROMPT
    INT 21h

    CALL READ_NUMERIC_INPUT
    MOV NUM_PEOPLE, AX

    CMP AX, 0
    JE SKIP_DIVISION

    MOV AX, TOTAL_BILL
    CWD
    DIV NUM_PEOPLE

    MOV AH, 09h
    LEA DX, EACH_SHARE_MSG
    INT 21h

    CALL DISPLAY_NUMBER
    JMP END_DISPLAY_BILL

SKIP_DIVISION:
END_DISPLAY_BILL:
    RET
DISPLAY_CURRENT_BILL ENDP

; *** READ_NUMERIC_INPUT ***
; Reads a sequence of ASCII digits, converts to a number, and returns the result in AX.
READ_NUMERIC_INPUT PROC
    XOR CX, CX       ; CX will accumulate the numeric value
    XOR AX, AX       ; AX will hold the final result (returned to the caller)

READ_DIGIT:
    ; Read an ASCII character
    MOV AH, 01h
    INT 21h

    ; Check for Enter key (ASCII 13 is Carriage Return)
    CMP AL, 13
    JE DONE_INPUT

    ; Validate numeric input (ASCII '0' is 48, '9' is 57)
    CMP AL, '0'
    JB INVALID_INPUT
    CMP AL, '9'
    JA INVALID_INPUT

    ; Convert ASCII character to numeric value:
    ; Explicitly subtract 30h (ASCII '0')
    SUB AL, 30h
    PUSH AX       ; Save the digit on the stack

    ; Multiply previous result by 10 (for building the number)
    MOV AX, CX    ; Move current number to AX
    MOV BX, 10
    MUL BX       ; AX * 10 (result in DX:AX - but we only care about AX)
    MOV CX, AX    ; Update the current number

    ; Add new digit
    POP AX       ; Retrieve the digit from the stack
    ADD CX, AX    ; Add to the current number

    JMP READ_DIGIT ; Read the next digit

INVALID_INPUT:
    ; Display Error Message (ASCII string)
    MOV AH, 09h
    LEA DX, ERROR_INPUT
    INT 21h
    JMP READ_NUMERIC_INPUT

DONE_INPUT:
    ; Return numeric value in AX
    MOV AX, CX
    RET
READ_NUMERIC_INPUT ENDP

; *** DISPLAY_NUMBER ***
; Converts a number in AX to a sequence of ASCII digits and displays them.
DISPLAY_NUMBER PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    XOR CX, CX       
    MOV BX, 10      
CONVERT_LOOP:
    XOR DX, DX       ; Clear DX for division
    DIV BX          ; Divide AX by 10 (quotient in AX, remainder in DX)

    ADD DL, 30h
    PUSH DX       ; Push the ASCII digit onto the stack
    INC CX       ; Increment digit count

    TEST AX, AX    ; Check if the quotient is zero
    JNZ CONVERT_LOOP ; Continue if not zero

DISPLAY_LOOP:
    POP DX       ; Get the ASCII digit from the stack
    MOV AH, 02h    ; Display character function
    INT 21h       ; Display the character
    LOOP DISPLAY_LOOP ; Loop until all digits are displayed

    POP DX
    POP CX
    POP BX
    POP AX

    RET
DISPLAY_NUMBER ENDP

END MAIN