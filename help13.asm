TITLE TICKET_BOOKING_SYSTEM

.MODEL SMALL
.STACK 100H

.DATA

    INTRO DB 10,13,"------------------LOGIN------------------"
          DB 10,13,"|                                        |"
          DB 10,13,"|        PLEASE CHOOSE YOUR OPTION:      |"
          DB 10,13,"|                                        |"
          DB 10,13,"|              1. LOGIN                  |"
          DB 10,13,"|              2. GUEST                  |"
          DB 10,13,"|              3. EXIT                   |"
          DB 10,13,"|                                        |"
          DB 10,13,"------------------------------------------$"

PROMPT DB "Enter Your Choice: $"
PROMPT_USER DB 'ENTER USERNAME: $'
PROMPT_PASS DB 13, 10, 'ENTER PASSWORD: $'
loginSucMsg DB 10,13, 'LOGIN SUCCESSFUL. $'
failMsg DB 13, 10, 'LOGIN FAILED. TRY AGAIN $'
invalidMsg DB 10,13,"Invalid Choice, only 1-3,Please Try Again! $"

BUFFER DB 30, ?, 30 DUP(0)
NEW_LINE DB 13, 10, '$'

USERNAME DB 'LEECHEEKEONG'
PASSWORD DB 'LCK1234'


; New data for ticket booking system
WLC DB 10,13,"---------------TICKET BOOKING SYSTEM-------------"
    DB 10,13,"|  WELCOME TO TVG CINEMA TICKET BOOKING SYSTEM! |"
    DB 10,13,"|      BOOK YOUR MOVIE TICKETS WITH EASE        |"
    DB 10,13,"-------------------------------------------------$"

mainMenu DB 10,13,  "+------------------MENU---------------------+"
         DB 10,13,  "|     PLEASE CHOOSE YOUR OPTION:            |"
         DB 10,13,  "|          1. SELECT SEATS AND BOOK         |"
         DB 10,13,  "|          2. CANCEL BOOKING                |"
         DB 10,13,  "|          3. EXIT                          |"
         DB 10,13,  "|          4. LOGOUT                        |"
         DB 10,13,  "+-------------------------------------------+$"

USER_IN DB "ENTER YOUR SELECTION>>$"
USER_CHOICE DB ?
INVALID_IN DB "ONLY OPTIONS 1-4 ARE ALLOWED! $"

; Seat selection and booking data
SEAT_PROMPT DB "Enter seat number to select (1-100, 0 to finish): $"
SEAT_INVALID DB "Invalid seat number. Please try again.$"
BOOKING_CONFIRMATION DB "Booking confirmed for selected seats.$"

; Ticket cancellation and refund data
CANCEL_PROMPT DB "Enter booking ID to cancel: $"
CANCEL_CONFIRMATION DB "Booking cancelled. Refund processed.$"
CANCEL_INVALID DB "Invalid booking ID or outside cancellation window.$"


; Pricing data
TICKET_PRICE DW 10 ; Assume $10 per ticket
TOTAL_AMOUNT DW 0
REFUND_AMOUNT DW 0

; Additional data for seat selection and booking
SEAT_ROW DB 10,13, "Enter row (A-J): $"
SEAT_COL DB 10,13, "Enter column (1-10): $"
SEAT_SELECTED DB "Seat selected: $"
SEAT_UNAVAILABLEMSG DB "Seat unavailable. Please choose another.$"
BOOKING_ID DW 0
BOOKING_ID_MSG DB "Your booking ID is: $"

; Seat map (10x10 for simplicity)
SEAT_MAP DB 100 DUP(0) ; 0 for available, 1 for booked

; Cancellation data
CANCEL_FEE_PERCENTAGE DB 10 ; 10% cancellation fee

; Additional messages
PAYMENT_PROMPT DB "Enter payment amount: $"
INSUFFICIENT_PAYMENT DB "Insufficient payment. Please try again.$"
CHANGE_MSG DB "Your change is: $"

; Other variables and messages

; Additional data for seat selection and booking
SEAT_STATUS DB 100 DUP(0) ; 0 for available, 1 for booked
SELECTED_SEATS DB 100 DUP(0) ; To store user's selected seats
NUM_SELECTED DW 0
MAX_SEATS EQU 5 ; Maximum number of seats that can be booked at once

