

.MODEL	SMALL							; declare the memory model used (SMALL)
.STACK	64							; declare STACK segment
.DATA								; declare DATA segment
	; Header DATA segment 
	; -------------------------------------------------------------------------------------------------------------
	HEADER0	DB	10 , 13 , "|                                                        | $" 
	HEADER1	DB	10 , 13 , "|========================================================| $" 
	HEADER2	DB	10 , 13 , "|                 MOVIE TICKETING SYSTEM                 | $" 
	HEADER3	DB 	10 , 13 , "|                        MAIN MENU                       | $"
	HEADER4	DB	10 , 13 , "|                                                        | $"
	HEADER5	DB	10 , 13 , "|========================================================| $"
	HEADER6	DB	10 , 13 , "|   [1]   LOGIN                                          | $"
	HEADER7	DB	10 , 13 , "|   [2]   EXIT                                           | $"
	HEADER8	DB	10 , 13 , "|========================================================| $"



    ; Header ADMIN MENU segment 
	; -------------------------------------------------------------------------------------------------------------
	ADMINMENU0	DB	10 , 13 , "                                                             $" 
	ADMINMENU1	DB	10 , 13 , "|==========================================================| $" 
	ADMINMENU2	DB	10 , 13 , "|                 MOVIE TICKETING SYSTEM                   | $" 
	ADMINMENU3	DB 	10 , 13 , "|                       ADMIN MENU                         | $"
	ADMINMENU4	DB	10 , 13 , "|                                                          | $"
	ADMINMENU5	DB	10 , 13 , "|==========================================================| $"
	ADMINMENU6	DB	10 , 13 , "|   [1]   REGISTER                                         | $"
	ADMINMENU7	DB	10 , 13 , "|   [2]   LOGOUT                                           | $"
	ADMINMENU8	DB	10 , 13 , "|                                                          | $"
	ADMINMENU9	DB	10 , 13 , "|==========================================================| $"

    ADMINMENU10 DB '|==========================================================|', 0Dh, 0Ah
               DB '|                 MOVIE TICKETING SYSTEM                   |', 0Dh, 0Ah
               DB '|                       ADMIN MENU                         |', 0Dh, 0Ah
               DB '|                                                          |', 0Dh, 0Ah
               DB '|==========================================================|', 0Dh, 0Ah
               DB '|   [1]   REGISTER                                         |', 0Dh, 0Ah
               DB '|   [2]   LOGOUT                                           |', 0Dh, 0Ah
               DB '|==========================================================|', 0Dh, 0Ah
               DB '$'


    ; Header REGISTER MENU segment 
	; -------------------------------------------------------------------------------------------------------------
	REGISTERMENU1	DB	10 , 13 , "|====================================================================| $", 0 
	REGISTERMENU2	DB 	10 , 13 , "|                         ADMIN MENU                                 | $", 0
	REGISTERMENU33	DB	10 , 13 , "|                                                                    | $", 0
	REGISTERMENU3	DB	10 , 13 , "|                   MOVIE TICKETING SYSTEM                           | $", 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	REGISTERMENU4	DB	10 , 13 , "|                       STAFF REGISTER                               | $", 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	REGISTERMENU5	DB	10 , 13 , "|                                                                    | $", 0
	REGISTERMENU6	DB	10 , 13 , "|====================================================================| $", 0
	REGISTERMENU7	DB	10 , 13 , "|   USERNAME                                                         | $", 0
	REGISTERMENU8	DB	10 , 13 , "|   (LENGTH 10, COMBINATION OF ALPHABETS AND INTEGERS)               | $", 0
	REGISTERMENU9	DB	10 , 13 , "|                                                                    | $", 0
	REGISTERMENU10	DB	10 , 13 , "|   PASSWORD                                                         | $", 0
	REGISTERMENU11	DB	10 , 13 , "|   (LENGTH 10, ALPHABETS, INTEGERS, SPECIAL CHARACTERS)             | $", 0
	REGISTERMENU13	DB	10 , 13 , "|                                                                    | $", 0
	REGISTERMENU14	DB	10 , 13 , "|                                                                    | $", 0
	REGISTERMENU15	DB	10 , 13 , "|                                                                    | $", 0
	REGISTERMENU12	DB	10 , 13 , "|====================================================================| $", 0  
	REGISTERMENU16	DB	10 , 13 , "|                       STAFF REGISTER                               | $", 0
  

	; Login module DATA segment 
	; -------------------------------------------------------------------------------------------------------------
	
	USER_ID0	DB	10 , 13 , "                                        $"
    USER_ID	    DB	10,13,"Please enter ADMIN ID: $"
    USER_ID1	DB	10 , 13 , "                                        $"
	PASSWORD_PROMPT	DB	10,13,"Please enter PASSWORD: $"
	INVALID	DB	10,13,"Invalid ADMIN ID !!! $"
    VALID0	DB	10 , 13 , "                                        $"
	VALID   DB	10 , 13, "Login Successful ! $"
    VALID1	DB	10 , 13 , "                                        $"
    
	USER_PROMPT	    DB	10 , 13 , "Please choose an option: $", 0
	USER_PROMPT1	DB	10 , 13 , "Please choose an option: $", 0

	usernameErrorMsg0	DB	10 , 13 , "|                                                          | $"
    usernameErrorMsg    DB	10 , 13 , 'Error: Username must be 10 char and contain alphabet and integer.  $'
	usernameErrorMsg2	DB	10 , 13 , "|                                                          | $"
    passwordErrorMsg DB 'Error: Password must be 10 char with alphabet,integer or specialchar.$'

    ;input buffer
    bufferUsername      DB 15          ; Maximum size of input buffer
    bufferUsernameLen   DB ?            ; Actual length of input will be stored here
    userInput           DB 15 DUP('$') ; Buffer for user input, with '$' as end of string

    bufferPassword      DB 15          ; Maximum size of input buffer
    bufferPasswordLen   DB ?            ; Actual length of input will be stored here
    passwordInput       DB 15 DUP('$') ; Buffer for password input

    bufferNewUsername      DB 15          ; Maximum size of input buffer
    bufferNewUsernameLen   DB ?            ; Actual length of input will be stored here
    userNewInput           DB 15 DUP('$') ; Buffer for user input, with '$' as end of string

    bufferNewPassword      DB 15          ; Maximum size of input buffer
    bufferNewPasswordLen   DB ?            ; Actual length of input will be stored here
    passwordNewInput       DB 15 DUP('$') ; Buffer for password input

    newLine     DB 0Dh, 0Ah, '$' ; Carriage return and line feed
    matchMsg    DB 'Username matched!', 0Dh, 0Ah, '$'
    noMatchMsg  DB 'Username did not match!', 0Dh, 0Ah, '$'
    passwordMatchMsg DB 'Password matched!', 0Dh, 0Ah, '$'
    passwordNoMatchMsg DB 'Password did not match!', 0Dh, 0Ah, '$'
    savedMsgUser DB 'Username Saved: $'
    debugMsgUsernameEnd DB 'End of Username List $'
    debugMsgPasswordEnd DB 'End of Password List $'
    savedMsgPassword DB 'Password Saved: $'

	WELCOME_MSG0	DB	10 , 13 , "|                                                          | $"
	WELCOME_MSG     DB	10 , 13 ,    "Welcome, $"
    WELCOME_MSG1	DB	10 , 13 , "|                                                          | $"
    
    LOGOUT_MSG DB 'Thanks you and have a nice day!! $'
    usernameIndex DB ?                ; Variable to store the matched username index
    passwordIndex DB ?                ; Variable to store the matched password index
    regFailureMsg DB 'Registration failed. User might already exist!$'


