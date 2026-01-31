.model small
.stack 100h

.data

; ------------------- Data Definitions -------------------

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
PAY_MSG1         DB 10,13,"Sub Total: RM $"
PAY_MSG2         DB 10,13,"Product Commission (5%): RM $"
PAY_MSG3         DB 10,13,"Extra Warranty Commission (10%): RM $"
PAY_MSG4         DB 10,13,"Total Commission: RM $"

PAY_ERROR        DB 10,13,"Invalid Input, Please Try Again! $"

; Buffers for Input
; For DOS function 0Ah, buffer format:
; Offset 0: Max length (BYTE)
; Offset 1: Actual length of input (BYTE)
; Offset 2 onwards: Buffer for characters

SALESMAN_NAME_BUFFER DB 50,0,50 DUP(?)

PROD_SALES_BUFFER DB 10,0,10 DUP(?)

EXTRA_WARRANTY_BUFFER DB 10,0,10 DUP(?)

; Variables to hold numeric values
PROD_SALES_AMOUNT                DW 0
EXTRA_WARRANTY_AMOUNT            DW 0
TOTAL_PRODUCT_COMMISSION         DW 0
TOTAL_PRODUCT_COMMISSION_CENT    DW 0 
TOTAL_EXTRA_WARRANTY_COMMISSION  DW 0
TOTAL_EXTRA_WARRANTY_COMMISSION_CENT DW 0
TOTAL_ALL_COMMISSION             DW 0
TOTAL_ALL_COMMISSION_CENT        DW 0

; Constants
PER_PROD_COMMISSION          EQU 5     ; 5%
PER_EXTRA_WARRANTY_COMMISSION EQU 10   ; 10%

; Temporary storage
TEMP    DB ?
TEMPNUM DW ?
MULTIPLY DB 1,10,100
.code
assume cs:@Code, ds:@Data

main proc
    ; Set up data segment
    mov ax, @data
    mov ds, ax

; ------------------- SALESMAN_NAME -------------------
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
    mov TOTAL_EXTRA_WARRANTY_COMMISSION_CENT, dx

    ; Calculate total commission
    mov ax, TOTAL_PRODUCT_COMMISSION
    add ax, TOTAL_EXTRA_WARRANTY_COMMISSION
    mov TOTAL_ALL_COMMISSION, ax

    mov ax,TOTAL_PRODUCT_COMMISSION_CENT
    add ax,TOTAL_EXTRA_WARRANTY_COMMISSION_CENT
    mov TOTAL_ALL_COMMISSION_CENT, ax

    ; Display results
    ; Display Sub Total (Product Sales Amount)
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

    ; Display Extra Warranty Commission
    mov ah, 09h
    mov dx, offset PAY_MSG3
    int 21h
    mov ax, TOTAL_EXTRA_WARRANTY_COMMISSION
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,TOTAL_EXTRA_WARRANTY_COMMISSION_CENT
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

    ; End of program
    jmp EXIT_PROGRAM

; ------------------- INVALID_MENU_NUMBER -------------------
INVALID_MENU_NUMBER:
    mov ah, 09h
    mov dx, offset ERRORMSGMENU1
    int 21h
    call COMMENU_DISPLAY

; ------------------- EXIT_PROGRAM -------------------
EXIT_PROGRAM:
    mov ah, 4Ch
    int 21h
main endp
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
end main