SEAT_MAP_HEADER DB 10,13,"     1 2 3 4 5 6 7 8 9 10$"
SEAT_MAP_ROW DB 10,13,"Row $"

SELECT_PROMPT DB 10,13,"Enter row and column (e.g., 3 5) or 0 0 to finish: $"
MAX_SEATS_MSG DB 10,13,"Maximum number of seats (5) reached. Proceeding to booking.$"

; Booking confirmation
BOOKING_SUMMARY DB 10,13,"Booking Summary:$"
SEATS_BOOKED DB 10,13,"Seats booked: $"
TOTAL_PRICE DB 10,13,"Total price: $"
CONFIRM_BOOKINGMSG DB 10,13,"Confirm booking? (Y/N): $"

; Cancellation and refund
CANCELLATION_WINDOW DW 24 ; Cancellation window in hours
CANCELLATION_FEE_PERCENTAGE DB 10 ; 10% cancellation fee
REFUND_MSG DB 10,13,"Refund amount: $"

;............................................................................

.CODE
MAIN PROC
    ; Main procedure code here
    ; Include login, menu navigation, and calls to booking and cancellation procedures
    
MAIN ENDP


DISPLAY_SEAT_MAP PROC
    ; Procedure to display the interactive seat map
    MOV AH, 9
    LEA DX, SEAT_MAP_HEADER
    INT 21H
    
    MOV CX, 10 ; 10 rows
    MOV BL, '1' ; Starting row number
    
ROW_LOOP:
    PUSH CX
    
    MOV AH, 9
    LEA DX, SEAT_MAP_ROW
    INT 21H
    
    MOV AH, 2
    MOV DL, BL
    INT 21H
    
    MOV AH, 2
    MOV DL, ' '
    INT 21H
    
    MOV CX, 10 ; 10 columns
COLUMN_LOOP:
    MOV SI, CX
    ADD SI, 10
    SUB SI, [BP] ; Calculate seat index
    
    MOV AL, SEAT_STATUS[SI]
    CMP AL, 0
    JE AVAILABLE_SEAT
    
    MOV AH, 2
    MOV DL, 'X' ; Booked seat
    JMP PRINT_SEAT
    
AVAILABLE_SEAT:
    MOV AH, 2
    MOV DL, 'O' ; Available seat
    
PRINT_SEAT:
    INT 21H
    MOV AH, 2
    MOV DL, ' '
    INT 21H
    
    LOOP COLUMN_LOOP
    
    MOV AH, 2
    MOV DL, 10
    INT 21H
    MOV DL, 13
    INT 21H
    
    INC BL ; Next row number
    POP CX
    LOOP ROW_LOOP
    
    RET
DISPLAY_SEAT_MAP ENDP



SELECT_SEATS PROC
    ; Procedure to handle seat selection and booking
    CALL DISPLAY_SEAT_MAP
    
    MOV NUM_SELECTED, 0
SELECT_LOOP:
    MOV AH, 9
    LEA DX, SELECT_PROMPT
    INT 21H
    
    ; Read row
    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV SEAT_ROW, AL
    
    MOV AH, 1
    INT 21H ; Read space
    
    ; Read column
    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV SEAT_COL, AL
    
    ; Check if selection is finished
    CMP SEAT_ROW, 0
    JE SELECTION_DONE
    CMP SEAT_COL, 0
    JE SELECTION_DONE
    
    ; Calculate seat index
    MOV AL, SEAT_ROW
    DEC AL
    MOV BL, 10
    MUL BL
    ADD AL, SEAT_COL
    DEC AL
    MOV SI, AX
    
    ; Check if seat is available
    CMP SEAT_STATUS[SI], 0
    JNE SEAT_UNAVAILABLE
    
    ; Mark seat as selected
    MOV SEAT_STATUS[SI], 1
    MOV SELECTED_SEATS[SI], 1
    INC NUM_SELECTED
    
    ; Check if max seats reached
    CMP NUM_SELECTED, MAX_SEATS
    JE MAX_SEATS_REACHED
    
    JMP SELECT_LOOP
    
SEAT_UNAVAILABLE:
    MOV AH, 9
    LEA DX, SEAT_INVALID
    INT 21H
    JMP SELECT_LOOP
    
MAX_SEATS_REACHED:
    MOV AH, 9
    LEA DX, MAX_SEATS_MSG
    INT 21H
    