; DATA segment 
	; -------------------------------------------------------------------------------------------------------------
	INVALID_USER_PROMPT		DB	10,13,"Invalid option !!! $"
	FULL_MSG DB 20 DUP('$') ; Buffer for the full welcome message

  ; Registration module DATA segment
    REG_ID_PROMPT DB 10, 13, "Enter new ADMIN ID: $"
    REG_PASS_PROMPT DB 10, 13, "Enter new PASSWORD: $"
    REG_FAIL DB 10, 13, "Error: Registration failed! $"


; ------------- DATA SEGMENT ---------------

.DATA
    REG_SUCCESS DB 10, 13, "Registration successful!$", 0

    charInput DB ?         ; Storage for single character input


    usernameList    DB 'Samsam7181', 0, 'Annabelle1', 0, '$'
	CLEAR_BUFFER1	DB	10 , 13 , "                                                                   $"  
	CLEAR_BUFFER2	DB	10 , 13 , "                                                                   $"  
	CLEAR_BUFFER3	DB	10 , 13 , "                                                                   $"  
	CLEAR_BUFFER4	DB	10 , 13 , "                                                                   $"
	CLEAR_BUFFER5	DB	10 , 13 , "                                                                   $"
	CLEAR_BUFFER6	DB	10 , 13 , "                                                                   $"
	CLEAR_BUFFER7	DB	10 , 13 , "                                                                   $"
	CLEAR_BUFFER8	DB	10 , 13 , "                                                                   $"
	CLEAR_BUFFER9	DB	10 , 13 , "                                                                   $"
	CLEAR_BUFFER10	DB	10 , 13 , "                                                                   $"
    passwordList    DB 'sam240235_+', 0, '14anna5678@', 0, '$'


; -----------  Code Start  -------------

.CODE						; declare CODE segment

	MAIN	PROC	FAR			; MAIN procedure starts here

	MOV	AX , @DATA			; initialise DS register
	MOV	DS , AX		

;-----------------------------------------DISPLAY HEADER (MAIN MENU)----------------------------------------------	
HOME:
    ; Initialize username index to 0
    MOV usernameIndex, 0
    MOV passwordIndex, 0
    Call ClearCharInputBuffer
    Call ClearScreen

    ; Add a newline after displaying the input
    MOV AH, 09h
    LEA DX, newLine
    INT 21h                   ; Move to the next line; Add a newline after displaying the input
    ; MOV AH, 09h
    ; LEA DX, newLine
    ; INT 21h                   ; Move to the next line

	MOV	AH , 09H
	LEA	DX , HEADER1			;display HEADER1
	INT	21H
	
	LEA	DX , HEADER2			;display HEADER2
	INT	21H

	LEA	DX , HEADER3			;display HEADER3
	INT	21H	

	LEA	DX , HEADER4			;display HEADER4
	INT	21H

	LEA	DX , HEADER5			;display HEADER5
	INT	21H	

	LEA	DX , HEADER6			;display HEADER6
	INT	21H

	LEA	DX , HEADER7			;display HEADER7
	INT	21H

	LEA	DX , HEADER8			;display HEADER8
	INT	21H

	MOV	AH , 02H
	MOV	DL , 0DH
	INT	21H					
	MOV	DL , 0AH
	INT	21H