SELECTION_DONE:
    ; Calculate total price
    MOV AX, NUM_SELECTED
    MUL TICKET_PRICE
    MOV TOTAL_AMOUNT, AX
    
    ; Display booking summary
    CALL DISPLAY_BOOKING_SUMMARY
    
    ; Confirm booking
    MOV AH, 9
    LEA DX, CONFIRM_BOOKING
    INT 21H
    
    MOV AH, 1
    INT 21H
    
    CMP AL, 'Y'
    JE CONFIRM_BOOKING
    CMP AL, 'y'
    JE CONFIRM_BOOKING
    
    ; Cancel booking if not confirmed
    CALL CANCEL_SELECTION
    RET
    
CONFIRM_BOOKING:
    MOV AH, 9
    LEA DX, BOOKING_CONFIRMATION
    INT 21H
    RET
SELECT_SEATS ENDP


DISPLAY_BOOKING_SUMMARY PROC
    ; Procedure to display booking summary
    MOV AH, 9
    LEA DX, BOOKING_SUMMARY
    INT 21H
    
    LEA DX, SEATS_BOOKED
    INT 21H
    
    ; Display selected seats
    MOV CX, 100
    MOV SI, 0
SEAT_LOOP:
    CMP SELECTED_SEATS[SI], 1
    JNE NEXT_SEAT
    
    MOV AX, SI
    DIV BYTE PTR [SEAT_COL]
    ADD AL, '1'
    ADD AH, '1'
    
    MOV DL, AL
    MOV AH, 2
    INT 21H
    
    MOV DL, AH
    INT 21H
    
    MOV DL, ' '
    INT 21H
    
NEXT_SEAT:
    INC SI
    LOOP SEAT_LOOP
    
    MOV AH, 9
    LEA DX, TOTAL_PRICE
    INT 21H
    
    MOV AX, TOTAL_AMOUNT
    CALL DISPLAY_NUMBER
    
    RET
DISPLAY_BOOKING_SUMMARY ENDP



CANCEL_BOOKING PROC
    ; Procedure to handle booking cancellation and refund
    MOV AH, 9
    LEA DX, CANCEL_PROMPT
    INT 21H
    
    ; Read booking ID (simplified for this example)
    MOV AH, 1
    INT 21H
    CMP AL, '0'
    JE CANCELLATION_NOT_ALLOWED
    
    ; Calculate refund amount
    MOV AX, TOTAL_AMOUNT
    MUL CANCELLATION_FEE_PERCENTAGE
    MOV BX, 100
    DIV BX
    MOV BX, AX ; BX now holds the cancellation fee
    
    MOV AX, TOTAL_AMOUNT
    SUB AX, BX
    MOV REFUND_AMOUNT, AX
    
    ; Display refund amount
    MOV AH, 9
    LEA DX, REFUND_MSG
    INT 21H
    
    MOV AX, REFUND_AMOUNT
    CALL DISPLAY_NUMBER
    
    ; Update seat availability
    MOV CX, 100
    MOV SI, 0
UPDATE_SEATS:
    CMP SELECTED_SEATS[SI], 1
    JNE NEXT_UPDATE
    MOV SEAT_STATUS[SI], 0
    MOV SELECTED_SEATS[SI], 0

NEXT_UPDATE:
    INC SI
    LOOP UPDATE_SEATS
    
    MOV AH, 9
    LEA DX, CANCEL_CONFIRMATION
    INT 21H
    RET
    
CANCELLATION_NOT_ALLOWED:
    MOV AH, 9
    LEA DX, CANCEL_INVALID
    INT 21H
    RET

CANCEL_BOOKING ENDP



DISPLAY_NUMBER PROC
    ; Procedure to display a number in AX
    ; ... (implementation details omitted for brevity)
DISPLAY_NUMBER ENDP



CANCEL_SELECTION PROC
    ; Procedure to cancel the current seat selection
    MOV CX, 100
    MOV SI, 0
CANCEL_LOOP:
    CMP SELECTED_SEATS[SI], 1
    JNE NEXT_CANCEL
    MOV SEAT_STATUS[SI], 0
    MOV SELECTED_SEATS[SI], 0
NEXT_CANCEL:
    INC SI
    LOOP CANCEL_LOOP
    
    MOV NUM_SELECTED, 0
    MOV TOTAL_AMOUNT, 0
    RET
CANCEL_SELECTION ENDP

; 






END MAIN