; ---------------------------------------PROMPT USER----------------------------------------------
	MOV	AH , 09H
    LEA	DX , USER_PROMPT			; Display "Please choose an option"
	INT	21H

	; Get user input (option)
	MOV	AH , 01H				; Function to receive a single character input
	INT	21H					; Get the input from the user

; ----------------------------------PROCESS USER INPUT------------------------------------------
    CMP AL, '1'                ; Compare AL with '1' (for Login option)
    JNE CHECK_EXIT             ; If not '1', check for Exit option
    JMP LOGIN                  ; If equal to '1', jump to LOGIN

CHECK_EXIT:
    CMP AL, '2'                ; Compare AL with '2' (for Exit option)
    JNE INVALID_AND_EXIT        ; If not '2', jump to Invalid Option and exit
    JMP EXIT                   ; If equal to '2', jump to EXIT

INVALID_AND_EXIT:
    LEA DX, INVALID_USER_PROMPT            ; Display "Invalid option" message
    MOV AH, 09H
    INT 21H
    JMP HOME                   ; Exit the program





; -----------------------------------LOGIN SECTION---------------------------------------------

LOGIN:    
    MOV AH, 09H            ; Ask for User ID
    LEA DX, USER_ID
    INT 21H

    ; Input a string from the user
    MOV AH, 0Ah              ; DOS input function
    LEA DX, bufferUsername   ; Point DX to the buffer
    INT 21h                  ; Call DOS interrupt

    ; Get the length of the user input
    MOV AL, [bufferUsername+1]           ; The actual length of user input from buffer

    ; Add a newline after displaying the input
    MOV AH, 09h
    LEA DX, newLine
    INT 21h                   ; Move to the next line

    ; Copy user input from buffer to userInput, ignoring newline/carriage return
    LEA SI, bufferUsername+2             ; Point SI to the start of the actual input data
    Call ClearUsernameBuffer
    LEA DI, userInput            ; Point DI to userInput string
    MOV CL, AL                   ; Load the length into CL
                        
StripCarriageReturn:             
    MOV AL, [SI]                 ; Load the character from buffer
    CMP AL, 0Dh                  ; Compare if it's carriage return (Enter key)
    JE SkipChar                  ; If it is, skip the character
    CMP AL, 0Ah                  ; Compare if it's line feed
    JE SkipChar                  ; If it is, skip the character
    MOVSB                        ; Copy byte from SI to DI (userInput)
SkipChar:              
    DEC CL                       ; Decrease length counter
    JNZ StripCarriageReturn      ; Continue until all characters are processed
                     
    ; Terminate the input with a null character for comparison
    MOV BYTE PTR [DI], 0

    ; Now compare the input with the list of predefined usernames
    LEA SI, userInput            ; SI points to the userInput
    LEA DI, usernameList         ; DI points to the username list
    MOV CL, 0                    ; Initialize CL to store index

CompareNextUsername:
    CALL CompareStrings          ; Compare current username with input
    JC MatchFound                ; If match is found, jump to success message

    ; Move to the next username in the list (skip over the null terminator)
NextUsername:
    MOV AL, [DI]
    CMP AL, '$'                  ; Check for end of username list
    JE EndOfList                 ; If end of list, no match found
    INC DI                       ; Move to the next username
    CMP AL, 0                    ; Check if it's the end of the current username
    JNZ NextUsername             ; Continue until we find the next username
    INC CL                       ; Increment the username index
    JMP CompareNextUsername      ; Loop to the next username
                    
EndOfList:           
    ; If no match was found after comparing all usernames
    MOV AH, 09h
    LEA DX, noMatchMsg
    INT 21h
    JMP HOME    

MatchFound:           
    ; Store matched username index
    MOV usernameIndex, CL

    ; Display success message
    MOV AH, 09h
    LEA DX, matchMsg
    INT 21h

    MOV AH, 09H            ; Ask for User ID
    LEA DX, PASSWORD_PROMPT
    INT 21H

    lea si,passwordInput
    xor bx,bx
    enterPasswordLoop:       
    ; Input the password from the user
    MOV AH, 07h                  ; DOS input function
    INT 21h                      ; Call DOS interrupt

    cmp al,13                
    je DoneEnterPassword       
    
    mov cl,al
    mov dl,'*'
    mov ah,02h
    int 21h
    mov [si],cl
    inc si 
    inc bx
    jmp enterPasswordLoop

    DoneEnterPassword:
    ; Add a newline after displaying the input
    MOV AH, 09h
    LEA DX, newLine
    INT 21h                   ; Move to the next line

    ; Now compare the password input with the list of predefined passwords
    LEA SI, passwordInput        ; SI points to the passwordInput
    LEA DI, passwordList         ; DI points to the password list
    MOV CL, 0                    ; Initialize CL to store index

CompareNextPassword:
        CALL CompareStrings2          ; Compare current password with input
        JC PasswordMatch             ; If match is found, jump to success message

; Move to the next password in the list (skip over the null terminator)
NextPassword:
    MOV AL, [DI]
    CMP AL, '$'                  ; Check for end of password list
    JE PasswordNoMatch           ; If end of list, no match found
    INC DI                       ; Move to the next password
    CMP AL, 0                    ; Check if it's the end of the current password
    JNZ NextPassword             ; Continue until we find the next username
    INC CL                       ; Increment the username index
    JMP CompareNextPassword      ; Loop to the next password

PasswordNoMatch:
    ; If no match was found after comparing all passwords
    MOV AH, 09h
    LEA DX, passwordNoMatchMsg
    INT 21h
    JMP HOME

PasswordMatch:
    ; Display success message
    ; Store matched username index
    MOV passwordIndex, CL

    ; Load usernameIndex into AX register
    MOV AL, usernameIndex
    ; Load passwordIndex into BX register
    MOV BL, passwordIndex

    ; Compare usernameIndex and passwordIndex
    CMP AL, BL
    JNE PasswordNoMatch        ; If not equal
    MOV AH, 09h
    LEA DX, passwordMatchMsg
    INT 21h 
    JMP PasswordIndexMatch     ; If equal to '2', jump to HOME

PasswordIndexMatch:
    ; Display success message
    MOV AH, 09h
    LEA DX, passwordMatchMsg
    INT 21h

LOGIN_SUCCESS:
    Call ClearUsernameInputBuffer
    Call ClearPasswordInputBuffer
    MOV	AH , 02H
	MOV	DL , 0DH
	INT	21H					
	MOV	DL , 0AH
	INT	21H

    MOV AH, 09H            ; Display login success message
    LEA DX, VALID
    INT 21H

COPY_USERNAME:
    ; Add a newline after displaying the input
    MOV AH, 09h
    LEA DX, newLine
    INT 21h                   ; Move to the next line

    ; Debug: Print usernameInput to verify
    MOV AH, 09h
    LEA DX, WELCOME_MSG
    INT 21h

    ; Print the actual Input content
    LEA DX, userInput
    MOV AH, 09h
    INT 21h

    ; Add a newline after displaying the input
    MOV AH, 09h
    LEA DX, newLine
    INT 21h                   ; Move to the next line

    MOV AH, 09H
    INT 21H
    JMP ADMINMENU


;-----------------------------------------DISPLAY ADMIN MENU----------------------------------------------	
ADMINMENU:
    Call ClearScreen
	; Add a newline after displaying the input
    ; MOV AH, 09h
    ; LEA DX, newLine
    ; INT 21h  
    ; Add a newline after displaying the input
    MOV AH, 09h
    LEA DX, newLine
    INT 21h  

    MOV AH, 09h
	LEA	DX , ADMINMENU1			;display ADMINMENU1
	INT	21H

	LEA	DX , ADMINMENU2			;display ADMINMENU2
	INT	21H
    
	LEA	DX , ADMINMENU3			;display ADMINMENU3
	INT	21H	

	LEA	DX , ADMINMENU4			;display ADMINMENU4
	INT	21H

	LEA	DX , ADMINMENU5			;display ADMINMENU5
	INT	21H	

	LEA	DX , ADMINMENU6			;display ADMINMENU6
	INT	21H

	LEA	DX , ADMINMENU7			;display ADMINMENU7
	INT	21H

    LEA	DX , ADMINMENU9			;display ADMINMENU9
	INT	21H

	MOV	AH , 02H
	MOV	DL , 0DH
	INT	21H					
	MOV	DL , 0AH
	INT	21H


 ; ---------------------------------------PROMPT ADMIN MENU OPTION----------------------------------------------
    MOV AH, 09H
    LEA DX, USER_PROMPT1            ; Display "Please choose an option"
    INT 21H


    ; Get user input (option)
    MOV AH, 01H                    ; Function to receive a single character input
    INT 21H                        ; Get the input from the user
    MOV charInput, AL ; Store the character in charInput

; ----------------------------------PROCESS ADMIN MENU INPUT------------------------------------------
    CMP charInput, '1'                    ; Compare AL with '1' (for Register option)
    JNE CHECK_EXIT_ADMIN           ; If not '1', check for Exit option
    JMP REGISTERMENU               ; If equal to '1', jump to REGISTER

CHECK_EXIT_ADMIN:
    CMP charInput, '2'                    ; Compare AL with '2' (for Exit option)
    JNE INVALID_AND_EXIT_ADMIN     ; If not '2', jump to Invalid Option and exit
    JMP HOME                       ; If equal to '2', jump to EXIT

INVALID_AND_EXIT_ADMIN:
    Call ClearCharInputBuffer
    LEA DX, INVALID_USER_PROMPT    ; Display "Invalid option" message
    MOV AH, 09H
    INT 21H
    JMP ADMINMENU                 ; Return to the admin menu


;-----------------------------------------DISPLAY REGISTER MENU----------------------------------------------	
REGISTERMENU:
    Call ClearScreen
    ; Add a newline after displaying the input
    ; MOV AH, 09h
    ; LEA DX, newLine
    ; INT 21h  
    ; Add a newline after displaying the input
    MOV AH, 09h
    LEA DX, newLine
    INT 21h  

    MOV AH, 09h
	LEA	DX , REGISTERMENU1		;displayREGISTERMENU1
	INT	21H
	
	LEA	DX , REGISTERMENU2			;display REGISTERMENU2
	INT	21H

	LEA	DX , REGISTERMENU3			;display REGISTERMENU3
	INT	21H	

    LEA	DX , REGISTERMENU16			;display REGISTERMENU4
	INT	21H

	LEA	DX , REGISTERMENU5			;display REGISTERMENU5
	INT	21H	

	LEA	DX , REGISTERMENU6			;display REGISTERMENU6
	INT	21H

	LEA	DX , REGISTERMENU7			;display REGISTERMENU7
	INT	21H

	LEA	DX , REGISTERMENU8			;display REGISTERMENU8
	INT	21H

	LEA	DX , REGISTERMENU9			;display REGISTERMENU9
	INT	21H

	LEA	DX , REGISTERMENU10			;display REGISTERMENU10
	INT	21H

	LEA	DX , REGISTERMENU11			;display REGISTERMENU11
	INT	21H

	LEA	DX , REGISTERMENU12			;display REGISTERMENU12
	INT	21H

    MOV	AH , 02H
	MOV	DL , 0DH
	INT	21H					
	MOV	DL , 0AH
	INT	21H


; ---------------------------------------------------------------------------------------------------------------- Exit -----------------------------------------------------------------------------------------------------------------

ProceedRegister:
    CALL RegisterUser
    JMP ADMINMENU             

EXIT:
    MOV AH, 09h
    LEA DX, newLine
    INT 21h                   ; Move to the next line

    ; Add a newline after displaying the message
    MOV AH, 09h
    LEA DX, LOGOUT_MSG
    INT 21h

    ; Exit the program
    MOV AH, 4Ch
    INT 21h

MAIN ENDP				; end of entire program

;----------------------------------------
; Subroutine to compare input string with the current username in the list
; Input: SI points to Input, DI points to the current username in list
; Output: Carry flag set if strings match, carry flag clear if no match
CompareStrings PROC
        PUSH SI                      ; Preserve SI (input pointer)
        PUSH DI                      ; Preserve DI (list pointer)

    CompareCharLoop:
        MOV AL, [SI]                 ; Load a byte from the input
        MOV BL, [DI]                 ; Load a byte from the current list entry
        CMP AL, BL                   ; Compare the two characters
        JNE NoMatch                  ; If not equal, jump to no match
        OR AL, AL                    ; Check for null terminator in input
        JZ StringsMatch              ; If input string ends, jump to match
        OR BL, BL                    ; Check for null terminator in list entry
        JZ NoMatch                   ; If list entry ends, jump to no match
        INC SI                       ; Move to next character in input
        INC DI                       ; Move to next character in list entry
        JMP CompareCharLoop           ; Repeat comparison

    NoMatch:
        POP DI                       ; Restore DI
        POP SI                       ; Restore SI
        CLC                          ; Clear carry flag (no match)
        RET                          ; Return to caller

    StringsMatch:
        POP DI                       ; Restore DI
        POP SI                       ; Set carry flag for a match
        STC                          ; Set carry flag (match found)
        RET                          ; Return to caller

CompareStrings ENDP    

CompareStrings2 PROC
        PUSH SI                      ; Preserve SI (input pointer)
        PUSH DI                      ; Preserve DI (list pointer)
    CompareCharLoop2:
        MOV AL, [SI]                 ; Load a byte from the input
        MOV BL, [DI]                 ; Load a byte from the current list entry
        CMP AL, '$'                    ; Check for null terminator in input
        JNE ContinueCheck              ; If input string ends, jump to match
        CMP BL,0
        JE StringsMatch2

        JMP NoMatch2
    ContinueCheck:
        CMP AL, BL                   ; Compare the two characters
        JNE NoMatch                  ; If not equal, jump to no match
        INC SI                       ; Move to next character in input
        INC DI                       ; Move to next character in list entry
        JMP CompareCharLoop2           ; Repeat comparison

    NoMatch2:
        POP DI                       ; Restore DI
        POP SI                       ; Restore SI
        CLC                          ; Clear carry flag (no match)
        RET                          ; Return to caller

    StringsMatch2:
        POP DI                       ; Restore DI
        POP SI                       ; Set carry flag for a match
        STC                          ; Set carry flag (match found)
        RET                          ; Return to caller

CompareStrings2 ENDP 

RegisterUser PROC
    ; Display registration prompt
    MOV AH, 09h
    LEA DX, REG_ID_PROMPT
    INT 21h

    ; Input new username
    MOV AH, 0Ah
    LEA DX, bufferNewUsername
    INT 21h

    ; Validate username length
    mov cl, byte ptr [bufferNewUsername + 1] ; CL holds the actual length of the username
    cmp cl, 10
    jne username_error            ; Jump to error if length is not 10

    ; Check if the username contains numeric only
    lea si, bufferNewUsername + 2         ; Start checking from the first character
    call checkComposition
    cmp al, 1                  ; AL is set to 1 if valid, 0 otherwise
    jne username_error      ; Jump to username correct if not only numeric
    je username_correct      ; Jump if only contain numeric

username_error:
    ; Display error message
    MOV AH, 09h
    lea dx, usernameErrorMsg
    int 21h
    ; Add a newline after displaying the message
    MOV AH, 09h
    LEA DX, newLine
    INT 21h
    ; Add a newline after displaying the message
    MOV AH, 09h
    LEA DX, newLine
    INT 21h
    jmp ADMINMENU

username_correct:
    MOV AL, [bufferNewUsername+1]           ; Length of input username
    LEA SI, bufferNewUsername+2             ; Point to input data
    Call ClearNewUsernameBuffer
    LEA DI, userNewInput          ; Point to new username buffer
    MOV CL, AL                   ; Length of username

    ; Copy username, strip carriage return/line feed
StripCarriageReturnUsername:
    MOV AL, [SI]
    CMP AL, 0Dh
    JE SkipCharUsername
    CMP AL, 0Ah
    JE SkipCharUsername
    MOVSB
SkipCharUsername:
    DEC CL
    JNZ StripCarriageReturnUsername
    MOV BYTE PTR [DI], 0         ; Null terminate username

    ; Input new password
    MOV AH, 09h
    LEA DX, REG_PASS_PROMPT   ; Use same prompt, you may modify as needed
    INT 21h
    MOV AH, 0Ah
    LEA DX, bufferNewPassword
    INT 21h

    ; Validate password length
    mov cl, byte ptr [bufferNewPassword + 1] ; CL holds the actual length of the username
    cmp cl, 10
    jne password_error            ; Jump to error if length is not 10

    ; Check if the username contains numeric only
    lea si, bufferNewPassword + 2         ; Start checking from the first character
    call checkComposition
    cmp al, 1                  ; AL is set to 1 if valid, 0 otherwise
    jne password_error      ; Jump to username correct if not only numeric
    je password_correct      ; Jump if only contain numeric

password_error:
    ; Display error message
    lea dx, passwordErrorMsg
    mov ah, 09h
    int 21h
    ; Add a newline after displaying the message
    MOV AH, 09h
    LEA DX, newLine
    INT 21h
    ; Add a newline after displaying the message
    MOV AH, 09h
    LEA DX, newLine
    INT 21h
    jmp ADMINMENU

password_correct:
    MOV AL, [bufferNewPassword+1]  ; Length of input password
    LEA SI, bufferNewPassword+2    ; Point to input data
    Call ClearNewPasswordBuffer
    LEA DI, passwordNewInput         ; Point to new password buffer
    MOV CL, AL                  ; Length of password

    ; Copy password, strip carriage return/line feed
StripCarriageReturnNewPassword:
    MOV AL, [SI]
    CMP AL, 0Dh
    JE SkipCharNewPassword
    CMP AL, 0Ah
    JE SkipCharNewPassword
    MOVSB
SkipCharNewPassword:
    DEC CL
    JNZ StripCarriageReturnNewPassword
    MOV BYTE PTR [DI], 0        ; Null terminate password

    ; Check if username already exists
    LEA SI, userNewInput
    LEA DI, usernameList
    MOV CL, 0                   ; Initialize index for checking

CheckExistingUsername:
    CALL CompareStrings         ; Compare new username with list
    JZ RegistrationFailed       ; If match found, registration fails
    
NextNewUsername:
    MOV AL, [DI]
    CMP AL, '$'                 ; End of list marker
    JE AddNewUser               ; If end of list, add new user
    INC DI                      ; Skip to next username
    CMP AL, 0                   ; End of current username
    JNZ NextNewUsername
    JMP CheckExistingUsername

AddNewUser:
    ; Append new username and password to the lists
    MOV AH, 09h
    LEA DX, REG_SUCCESS
    INT 21h

    ; Add a newline after displaying the message
    MOV AH, 09h
    LEA DX, newLine
    INT 21h
    ; Debug: Print usernameInput to verify
    MOV AH, 09h
    LEA DX, savedMsgUser
    INT 21h
    ; Print the actual content
    LEA DX, userNewInput
    MOV AH, 09h
    INT 21h
    ; Add a newline after displaying the message
    MOV AH, 09h
    LEA DX, newLine
    INT 21h
    ; Debug: Print usernameInput to verify
    MOV AH, 09h
    LEA DX, savedMsgPassword
    INT 21h
    ; Print the actual content
    LEA DX, passwordNewInput
    MOV AH, 09h
    INT 21h
    ; Add a newline after displaying the message
    MOV AH, 09h
    LEA DX, newLine
    INT 21h


    ; LEA DI, passwordList      ; Point DI to the start of the password list
    ; MOV BX, DI                ; Save the end of passwordList in BX

    ; Here, you would write code to actually add newUsername and newPassword
    ; to usernameList and passwordList, managing end markers correctly.
    ; Find the end of the username list
    LEA DI, usernameList      ; Point DI to the start of the username list
    LEA SI, userNewInput         ; Point SI to the start of the user input (new username)
    CALL FindEndOfList        ; Find the end of the username list
    CALL StoreUserInput       ; Store the username at the end of the list
    CALL ClearUserNewInputBuffer

    
    ; Now store the password in the same way
    LEA DI, passwordList      ; Point DI to the start of the password list
    LEA SI, passwordNewInput     ; Point SI to the start of the user input (new password)
    CALL FindEndOfPasswordList        ; Find the end of the password list
    CALL StorePasswordInput       ; Store the password at the end of the list
    CALL ClearPasswordNewBuffer
    JMP ADMINMENU

RegistrationFailed:
    MOV AH, 09h
    LEA DX, regFailureMsg
    INT 21h
    JMP ADMINMENU

RegisterUser ENDP

FindEndOfList PROC
    ; Input: DI points to the start of the list (usernameList or passwordList)
    ; Output: DI points to the end of the list (just before the terminating '$')
    
    FindEndLoop:
        MOV AL, [DI]
        CMP AL, '$'          ; Check if current byte is the end marker
        JE EndOfListFound    ; If found, exit the loop
        INC DI               ; Move to the next byte
        JMP FindEndLoop      ; Repeat the loop

    EndOfListFound:
        RET
FindEndOfList ENDP

FindEndOfPasswordList PROC
    FindEndPasswordLoop:
        MOV AL, [DI]
        CMP AL, '$'          ; Check if current byte is the end marker
        JE EndOfPasswordListFound    ; If found, exit the loop
        INC DI               ; Move to the next byte
        JMP FindEndPasswordLoop      ; Repeat the loop

    EndOfPasswordListFound:
        RET
FindEndOfPasswordList ENDP

StoreUserInput PROC
    ; Input: SI points to the user input, DI points to the end of the list
    
    StoreInputLoop:
        MOV AL, [SI]         ; Load the next byte from user input
        CMP AL, '$'            ; Check if it's the null terminator (end of input)
        JE InputStored       ; If it is, finish storing
        MOV [DI], AL         ; Store the byte into the list
        INC DI               ; Move to the next position in the list
        INC SI               ; Move to the next character in the input
        JMP StoreInputLoop   ; Repeat the loop

    InputStored:
        mov al,'$'
        MOV [DI], al   ; Write a new end-of-list marker
        RET
StoreUserInput ENDP

StorePasswordInput PROC
    ; Input: SI points to the user input, DI points to the end of the list
    
    StorePasswordInputLoop:
        MOV AL, [SI]         ; Load the next byte from user input
        CMP AL, '$'            ; Check if it's the null terminator (end of input)
        JE PasswordInputStored       ; If it is, finish storing
        MOV [DI], AL         ; Store the byte into the list
        INC DI               ; Move to the next position in the list
        INC SI               ; Move to the next character in the input
        JMP StorePasswordInputLoop   ; Repeat the loop

    PasswordInputStored:
        mov al,'$'
        MOV [DI],al    ; Write a new end-of-list marker
        RET
StorePasswordInput ENDP

PrintUsernames PROC
    LEA DI, usernameList         ; Load the base of usernameList into DI
PrintNextUsername:
    MOV AL, [DI]                 ; Get the next byte
    CMP AL, '$'                  ; Check for end of the list marker
    JE EndOfUserList             ; If '$', end of the username list
    CMP AL, 0                    ; Check for null terminator (end of one username)
    JE PrintNewline              ; If null terminator, print newline to separate usernames

    MOV AH, 02h                  ; DOS interrupt to print a single character
    MOV DL, AL                   ; Move the current character to DL for printing
    INT 21h                      ; Call DOS interrupt to print character

    INC DI                       ; Move to the next character in the list
    JMP PrintNextUsername        ; Continue printing

PrintNewline:
    MOV AH, 02h                  ; DOS interrupt to print newline
    MOV DL, 0Dh                  ; Carriage return
    INT 21h
    MOV DL, 0Ah                  ; Line feed
    INT 21h

    INC DI                       ; Move to the next character (skip null terminator)
    JMP PrintNextUsername        ; Continue to the next username

EndOfUserList:
    RET
PrintUsernames ENDP


PrintPasswords PROC
    LEA DI, passwordList         ; Load the base of passwordList into DI
PrintNextPassword:
    MOV AL, [DI]                 ; Get the next byte
    CMP AL, '$'                  ; Check for end of the list marker
    JE EndOfPasswordList         ; If '$', end of the password list
    CMP AL, 0                    ; Check for null terminator (end of one password)
    JE PrintNewlinePassword      ; If null terminator, print newline to separate passwords

    MOV AH, 02h                  ; DOS interrupt to print a single character
    MOV DL, AL                   ; Move the current character to DL for printing
    INT 21h                      ; Call DOS interrupt to print character

    INC DI                       ; Move to the next character in the list
    JMP PrintNextPassword        ; Continue printing

PrintNewlinePassword:
    MOV AH, 02h                  ; DOS interrupt to print newline
    MOV DL, 0Dh                  ; Carriage return
    INT 21h
    MOV DL, 0Ah                  ; Line feed
    INT 21h

    INC DI                       ; Move to the next character (skip null terminator)
    JMP PrintNextPassword        ; Continue to the next password

EndOfPasswordList:
    RET
PrintPasswords ENDP

checkComposition proc
    ; Check if the username contains both letters and numbers
    xor bl, bl              ; Clear BL (flag for alphabetic character: 1 if found)
    xor bh, bh              ; Clear BH (flag for numeric character: 1 if found)

    check_loop:
        lodsb               ; Load character from buffer
        cmp al, 0           ; Check for null terminator
        je check_done       ; If end of string, finish checking

        ; Check if character is numeric
        cmp al, '0'
        jb not_numeric
        cmp al, '9'
        ja not_numeric
        mov bh, 1           ; Set BH to 1 if numeric character found
        jmp check_loop

    not_numeric:
        ; Check if character is alphabetic
        cmp al, 'A'
        jb check_lower
        cmp al, 'Z'
        ja check_lower
        mov bl, 1           ; Set BL to 1 if uppercase letter found
        jmp check_loop

    check_lower:
        cmp al, 'a'         ; Check if character is lowercase letter
        jb not_done
        cmp al, 'z'
        ja not_done
        mov bl, 1           ; Set BL to 1 if lowercase letter found

    not_done:
        ; Continue checking if not an alphabetic character
        jmp check_loop

    check_done:
        ; Ensure both letters and numbers were found
        mov al, 0
        or bl, bh
        cmp bl, 1           ; Check if at least one letter was found
        jne composition_fail
        cmp bh, 1           ; Check if at least one number was found
        jne composition_fail
        mov al, 1           ; Both letter and number found
        ret

    composition_fail:
        mov al, 0           ; Either letter or number not found
        ret
checkComposition endp

ClearUsernameBuffer PROC
    lea di, bufferUsername
    mov cx, 15          ; Size of the buffer
    mov al, '$'          ; Replace buffer with '$' (or use ' ' to clear)
    rep stosb            ; Fill buffer with '$'
    ret
ClearUsernameBuffer ENDP

ClearUsernameInputBuffer PROC
    lea di, userInput
    mov cx, 15          ; Size of the buffer
    mov al, '$'          ; Replace buffer with '$' (or use ' ' to clear)
    rep stosb            ; Fill buffer with '$'
    ret
ClearUsernameInputBuffer ENDP

ClearPasswordBuffer PROC
    lea di, bufferPassword
    mov cx, 15          ; Size of the buffer
    mov al, '$'          ; Replace buffer with '$' (or use ' ' to clear)
    rep stosb            ; Fill buffer with '$'
    ret
ClearPasswordBuffer ENDP

ClearPasswordInputBuffer PROC
    lea di, passwordInput
    mov cx, 15          ; Size of the buffer
    mov al, '$'          ; Replace buffer with '$' (or use ' ' to clear)
    replacePassword:
    mov [di],al
    inc di 
    loop replacePassword
    ret
ClearPasswordInputBuffer ENDP

ClearNewUsernameBuffer PROC
    lea di, bufferNewUsername
    mov cx, 15          ; Size of the buffer
    mov al, '$'          ; Replace buffer with '$' (or use ' ' to clear)
    rep stosb            ; Fill buffer with '$'
    ret
ClearNewUsernameBuffer ENDP

ClearUserNewInputBuffer PROC
    lea di, userNewInput
    mov cx, 15          ; Size of the buffer
    mov al, '$'          ; Replace buffer with '$' (or use ' ' to clear)
    rep stosb            ; Fill buffer with '$'
    ret
ClearUserNewInputBuffer ENDP

ClearNewPasswordBuffer PROC
    lea di, bufferNewPassword
    mov cx, 15          ; Size of the buffer
    mov al, '$'          ; Replace buffer with '$' (or use ' ' to clear)
    rep stosb            ; Fill buffer with '$'
    ret
ClearNewPasswordBuffer ENDP

ClearPasswordNewBuffer PROC
    lea di, passwordNewInput
    mov cx, 15          ; Size of the buffer
    mov al, '$'          ; Replace buffer with '$' (or use ' ' to clear)
    rep stosb            ; Fill buffer with '$'
    ret
ClearPasswordNewBuffer ENDP


ClearCharInputBuffer PROC
    lea di, charInput
    mov cx, 1          ; Size of the buffer
    mov al, ' '          ; Replace buffer with '$' (or use ' ' to clear)
    rep stosb            ; Fill buffer with '$'
    ret
ClearCharInputBuffer ENDP

; Procedure to display the menu
DisplayAdminMenu PROC
    lea dx, ADMINMENU10
    mov ah, 09h          ; DOS function to display string
    int 21h              ; Call DOS interrupt
    ret
DisplayAdminMenu ENDP

; Procedure to clear the screen
ClearScreen PROC
    ; Function to clear screen
    mov ah, 06h          ; Function number to scroll up (clear screen)
    mov al, 07h          ; Attribute: normal text
    mov bh, 07h          ; Page number (typically 0)
    mov cx, 0000h        ; Upper left corner (row 0, column 0)
    mov dx, 184Fh        ; Lower right corner (row 24, column 79 for 80x25 mode)
    int 10h              ; Call video interrupt
    ret
ClearScreen ENDP

END 	MAIN					; end of program
