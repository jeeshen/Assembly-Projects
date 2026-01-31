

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
	ADMINMENU6	DB	10 , 13 , "|   [1]   REGISTER NEW STAFF                               | $"
    ADMINMENU7	DB	10 , 13 , "|   [2]   MOVIE SCHEDULING                                 | $"
    ADMINMENU8	DB	10 , 13 , "|   [3]   MOVIE TICKETING                                  | $"
	ADMINMENU9	DB	10 , 13 , "|   [0]   LOGOUT                                           | $"
	ADMINMENU10	DB	10 , 13 , "|                                                          | $"
	ADMINMENU11	DB	10 , 13 , "|==========================================================| $"

    ADMINMENU15 DB '|==========================================================|', 0Dh, 0Ah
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
	VALID   DB	10 , 13, "Login Successful! $"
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

    matchMsg    DB 'Username matched!', 0Dh, 0Ah, '$'
    noMatchMsg  DB 'Username did not match!$'
    passwordMatchMsg DB 'Password matched!', 0Dh, 0Ah, '$'
    passwordNoMatchMsg DB 'Password did not match!$'
    savedMsgUser DB 'Username Saved: $'
    debugMsgUsernameEnd DB 'End of Username List $'
    debugMsgPasswordEnd DB 'End of Password List $'
    savedMsgPassword DB 'Password Saved: $'

	WELCOME_MSG0	DB	10 , 13 , "|                                                          | $"
	WELCOME_MSG     DB	10 , 13 ,    "Welcome, $"
    WELCOME_MSG1	DB	10 , 13 , "|                                                          | $"
    
    LOGOUT_MSG DB 'Thanks you and have a nice day!! $'
    logout_msg2 db 10,13,"You have been logged out!$"
    usernameIndex DB ?                ; Variable to store the matched username index
    passwordIndex DB ?                ; Variable to store the matched password index
    regFailureMsg DB 'Registration failed. User might already exist!$'
    pressany db 'Press any key to continue$'
; DATA segment 
	; -------------------------------------------------------------------------------------------------------------
	INVALID_USER_PROMPT		DB	10,13,"Invalid option !!! $"
	FULL_MSG DB 20 DUP('$') ; Buffer for the full welcome message

  ; Registration module DATA segment
    REG_ID_PROMPT DB 10, 13, "Enter new ADMIN ID: $"
    REG_PASS_PROMPT DB 10, 13, "Enter new PASSWORD: $"
    REG_FAIL DB 10, 13, "Error: Registration failed! $"


; ------------- DATA SEGMENT ---------------
    REG_SUCCESS DB 10, 13, "Registration successful!$"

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

; from 3
;main menu 
main_menu DB "Movie System$"
main1 DB "1. Admin$"
main2 DB "2. Movie Scheduling$"
main3 DB "3. Movie ticketing$"
main4 DB "4. Check in & Check out$"
prompt DB "Select an option (1-4): $"

; Menu Strings
menu DB "=========Movie Management Menu=========$"
option1 DB "1. Add Movie$"
option2 DB "2. Modify Movie$"
option3 DB "3. Delete Movie$"
option4 DB "4. View Movies$"
option5 DB "5. Back$"
prompt_mgm DB "Select an option (1-5): $"
newline DB 13,10,'$' 

invalid_option DB "Invalid option! Please select again.$"
success_message DB "Movie added successfully.$"
debug_msg DB "Debug: Processed $"
max_movies_reached_message DB "Maximum number of movies reached.$"
modify_success_message DB "Movie modified successfully.$"
select_modify DB  "Select a field to modify: $"
selection db "Select your choice(1-10):$"
prompt_not_found db "movie not found !$"
exitmsg db "Back to menu.$"

; Debug messages
debug_num_movies DB "Current number of movies: $"
debug_max_movies DB "Maximum number of movies: $" 

; view
noMovie DB "No movies to display.$"
viewMovie db "------View all movie details------$"
modifyMovie db "--------Modify Movie--------$"
deleteMovie db "--------Delete Movie--------$"


; Buffers for user input
id_input DB 10, ?, 10 DUP('$')        
title_input DB 30, ?, 30 DUP('$')     
duration_input DB 5, ?, 5 DUP('$')    
language_input DB 15, ?, 15 DUP('$')  
start_input DB 8, ?, 8 DUP('$')       
end_input DB 8, ?, 8 DUP('$')         
typeMovie_input DB 20, ?, 20 DUP('$')
director_input DB 25, ?, 25 DUP('$')  
release_input DB 10, ?, 10 DUP('$')   
synopsis_input DB 50, ?, 50 DUP('$')  
price_input DB 10, ?, 10 DUP('$')

; Input Prompts
id_prompt DB "Enter movie Id :$"
title_prompt DB "Enter movie title :$"
duration_prompt DB "Enter movie duration (minute):$"
language_prompt DB "Enter movie language :$"
start_prompt DB "Enter start time :$"
end_prompt DB "Enter end time :$"
typeMovie_prompt DB "Enter movie type :$"
director_prompt DB "Enter movie director :$"
release_prompt DB "Enter movie release year :$"
synopsis_prompt DB "Enter movie synopsis :$"
price_prompt DB "Enter movie price :$" 

; Storage for multiple movies (10 movies max)
num_movies DB 0                ; Number of movies currently stored
max_movies DB 10               ; Maximum number of movies
movie_id DB 10*10 DUP('$')    ; Array to store movie IDs (10 movies, each 10 characters max)
movie_title DB 10*30 DUP('$') ; Array to store movie titles
movie_duration DB 10*5 DUP('$') ; Array to store movie durations
movie_language DB 10*15 DUP('$') ; Array to store movie languages
movie_start DB 10*8 DUP('$')  ; Array to store start times
movie_end DB 10*8 DUP('$')    ; Array to store end times
movie_type DB 10*20 DUP('$')  ; Array to store movie types
movie_director DB 10*25 DUP('$') ; Array to store movie directors
movie_release DB 10*10 DUP('$') ; Array to store release dates
movie_synopsis DB 10*50 DUP('$') ; Array to store synopses
movie_price DB 10*10 DUP('$') ;Array to store price

; display Prompts
id_dis DB "movie Id :$"
title_dis DB "movie title :$"
duration_dis DB "movie duration (minute) :$"
language_dis DB "movie language :$"
start_dis DB "start time :$"
end_dis DB "end time :$"
typeMovie_dis DB "movie type :$"
director_dis DB "movie director :$"
release_dis DB "movie release year :$"
synopsis_dis DB "movie synopsis :$"
price_dis DB "movie price :$"

;modify option
m_title db "1. Title$"
m_duration db "2. Duration$"
m_language db "3. Language$"
m_start db "4. Start time$"
m_end db "5. End time$"
m_type db "6. Movie type$"
m_director db "7. Director$"
m_release db "8. Release year$"
m_synopsis db "9. Synopsis$"
m_price db "10.price$"
m_back db "Enter 0 to go back menu$"

; modify display Prompts
id_mdis DB "movie Id (current) :$"
title_mdis DB "movie title (current):$"
duration_mdis DB "movie duration (current) :$"
language_mdis DB "movie language (current) :$"
start_mdis DB "start time (current) :$"
end_mdis DB "end time (current) :$"
typeMovie_mdis DB "movie type (current) :$"
director_mdis DB "movie director (current) :$"
release_mdis DB "movie release year (current) :$"
synopsis_mdis DB "movie synopsis (current) :$"
price_mdis DB "movie price(current) :$"

;delete
confirm_delete_prompt db "Are you sure you want to delete this movie (y/n):$"
delete_success_message db "delete movie successful$" 
delete_question db "Which booking do you want to delete (0-Exit)? "
deleteInput db 10 dup('$')

; Pre-defined movie data
movie1_id DB "m001$"
movie1_title DB "The Shawshank Redemption$"
movie1_duration DB "142$"
movie1_language DB "English$"
movie1_start DB "19:00$"
movie1_end DB "21:22$"
movie1_type DB "Drama$"
movie1_director DB "Frank Darabont$"
movie1_release DB "1994$"
movie1_synopsis DB "Two imprisoned men bond over a number of ...$"
movie1_price DB "10.00$"

movie2_id DB "m002$"
movie2_title DB "The Godfather$"
movie2_duration DB "175$"
movie2_language DB "English$"
movie2_start DB "20:00$"
movie2_end DB "22:55$"
movie2_type DB "Crime, Drama$"
movie2_director DB "Francis Ford Coppola$"
movie2_release DB "1972$"
movie2_synopsis DB "The aging patriarch of a crime dynasty transfers ...$"
movie2_price DB "12.00$"

;order
 booking_menu1    DB 13,10,"1. Create Order                             $" 
 booking_menu2    DB 13,10,"2. View Order                               $"
 booking_menu3    DB 13,10,"3. Delete Order                             $"
 booking_menu4    DB 13,10,"4. Back to Admin Menu                       $"

prompt_order_option db "Select an Option (1-4): $"
movie_option_booking db "Enter the Movie ID to choose: $"  
prompt_seat_choice DB "Enter seat number to book (1-72): $"
prompt_another_seat DB "Do you want to book another seat? (Y/N): $"
confirm_booking_prompt DB "Do you want to confirm the booking? (Y/N): $"
press_any_key_prompt DB "Press any key to continue...$"
seat_already_booked_prompt DB "This seat has already been booked.$"
seat_already_selected_prompt DB "This seat has already been selected.$"
booking_confirmed_message DB "Booking confirmed. Your booking ID is: $"
booking_canceled_message DB "Booking canceled.$"
invalid_order_option db "---Please Enter a valid options---$" 
invalid_seat_choice DB "Invalid seat choice. Please choose again.$"
booking_id DB 10 DUP('$') 
booking_details_movieid DB 10*72 DUP('$')
movie_seats DB 10*72 DUP(0)
booked_seats DB 10*72 DUP(0) 
booking_id_counter DB 0  ; Counter for generating unique booking IDs
booking_id_format DB "BID000$"  ; Format for booking ID (e.g., BID001, BID002, etc.)
selected_seats DB 72 DUP('$')  ; Array to store selected seats
selected_seats_count db 0
seats_input db  3, ?, 3 DUP('$')  
movie_index db 0
booking_details_array DB 1000 DUP('$')  ; Array to store all booking details (adjust size as needed)
booking_details_count DB 0             ; Counter for the number of bookings
booking_detail_entry_size DB 46   

;view order
view_order_header db "===== Current Bookings =====$"
booking_id_display db "Booking ID: $"
movie_id_display db "Movie ID: $"
selected_seats_display db "Selected Seats: $"
no_bookings_message db "No bookings found.$"
booking_count_msg db "Number of bookings: $"
raw_data_msg db "Raw data: $"
debug_booking_id db "Debug - Booking ID: $"
debug_movie_id db "Debug - Movie ID: $"
debug_selected_seats db "Debug - Selected Seats: $"
debug_store_msg db "Booking stored successfully$"
debug_view_count db "Debug - Viewing booking count: $"
debug_booking_number db "Debug - Displaying booking number: $"
debug_current_count db "Debug - Current booking count: $"
debug_storing_id db "Debug - Storing Booking ID: $"
debug_storing_movie db "Debug - Storing Movie ID: $"
debug_storing_seats db "Debug - Storing Selected Seats: $"
debug_new_count db "Debug - New booking count: $"
booking_number_display db "Booking Number: $"

;data store
bookSeatNumericValue db ?
deleteBookNumericValue db ?
tempCount db 0 
sessionName db 50 dup('$')
; -----------  Code Start  -------------

.CODE						; declare CODE segment

MAIN PROC			; MAIN procedure starts here

	MOV	AX , @DATA			; initialise DS register
	MOV	DS , AX		

;-----------------------------------------DISPLAY HEADER (MAIN MENU)----------------------------------------------	
    call initialize_predefined_movies
    mov booking_details_count, 0
HOME:
    ; Initialize username index to 0
    MOV usernameIndex, 0
    MOV passwordIndex, 0
    Call ClearCharInputBuffer
    Call ClearScreen2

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
    mov ah,01h
    int 21h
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
    mov ah,01h
    int 21h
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
    call ClearPasswordBuffer
    mov ah,01h
    int 21h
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
    JMP PasswordIndexMatch     ; If equal to '2', jump to HOME

PasswordIndexMatch:
    ; Display success message
    MOV AH, 09h
    LEA DX, passwordMatchMsg
    INT 21h

LOGIN_SUCCESS:
    Call ClearUsernameInputBuffer
    Call ClearPasswordInputBuffer

    MOV AH, 09H            ; Display login success message
    LEA DX, VALID
    INT 21H
    mov ah,01h
    int 21h
;-----------------------------------------DISPLAY ADMIN MENU----------------------------------------------	
ADMINMENU:
    Call ClearScreen2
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

    LEA DX, ADMINMENU8
    INT 21H    

    LEA	DX , ADMINMENU9			;display ADMINMENU9
	INT	21H

    LEA	DX , ADMINMENU10			;display ADMINMENU9
	INT	21H
    
    LEA	DX , ADMINMENU11			;display ADMINMENU9
	INT	21H

	MOV	AH , 02H
	MOV	DL , 0DH
	INT	21H					
	MOV	DL , 0AH
	INT	21H


 ; ---------------------------------------PROMPT ADMIN MENU OPTION----------------------------------------------
    COPY_USERNAME:
    ; Debug: Print usernameInput to verify
    MOV AH, 09h
    LEA DX, WELCOME_MSG
    INT 21h

    ; Print the actual Input content
    LEA DX, userInput
    MOV AH, 09h
    INT 21h

    MOV AH, 09H
    LEA DX, USER_PROMPT1            ; Display "Please choose an option"
    INT 21H


    ; Get user input (option)
    MOV AH, 01H                    ; Function to receive a single character input
    INT 21H                        ; Get the input from the user
    MOV charInput, AL ; Store the character in charInput

; ----------------------------------PROCESS ADMIN MENU INPUT------------------------------------------
    CMP charInput, '1'                    ; Compare AL with '1' (for Register option)
    JE REGISTERMENU           ; If not '1', check for Exit option

    CMP charInput,'2'
    JE go_management_movie2

    CMP charInput,'3'
    JE go_order_movie2
    
    ;report to be added

CHECK_EXIT_ADMIN:
    CMP charInput, '0'                    ; Compare AL with '2' (for Exit option)
    JNE INVALID_AND_EXIT_ADMIN     ; If not '2', jump to Invalid Option and exit
    lea dx,logout_msg2
    mov ah,09h 
    int 21h 
    mov ah,01h
    int 21h    
    JMP HOME                       ; If equal to '2', jump to EXIT

INVALID_AND_EXIT_ADMIN:
    Call ClearCharInputBuffer
    LEA DX, INVALID_USER_PROMPT    ; Display "Invalid option" message
    MOV AH, 09H
    INT 21H
    mov ah,01h
    int 21h
    JMP ADMINMENU                 ; Return to the admin menu

go_management_movie2:
    CALL display_newline
    CALL management_movie    ; js
    JMP ADMINMENU   

go_order_movie2:
    CALL order            ;hd
    JMP ADMINMENU

;-----------------------------------------DISPLAY REGISTER MENU----------------------------------------------	
REGISTERMENU:
    Call ClearScreen2
    ; Add a newline after displaying the input
    ; MOV AH, 09h
    ; LEA DX, newLine
    ; INT 21h  
    ; Add a newline after displaying the input
    MOV AH, 09h
    LEA DX, newLine
    INT 21h  

    MOV AH, 09h
	LEA	DX , REGISTERMENU1	     	;displayREGISTERMENU1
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
    mov ah,01h
    int 21h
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
    mov ah,01h
    int 21h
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
    mov ah,09h 
    lea dx,pressany
    int 21h
    mov ah,01h
    int 21h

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
    mov ah,01H
    int 21h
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
        CMP AL, '$'                  ; Check if current byte is the end marker
        JE EndOfPasswordListFound    ; If found, exit the loop
        INC DI                       ; Move to the next byte
        JMP FindEndPasswordLoop      ; Repeat the loop

    EndOfPasswordListFound:
        RET
FindEndOfPasswordList ENDP

StoreUserInput PROC
    ; Input: SI points to the user input, DI points to the end of the list
    
    StoreInputLoop:
        MOV AL, [SI]         ; Load the next byte from user input
        CMP AL, '$'          ; Check if it's the null terminator (end of input)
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

display_main_menu proc
    ; Display the main menu options
    call display_newline
    LEA DX, main_menu
    CALL display_string
    CALL display_newline

    LEA DX, main1
    CALL display_string
    CALL display_newline

    LEA DX, main2
    CALL display_string
    CALL display_newline

    LEA DX, main3
    CALL display_string
    CALL display_newline

    LEA DX, main4
    CALL display_string
    CALL display_newline

    RET
display_main_menu endp

management_movie proc

m_menu_loop:
CALL display_menu

    ; Prompt user for input
    LEA DX, prompt_mgm
    MOV AH, 09H
    INT 21H

    ; Get user input
    MOV AH, 01H          
    INT 21H
    SUB AL, '0'          
    CMP AL, 1
    JE go_add_movie         
    CMP AL, 2
    JE go_modify_movie      
    CMP AL, 3
    JE go_delete_movie      
    CMP AL, 4
    JE go_view_movies
    CMP AL, 5       
    JE go_main_menu

    ; If invalid input
    call display_newline
    LEA DX, invalid_option
    CALL display_string
    call display_newline
    
    JMP m_menu_loop        ; Go back to menu

go_add_movie:
    CALL display_newline
    CALL add_movie
    JMP m_menu_loop   

go_modify_movie:
    CALL modify_movie
    JMP m_menu_loop
    
go_delete_movie:
    CALL delete_movie 
    JMP m_menu_loop
    
go_view_movies:
    CALL view_movies 
    JMP m_menu_loop

go_main_menu:
    ret

management_movie endp

add_movie proc
    ; Debug output
    LEA DX, debug_num_movies
    CALL display_string
    MOV AL, num_movies
    ADD AL, '0'
    MOV AH, 02H
    MOV DL, AL
    INT 21H
    CALL display_newline

    LEA DX, debug_max_movies
    CALL display_string
    MOV AL, max_movies     ; Assuming max_movies is 10
    MOV AH, 0              ; Clear AH for division
    MOV BL, 10             ; Divisor
    DIV BL                 ; Divide AX by 10, quotient in AL, remainder in AH

   ; Display first digit (quotient)
   PUSH AX                ; Save AX (AH contains the second digit)
   MOV DL, AL             ; Move quotient to DL
   ADD DL, '0'            ; Convert to ASCII
   MOV AH, 02H            ; DOS display character function
  INT 21H                ; Call DOS interrupt

   ; Display second digit (remainder)
   POP AX                 ; Restore AX (second digit is in AH)
   MOV DL, AH             ; Move remainder to DL
   ADD DL, '0'            ; Convert to ASCII
   MOV AH, 02H            ; DOS display character function
   INT 21H                ; Call DOS interrupt

   CALL display_newline
   CALL display_newline

    ; Check if the maximum number of movies has been reached
    MOV AL, num_movies
    MOV BL, max_movies
    CMP AL, BL
    JB movies_unreached

max_movies_reached:
    ; Display a message if the maximum number of movies is reached
    LEA DX, max_movies_reached_message
    CALL display_string
    RET

movies_unreached:
    ; Store the movie at the current index
    MOV CL, num_movies       ; Get current number of movies (index)
    MOV AL, CL                 ; Move CL to AL
    MOV AH, 0                  ; Clear upper byte of AX
    MOV DI, AX  

    ; Prompt and get input for Movie ID
    LEA DX, id_prompt
    CALL display_string
    LEA DX, id_input
    CALL get_input
    LEA SI, id_input 
    ADD SI, 2  
    LEA DI, movie_id
    MOV AL, 10                 ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (10)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for Movie Title
    LEA DX, title_prompt
    CALL display_string
    LEA DX, title_input
    CALL get_input
    LEA SI, title_input 
    ADD SI, 2  
    LEA DI, movie_title
    MOV AL, 30                 ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (30)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for Movie Duration
    LEA DX, duration_prompt
    CALL display_string
    LEA DX, duration_input
    CALL get_input
    LEA SI, duration_input
    ADD SI, 2  
    LEA DI, movie_duration
    MOV AL, 5                  ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (5)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for Movie Language
    LEA DX, language_prompt
    CALL display_string
    LEA DX, language_input
    CALL get_input
    LEA SI, language_input
    ADD SI, 2  
    LEA DI, movie_language
    MOV AL, 15                 ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (15)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for Start Time
    LEA DX, start_prompt
    CALL display_string
    LEA DX, start_input
    CALL get_input
    LEA SI, start_input
    ADD SI, 2  
    LEA DI, movie_start
    MOV AL, 8                  ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (8)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for End Time
    LEA DX, end_prompt
    CALL display_string
    LEA DX, end_input
    CALL get_input
    LEA SI, end_input
    ADD SI, 2  
    LEA DI, movie_end
    MOV AL, 8                  ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (8)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for Movie Type
    LEA DX, typeMovie_prompt
    CALL display_string
    LEA DX, typeMovie_input
    CALL get_input
    LEA SI, typeMovie_input
    ADD SI, 2  
    LEA DI, movie_type
    MOV AL, 20                 ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (20)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for Movie Director
    LEA DX, director_prompt
    CALL display_string
    LEA DX, director_input
    CALL get_input
    LEA SI, director_input
    ADD SI, 2  
    LEA DI, movie_director
    MOV AL, 25                 ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (25)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for Movie Release Date
    LEA DX, release_prompt
    CALL display_string
    LEA DX, release_input
    CALL get_input
    LEA SI, release_input
    ADD SI, 2  
    LEA DI, movie_release
    MOV AL, 10                 ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (10)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Prompt and get input for Movie Synopsis
    LEA DX, synopsis_prompt
    CALL display_string
    LEA DX, synopsis_input
    CALL get_input
    LEA SI, synopsis_input
    ADD SI, 2  
    LEA DI, movie_synopsis
    MOV AL, 50                 ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (50)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    call display_newline

    ; Prompt and get input for Movie price
    LEA DX, price_prompt
    CALL display_string
    LEA DX, price_input
    CALL get_input
    LEA SI, price_input
    ADD SI, 2  
    LEA DI, movie_price
    MOV AL, 10                 ; Size of each element in bytes
    MUL CL                     ; Multiply index (CL) by size (10)
    ADD DI, AX                 ; Add offset to base address
    CALL store_input

    CALL display_newline

    ; Display success message
    LEA DX, success_message
    CALL display_string
    
    CALL display_newline
   CALL display_newline

    ; Increment the number of movies
    INC num_movies

    RET
add_movie endp

initialize_predefined_movies proc
    ; Initialize Movie 1
    LEA SI, movie1_id
    LEA DI, movie_id
    call copy_str

    LEA SI, movie1_title
    LEA DI, movie_title
    call copy_str

    LEA SI, movie1_duration
    LEA DI, movie_duration
    call copy_str

    LEA SI, movie1_language
    LEA DI, movie_language
    call copy_str

    LEA SI, movie1_start
    LEA DI, movie_start
    call copy_str

    LEA SI, movie1_end
    LEA DI, movie_end
    call copy_str

    LEA SI, movie1_type
    LEA DI, movie_type
    call copy_str

    LEA SI, movie1_director
    LEA DI, movie_director
    call copy_str

    LEA SI, movie1_release
    LEA DI, movie_release
    call copy_str

    LEA SI, movie1_synopsis
    LEA DI, movie_synopsis
    call copy_str

    LEA SI, movie1_price
    LEA DI, movie_price
    call copy_str

    ; Initialize Movie 2
    LEA SI, movie2_id
    LEA DI, movie_id + 10
    call copy_str

    LEA SI, movie2_title
    LEA DI, movie_title + 30
    call copy_str

    LEA SI, movie2_duration
    LEA DI, movie_duration + 5
    call copy_str

    LEA SI, movie2_language
    LEA DI, movie_language + 15
    call copy_str

    LEA SI, movie2_start
    LEA DI, movie_start + 8
    call copy_str

    LEA SI, movie2_end
    LEA DI, movie_end + 8
    call copy_str

    LEA SI, movie2_type
    LEA DI, movie_type + 20
    call copy_str

    LEA SI, movie2_director
    LEA DI, movie_director + 25
    call copy_str

    LEA SI, movie2_release
    LEA DI, movie_release + 10
    call copy_str

    LEA SI, movie2_synopsis
    LEA DI, movie_synopsis + 50
    call copy_str

    LEA SI, movie2_price
    LEA DI, movie_price + 10
    call copy_str

    
    MOV num_movies, 2

    RET
initialize_predefined_movies endp



store_input proc
    PUSH CX
    PUSH SI
    PUSH DI

    ; Get the length of input
    MOV CL, [SI-1]        ; Load the length of the input
    MOV CH, 0

    CMP CL, 0
    JE end_store_input

store_loop:
    MOV AL, [SI]          ; Load byte from SI
    MOV [DI], AL          ; Store byte from AL into DI

    INC SI
    INC DI

    DEC CX                ; Decrement length counter
    JNZ store_loop        ; Repeat until CX is zero

    ; Null-terminate the destination buffer
    MOV BYTE PTR [DI], '$'

end_store_input:
    POP DI
    POP SI
    POP CX

    RET
store_input endp

modify_movie proc
    call display_newline
    call display_newline
    lea dx, modifyMovie
    call display_string
    call display_newline

    
    ; Input the movie ID to modify
    LEA DX, id_prompt
    CALL display_string
    LEA DX, id_input
    CALL get_input
    LEA SI, id_input
    ADD SI, 2
    MOV CL, 0

call display_newline

find_movie:
    CMP CL, num_movies
    JGE movie_not_found

    ; Check if movie ID matches
    LEA DI, movie_id
    MOV AL, 10
    MUL CL
    ADD DI, AX
    CALL compare_input
    JE modify_movie_found

    ; Check next movie
    INC CL
    JMP find_movie


movie_not_found:
    LEA DX, prompt_not_found
    CALL display_string
    CALL display_newline
    CALL display_newline
    JMP modify_movie_end
 

modify_movie_found:
    ; Display current details of the movie
    CALL display_movie_details

modify_options_loop:

    ; Show modify options
    CALL show_modify_options

    ; Input first digit
    MOV AH, 01H
    INT 21H
    SUB AL, '0'            ; Convert ASCII to integer
    MOV BL, AL             ; Store the first digit in BL

    ; Input second digit (optional)
    MOV AH, 01H
    INT 21H
    CMP AL, 13             ; Check if it's Enter (CR - ASCII 13)
    JE single_digit_input  ; If Enter, it's a single-digit input

    SUB AL, '0'            ; Convert ASCII to integer
    MOV BH, AL             ; Store the second digit in BH

    ; Combine digits (BL = first digit, BH = second digit)
    MOV AL, BL             ; AL = first digit
    MOV CH, 10
    MUL CH                 ; Multiply first digit by 10
    ADD AL, BH             ; Add second digit

    JMP check_input        ; Proceed to check the combined number

single_digit_input:
    ; If only one digit entered, use it as the final value
    MOV AL, BL
    JMP check_input

check_input:
    ; Now AL holds the full two-digit number, process it

    CMP AL, 1
    JE go_modify_title
    CMP AL, 2
    JE go_modify_duration
    CMP AL, 3
    JE go_modify_language
    CMP AL, 4
    JE go_modify_start_time
    CMP AL, 5
    JE go_modify_end_time
    CMP AL, 6
    JE go_modify_type
    CMP AL, 7
    JE go_modify_director
    CMP AL, 8
    JE go_modify_release_date
    CMP AL, 9
    JE go_modify_synopsis
    CMP AL, 10
    JE go_modify_price
    CMP AL, 0
    JE go_modify_back

    ; Invalid option handling
    call display_newline
    LEA DX, invalid_option
    CALL display_string
    call display_newline
    JMP modify_options_loop

    call display_newline

go_modify_title:
   call modify_title
   ret

go_modify_duration:
   call modify_duration
   ret

go_modify_language:
   call modify_language
   ret

go_modify_start_time:
   call modify_start_time
   ret

go_modify_end_time:
   call modify_end_time
   ret

go_modify_type:
   call modify_type
   ret

go_modify_director:
   call modify_director
   ret

go_modify_release_date:
   call modify_release_date
   ret

go_modify_synopsis:
   call modify_synopsis
   ret

go_modify_price:
   call modify_price
   ret

go_modify_back:
   call m_menu_loop
   ret



modify_title:
    call display_newline
    LEA DX, title_prompt
    CALL display_string
    LEA DX, title_input
    CALL get_input
    LEA SI, title_input
    ADD SI, 2
    LEA DI, movie_title
    MOV AL, 30
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_duration:
    call display_newline
    LEA DX, duration_prompt
    CALL display_string
    LEA DX, duration_input
    CALL get_input
    LEA SI, duration_input
    ADD SI, 2
    LEA DI, movie_duration
    MOV AL, 5
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_language:
    call display_newline
    LEA DX, language_prompt
    CALL display_string
    LEA DX, language_input
    CALL get_input
    LEA SI, language_input
    ADD SI, 2
    LEA DI, movie_language
    MOV AL, 15
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_start_time:
    call display_newline
    LEA DX, start_prompt
    CALL display_string
    LEA DX, start_input
    CALL get_input
    LEA SI, start_input
    ADD SI, 2
    LEA DI, movie_start
    MOV AL, 8
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_end_time:
   call display_newline
    LEA DX, end_prompt
    CALL display_string
    LEA DX, end_input
    CALL get_input
    LEA SI, end_input
    ADD SI, 2
    LEA DI, movie_end
    MOV AL, 8
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_type:
   call display_newline
    LEA DX, typeMovie_prompt
    CALL display_string
    LEA DX, typeMovie_input
    CALL get_input
    LEA SI, typeMovie_input
    ADD SI, 2
    LEA DI, movie_type
    MOV AL, 20
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_director:
   call display_newline
    LEA DX, director_prompt
    CALL display_string
    LEA DX, director_input
    CALL get_input
    LEA SI, director_input
    ADD SI, 2
    LEA DI, movie_director
    MOV AL, 25
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_release_date:
   call display_newline
    LEA DX, release_prompt
    CALL display_string
    LEA DX, release_input
    CALL get_input
    LEA SI, release_input
    ADD SI, 2
    LEA DI, movie_release
    MOV AL, 10
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_synopsis:
   call display_newline
    LEA DX, synopsis_prompt
    CALL display_string
    LEA DX, synopsis_input
    CALL get_input
    LEA SI, synopsis_input
    ADD SI, 2
    LEA DI, movie_synopsis
    MOV AL, 50
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_price:
   call display_newline
    LEA DX, price_prompt
    CALL display_string
    LEA DX, price_input
    CALL get_input
    LEA SI, price_input
    ADD SI, 2
    LEA DI, movie_price
    MOV AL, 10
    MUL CL
    ADD DI, AX
    CALL store_input
    call display_newline
    JMP modify_success

modify_success:
    LEA DX, modify_success_message
    CALL display_string
   call display_newline
    JMP modify_movie_end


modify_movie_end:
    RET
modify_movie endp

compare_input proc
	PUSH BX
    PUSH SI
    PUSH DI

compare_loop:
    MOV AL, [DI]          ; Load byte from input
    MOV BL, [SI]          ; Load byte from buffer
	
    CMP AL, '$'           ; Check for end of string
    JE equal              ; If end of string, strings are equal
	
    CMP AL, BL            ; Compare bytes
    JNE not_equal         ; Jump if not equal
    
    INC SI
    INC DI
    JMP compare_loop

not_equal:
    MOV AL, 0
    JMP done_comparison

equal:
    MOV AL, 1

done_comparison:
    POP DI
    POP SI
	POP BX
    RET
compare_input endp


display_movie_details proc

    CALL display_newline
    ; Display Movie ID
    LEA DX, id_mdis
    CALL display_string
    LEA DI, movie_id
    MOV AL, 10
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
   CALL display_newline

    ; Display Movie Title
    LEA DX, title_mdis
    CALL display_string
    LEA DI, movie_title
    MOV AL, 30
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
    CALL display_newline


    ; Display Movie Duration
    LEA DX, duration_mdis
    CALL display_string
    LEA DI, movie_duration
    MOV AL, 5
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
    CALL display_newline


    ; Display Movie Language
    LEA DX, language_mdis
    CALL display_string
    LEA DI, movie_language
    MOV AL, 15
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
    CALL display_newline

    ; Display Start Time
    LEA DX, start_mdis
    CALL display_string
    LEA DI, movie_start
    MOV AL, 8
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
    CALL display_newline


    ; Display End Time
    LEA DX, end_mdis
    CALL display_string
    LEA DI, movie_end
    MOV AL, 8
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
    CALL display_newline


    ; Display Movie Type
    LEA DX, typeMovie_mdis
    CALL display_string
    LEA DI, movie_type
    MOV AL, 20
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
    CALL display_newline

    ; Display Movie Director
    LEA DX, director_mdis
    CALL display_string
    LEA DI, movie_director
    MOV AL, 25
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
    CALL display_newline


    ; Display Release Date
    LEA DX, release_mdis
    CALL display_string
    LEA DI, movie_release
    MOV AL, 10
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string
    CALL display_newline

    ; Display Synopsis
    LEA DX, synopsis_mdis
    CALL display_string
    LEA DI, movie_synopsis
    MOV AL, 50
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string  
    CALL display_newline

    ; Display price
    LEA DX, price_mdis
    CALL display_string
    LEA DI, movie_price
    MOV AL, 10
    MUL CL
    ADD DI, AX
    LEA DX, [DI]
    CALL display_string  
    CALL display_newline

 
    RET
display_movie_details endp

show_modify_options proc
    LEA DX, newline
    CALL display_string

    LEA DX, select_modify
    CALL display_string
    CALL display_newline

    LEA DX, m_title
    CALL display_string
    CALL display_newline

    LEA DX, m_duration
    CALL display_string
    CALL display_newline

    LEA DX, m_language
    CALL display_string
    CALL display_newline

    LEA DX, m_start
    CALL display_string
    CALL display_newline

    LEA DX, m_end
    CALL display_string
    CALL display_newline

    LEA DX, m_type
    CALL display_string
    CALL display_newline

    LEA DX, m_director
    CALL display_string
    CALL display_newline

    LEA DX, m_release
    CALL display_string
    CALL display_newline

    LEA DX, m_synopsis
    CALL display_string
    CALL display_newline

    LEA DX, m_price
    CALL display_string
    CALL display_newline

    LEA DX, m_back
    CALL display_string
    CALL display_newline

    call display_newline
    lea dx, selection
    call display_string
    

    RET
show_modify_options endp

delete_movie proc
    call display_newline
    call display_newline
    lea dx, deleteMovie
    call display_string
    call display_newline
    
    mov ah,01h
    int 21h
    LEA DX, id_prompt
    CALL display_string
    LEA DX, id_input
    CALL get_input
    LEA SI, id_input
    ADD SI, 2
    MOV CL, 0

    call display_newline

d_find_movie:
    CMP CL, num_movies
    JGE d_movie_not_found

    PUSH CX  ; Save CX before calling compare_input
    LEA DI, movie_id
    MOV AL, 10
    MUL CL
    ADD DI, AX
    CALL compare_input
    POP CX   ; Restore CX after compare_input
    JE d_movie_found

    INC CL
    JMP d_find_movie

d_movie_not_found:
    call display_newline
    LEA DX, prompt_not_found
    CALL display_string
    call display_newline
    JMP delete_movie_end

d_movie_found:
    CALL display_movie_details

confirm_delete_loop:
    call display_newline
    LEA DX, confirm_delete_prompt
    CALL display_string
    MOV AH, 01H
    INT 21H
    CMP AL, 'y'
    JE delete_confirmed
    CMP AL, 'n'
    JE delete_movie_end

    ; If input is invalid, prompt again
    call display_newline
    LEA DX, invalid_option
    CALL display_string
    call display_newline
    JMP confirm_delete_loop

delete_confirmed:
    CALL shift_movie_data

    DEC num_movies  ; Decrease the number of movies

    call display_newline
    LEA DX, delete_success_message
    CALL display_string
    mov ah,01h
    int 21h
    call display_newline

delete_movie_end:
    call display_newline
    lea dx, exitmsg
    call display_string
    mov ah,01h
    int 21h
    call display_newline
    RET
delete_movie endp

shift_movie_data proc
    PUSH SI
    PUSH DI
    PUSH CX
    PUSH DX
	PUSH BX
    PUSH AX 

    ; CL contains the index of the movie to delete
    MOV CH, 0  ; Clear CH to use CX as 16-bit register

    ; movie_id 
    LEA DI, movie_id
	MOV DX, 0
	MOV BX, 10
	MOV AX, CX
	MUL BX
	ADD DI, AX
	LEA SI, [DI + BX]
	
    CALL shift_array

    ; movie_title 
    LEA DI, movie_title
	MOV DX, 0
    MOV BX, 30  ; Size of each entry
    MOV AX, CX
    MUL BX
	ADD DI, AX
    LEA SI, [DI + BX]

    CALL shift_array

    ; movie_duration 
    LEA DI, movie_duration
	MOV DX, 0
    MOV BX, 5  ; Size of each entry
    MOV AX, CX
    MUL BX
	ADD DI, AX
    LEA SI, [DI + BX]
	
    CALL shift_array

    ; movie_language (15 bytes per entry)
    LEA DI, movie_language
	MOV DX, 0
    MOV BX, 15  ; Size of each entry
    MOV AX, CX
    MUL BX
	ADD DI, AX
    LEA SI, [DI + BX]
	
    CALL shift_array

    ; movie_start (8 bytes per entry)
    LEA DI, movie_start
	MOV DX, 0
    MOV BX, 8  ; Size of each entry
    MOV AX, CX
    MUL BX
    ADD DI, AX
    LEA SI, [DI + BX]

    CALL shift_array

    ; movie_end (8 bytes per entry)
    LEA DI, movie_end
	MOV DX, 0
    MOV BX, 8  ; Size of each entry
    MOV AX, CX
    MUL BX
    ADD DI, AX
    LEA SI, [DI + BX]
	
    CALL shift_array

    ; movie_type (20 bytes per entry)
    LEA DI, movie_type
	MOV DX, 0
    MOV BX, 20  ; Size of each entry
    MOV AX, CX
    MUL BX
    ADD DI, AX
    LEA SI, [DI + BX]
	
    CALL shift_array

    ; movie_director (25 bytes per entry)
    LEA DI, movie_director
	MOV DX, 0
    MOV BX, 25  ; Size of each entry
    MOV AX, CX
    MUL BX
    ADD DI, AX
    LEA SI, [DI + BX]
	
	
    CALL shift_array

    ; movie_release (10 bytes per entry)
    LEA DI, movie_release
	MOV DX, 0
    MOV BX, 10  ; Size of each entry
    MOV AX, CX
    MUL BX
    ADD DI, AX
    LEA SI, [DI + BX]
	
    CALL shift_array

    ; movie_synopsis (50 bytes per entry)
    LEA DI, movie_synopsis
	MOV DX, 0
    MOV BX, 50  ; Size of each entry
    MOV AX, CX
    MUL BX
    ADD DI, AX
    LEA SI, [DI + BX]
	
    CALL shift_array

    ; movie_price (10 bytes per entry)
    LEA DI, movie_price
	MOV DX, 0
    MOV BX, 10  ; Size of each entry
    MOV AX, CX
    MUL BX
    ADD DI, AX
    LEA SI, [DI + BX]
	
    CALL shift_array

    POP AX
	POP BX
    POP DX
    POP CX
    POP DI
    POP SI
    RET
shift_movie_data endp

shift_array proc
	PUSH SI
	PUSH DI
	PUSH DX
    PUSH CX
    PUSH AX

    ; SI and DI already point to the next movie entry to be shifted

	; Calculate the number of movies to move
	MOV DX, 0
    MOV AL, num_movies
    MOV AH,0
    SUB AX, CX
    DEC AX  ; AX now contains the number of movies to move
	
	MUL BX
	
shift_array_loop:
	CMP AX, 0
	JE shift_array_end
	
	MOV DL, [SI]
	MOV [DI], DL
	
	INC SI
	INC DI
	DEC AX
	
	JMP shift_array_loop

shift_array_end:
	
    POP AX
    POP CX
	POP DX
	POP DI
	POP SI
    RET
shift_array endp

view_movies proc
    call display_newline
    lea dx, viewMovie
    call display_string
    call display_newline

    MOV AL, num_movies
    CMP AL, 0
    JNE movies_available

    call display_newline
    LEA DX, noMovie
    CALL display_string
    call display_newline
    call display_newline
    JMP view_movies_end

movies_available:
    MOV CL, 0

print_movie_loop:
    CMP CL, num_movies
    JGE view_movies_end

    PUSH CX
    CALL print_single_movie
    POP CX

    INC CL
    JMP print_movie_loop

view_movies_end:
    RET
view_movies endp

print_single_movie proc
    PUSH CX
    MOV AX, CX
    MOV DI, AX

    call display_newline

    LEA DX, id_dis
    CALL display_string
    LEA SI, movie_id
    MOV AL, 10
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, title_dis
    CALL display_string
    LEA SI, movie_title
    MOV AL, 30
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, duration_dis
    CALL display_string
    LEA SI, movie_duration
    MOV AL, 5
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, language_dis
    CALL display_string
    LEA SI, movie_language
    MOV AL, 15
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, start_dis
    CALL display_string
    LEA SI, movie_start
    MOV AL, 8
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, end_dis
    CALL display_string
    LEA SI, movie_end
    MOV AL, 8
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, typeMovie_dis
    CALL display_string
    LEA SI, movie_type
    MOV AL, 20
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, director_dis
    CALL display_string
    LEA SI, movie_director
    MOV AL, 25
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, release_dis
    CALL display_string
    LEA SI, movie_release
    MOV AL, 10
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, synopsis_dis
    CALL display_string
    LEA SI, movie_synopsis
    MOV AL, 50
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline

    LEA DX, price_dis
    CALL display_string
    LEA SI, movie_price
    MOV AL, 10
    MUL CL
    ADD SI, AX
    MOV DX, SI
    CALL display_string
    CALL display_newline


    POP CX
    RET
print_single_movie endp


; Display String Procedure
display_string proc
    PUSH AX
    
    MOV AH, 09h     
    INT 21h         
    
    POP AX
    RET
display_string endp

; Display Newline Procedure
display_newline proc
    PUSH DX

    LEA DX, newline
    CALL display_string
    
    POP DX
    RET
display_newline endp

; Procedure to display the menu
display_menu proc
    ; Display the menu options
    call display_newline
    LEA DX, menu
    CALL display_string
    CALL display_newline

    LEA DX, option1
    CALL display_string
    CALL display_newline

    LEA DX, option2
    CALL display_string
    CALL display_newline

    LEA DX, option3
    CALL display_string
    CALL display_newline

    LEA DX, option4
    CALL display_string
    CALL display_newline

    LEA DX, option5
    CALL display_string
    CALL display_newline

    RET
display_menu endp

copy_str proc
    PUSH AX
    PUSH SI
    PUSH DI

str_store_loop:
    MOV AL, [SI]          ; Load byte from SI
    MOV [DI], AL          ; Store byte from AL into DI
	
	CMP AL, '$'
	JE end_str_store_input
	
    INC SI
    INC DI

    JMP str_store_loop        ; Repeat until CX is zero



end_str_store_input:
    POP DI
    POP SI
    POP AX

    RET
copy_str endp

get_input proc
    PUSH AX
    
    MOV AH, 0AH
    INT 21H
    
    POP AX
    RET
get_input endp

order proc
; hd
    call display_order_menu

    lea dx, prompt_order_option
    mov ah, 09H
    int 21h

    mov ah, 01H
    int 21h
    sub al, '0'
    cmp al, 1
    JE go_order
    cmp al, 2
    JE go_view_order
    cmp al, 3
    JE go_dlt_order
    cmp al, 4
    JE go_main_menu_order

    call display_newline
    lea dx, invalid_order_option
    call display_string
    call display_newline

    jmp order

go_order:
    call display_newline
    call add_order
    jmp order

go_view_order:
    call display_newline
    call view_order
    jmp order

go_dlt_order:
    call display_newline
    call dlt_order
    jmp order

go_main_menu_order:
    jmp adminMenu

order endp

add_order proc
    call view_movies        
    call display_newline       ; Display the available movies

booking_input_movie_id:
    mov ah,01H ;;must have if not it will skip prompt
    int 21h
    lea dx, movie_option_booking    ; Prompt user to enter a movie ID to book
    call display_string
    lea dx, id_input
    call get_input
    lea si, id_input
    add si, 2
    mov cl, 0
    call display_newline

; Suggested improved version
booking_find_movie:
    XOR CX, CX  ; Clear CX to start from 0

booking_find_movie_loop:
    CMP CL, num_movies
    JGE booking_movie_not_found

    ; Check if movie ID matches
    PUSH CX  ; Save CX before calling compare_input
    LEA DI, movie_id
    MOV AL, 10
    MUL CL
    ADD DI, AX
    CALL compare_input
    POP CX   ; Restore CX after compare_input
    CMP AL, 1
    JE booking_movie_found

    INC CL
    JMP booking_find_movie_loop

booking_movie_found:
    mov movie_index, cl
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI
    CALL book_ticket
    jmp order

booking_movie_not_found:
    call display_newline
    LEA DX, prompt_not_found
    CALL display_string
    call display_newline
    JMP booking_input_movie_id
add_order endp

book_ticket proc
book_ticket_loop:
    call display_newline
    lea dx, prompt_seat_choice
    call display_string

    ; Get user input for seat number (up to two digits)
    lea dx, seats_input    ; Using seats_input as a buffer for seat input
    call get_input

    cmp seats_input+1,2
    jbe convertToNumericBook 
    jmp invalid_seat_input

    convertToNumericBook:
    lea si, seats_input
    add si, 2

    ; Check if the input is a valid seat number (1-72)
    ; Calculate seat number as a numerical value
    xor ah,ah
    mov al, [si]
    sub al, '0'

    cmp seats_input+1,1
    je oneDigitBook
    cmp seats_input+1,2
    je twoDigitBook

    oneDigitBook:
    mov bookSeatNumericValue, al
    jmp continueCheckBook
    twoDigitBook:
    mov cl,10
    mul cl 
    mov bookSeatNumericValue,al
    inc si 
    mov al,[si]
    add bookSeatNumericValue,al
    sub bookSeatNumericValue,'0'
    jmp continueCheckBook

    continueCheckBook:
    mov cx, 72               ; Max seat number
    cmp bookSeatNumericValue, 1
    jb invalid_seat_input
    cmp bookSeatNumericValue, cl
    ja invalid_seat_input

    lea di, booked_seats
    mov al, movie_index       ; Get the movie index
    mov ah, 0                 ; Clear AH for multiplication
    mov cx, 72
    mul cx                    ; Multiply by 72 to get the correct movie offset
    add di, ax                ; DI now points to the start of the current movie's seats

    dec bookSeatNumericValue
    xor ax,ax
    mov al,bookSeatNumericValue
    add di, ax               ; Add seat offset to DI
    mov al,[di]

cmp byte ptr [di], 0      ; Check if the seat is booked
jne seat_already_booked    ; Jump if the seat is already booked

    ; Now, check if the seat has already been selected in this booking session
    lea si, selected_seats
    mov cl, selected_seats_count
    mov bx,0
    jmp check_selected_seats

invalid_seat_input:
    call display_newline
    lea dx, invalid_seat_choice
    call display_string
    call book_ticket

check_selected_seats:
    cmp bx, cx
    jge seat_not_selected      ; Jump if no seat matches in selected seats

    ; Compare seat number with the selected seats
    lea si, selected_seats
    mov al, [si + bx]
    cmp al, bookSeatNumericValue   ; Compare input seat number
    je seat_already_selected    ; Jump if seat is already selected

    inc bx
    jmp check_selected_seats

seat_not_selected:
    ; Store the selected seat in selected_seats array (not in booked_seats yet)
    lea di, selected_seats
    mov al, selected_seats_count
    mov ah, 0
    add di, ax                  ; Calculate the index in selected_seats
    xor ah,ah
    mov al,bookSeatNumericValue
    mov [di], al                ; Store seat number in selected_seats
    inc selected_seats_count    ; Increment selected seats count

    ; Ask if user wants to book another seat
    call display_newline
    lea dx, prompt_another_seat
    call display_string
    mov ah, 01H
    int 21H
    cmp al, 'Y'
    je bookTicket_bookTicket
    cmp al, 'y'
    je bookTicket_bookTicket
    cmp al, 'N'
    je book_ticket_end
    cmp al, 'n'
    je book_ticket_end

seat_already_booked:
    call display_newline
    lea dx, seat_already_booked_prompt
    call display_string
    jmp book_ticket_loop

bookTicket_bookTicket:
    call book_ticket

seat_already_selected:
    call display_newline
    lea dx, seat_already_selected_prompt
    call display_string
    jmp book_ticket_loop

book_ticket_end:
    call display_newline
    lea dx, confirm_booking_prompt
    call display_string
    mov ah, 01H
    int 21H
    cmp al, 'Y'
    je confirm_booking
    cmp al, 'y'
    je confirm_booking
    cmp al, 'N'
    je cancel_booking
    cmp al, 'n'
    je cancel_booking

cancel_booking:
    ; Clear selected seats and reset (if booking is canceled)
    call clear_selected_seats
    ; Reset the seat selection process if the user wants to select seats again
    jmp book_ticket_loop  ; Go back to the seat selection loop

confirm_booking:
    ; Generate a unique booking ID
    lea si, booking_id_format  ; Source (the booking ID template, e.g., "BID000")
    lea di, booking_id         ; Destination (the actual booking ID that will be assigned)
    mov cx, 6                  ; Length of the entire ID (BID + 3 digits)

generate_booking_id_loop:
    mov al, [si]               ; Copy each character from template
    mov [di], al               ; Store it in booking_id
    inc si
    inc di
    loop generate_booking_id_loop

    ; Increment the booking ID counter
    mov al, booking_id_counter
    inc al
    mov booking_id_counter, al

    ; Convert the counter to a three-digit string
    mov ah, 0
    mov bl, 100
    div bl                     ; Divide by 100, quotient in AL, remainder in AH
    add al, '0'                ; Convert hundreds to ASCII
    mov [booking_id + 3], al   ; Store hundreds digit

    mov al, ah                 ; Move remainder to AL
    mov ah, 0
    mov bl, 10
    div bl                     ; Divide by 10, quotient in AL, remainder in AH
    add al, '0'                ; Convert tens to ASCII
    mov [booking_id + 4], al   ; Store tens digit

    add ah, '0'                ; Convert ones to ASCII
    mov [booking_id + 5], ah   ; Store ones digit

     ; Store the selected seats in the booked_seats array
    lea di, booked_seats
    mov al, movie_index
    mov ah, 72
    mul ah
    add di, ax

    ; Mark seats as booked
    mov cl, selected_seats_count
    lea si, selected_seats
mark_seats_loop:
    xor ah,ah
    mov al, [si]
    mov bx, 0
    mov dl,booking_details_count
    inc dl
    add di, ax
    mov [di], dl
    inc si
    loop mark_seats_loop

    ; Store the booking details
    call store_booking_details

    ; Display success message
    call display_newline
    lea dx, booking_confirmed_message
    call display_string
    lea dx, booking_id
    call display_string
    call display_newline

    ; Clear selected seats after confirmation
    call clear_selected_seats
    jmp order

book_ticket endp

store_booking_details proc
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    PUSH SI
    PUSH DI

    ; Calculate the offset for the new booking details
    mov al, booking_details_count
    mov ah, 0
    mov bl, booking_detail_entry_size
    mul bl
    lea di, booking_details_array
    add di, ax

    ; Store the booking ID (6 characters)
    lea si, booking_id
    mov cx, 6
store_booking_id_loop:
    mov al, [si]
    mov [di], al
    inc si
    inc di
    loop store_booking_id_loop

    ; Store the movie ID (10 characters)
    lea si, movie_id
    mov al, movie_index
    mov ah, 0
    mov bl, 10
    mul bl
    add si, ax
    mov cx, 10
store_movie_id_loop:
    mov al, [si]
    mov [di], al
    inc si
    inc di
    loop store_movie_id_loop

    ; Store the selected seats (30 characters)
    lea si, selected_seats
    xor ch,ch
    mov cl, selected_seats_count
store_selected_seats_loop:
    xor ax,ax
    mov dl,' '
    mov al, [si]
    cmp al,9
    ja twoDigitConvert
    add al,'1'
    mov [di],al
    inc di 
    mov [di],dl
    inc di
    inc si
    loop store_selected_seats_loop
    jmp done_store_selected_seat
    twoDigitConvert:
    mov bl,10
    div bl 
    add al,'0'
    add ah,'1'
    mov [di], al
    inc di
    mov [di], ah
    inc di
    mov [di],dl
    inc di
    inc si
    loop store_selected_seats_loop

    done_store_selected_seat:
    ; Increment the booking details count
    inc booking_details_count

    POP DI
    POP SI
    POP DX
    POP CX
    POP BX
    POP AX
    RET
store_booking_details endp

clear_selected_seats proc
    PUSH CX
    PUSH DI

    ; Clear selected_seats array (mark as empty with '$')
    lea di, selected_seats      ; Load address of selected_seats
    mov cx, 72                  ; Assuming a maximum of 72 seats
    mov al, '$'                 ; Character to mark an empty slot
clear_loop:
    mov [di], al                ; Set each element in selected_seats to '$'
    inc di                      ; Move to the next byte
    loop clear_loop             ; Repeat for all 72 seats

    ; Reset selected_seats_count to 0
    mov selected_seats_count, 0

    POP DI
    POP CX
    RET
clear_selected_seats endp

clear_input_buffer proc
    PUSH AX
    PUSH DX
    MOV AH, 0CH
    MOV AL, 0
    INT 21H
    POP DX
    POP AX
    RET
clear_input_buffer endp

view_order proc
    push ax
    push bx
    push cx
    push dx
    push si
    push di

    call display_newline
    lea dx, view_order_header
    call display_string
    call display_newline

    mov tempCount,0
    lea si,booked_seats
    mov cx,720
    checkEmpty:
    mov al,[si]
    cmp al,0
    je skipAdd
    inc tempCount
    skipAdd:
    inc si
    loop checkEmpty

    cmp tempCount, 0
    je no_bookings

    mov cx, 0  ; Initialize counter
    lea si, booking_details_array

view_order_loop:
    mov al,0
    cmp [si+3],al
    je printNextBooking
    cmp cl, booking_details_count
    jge view_order_end

    ; Display Booking Number
    lea dx, booking_number_display
    call display_string
    mov al, cl
    inc al
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h
    call display_newline

    ; Display Booking ID
    lea dx, booking_id_display
    call display_string
    mov di, si
    mov bx, 6
    call display_booking_detail
    call display_newline

    ; Display Movie ID
    lea dx, movie_id_display
    call display_string
    add si, 6
    mov di, si
    mov bx, 10
    call display_booking_detail
    call display_newline

    ; Display Selected Seats
    lea dx, selected_seats_display
    call display_string
    add si, 10
    mov di, si
    mov bx, 30
    call display_booking_detail
    call display_newline

    add si, 30  ; Move to next booking entry
    inc cl
    call display_newline
    jmp view_order_loop

    printNextBooking:
    add si, 46  ; Move to next booking entry
    inc cl
    call display_newline
    jmp view_order_loop
view_order_end:
    jmp view_order_exit

no_bookings:
    lea dx, no_bookings_message
    call display_string
    call display_newline

view_order_exit:
    call display_newline
    lea dx, press_any_key_prompt
    call display_string
    mov ah, 01h
    int 21h

    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret


view_order endp

display_booking_detail proc
    push ax
    push cx
    push dx

    mov cx, bx  ; Set counter to detail length
display_detail_loop:
    mov dl, [di]
    cmp dl, '$'
    je display_detail_end
    mov ah, 02h
    int 21h
    inc di
    loop display_detail_loop

display_detail_end:
    pop dx
    pop cx
    pop ax
    ret
display_booking_detail endp

dlt_order proc
    call display_newline
    lea dx, view_order_header
    call display_string
    call display_newline

    mov tempCount,0
    lea si,booked_seats
    mov cx,720
    checkEmpty2:
    mov al,[si]
    cmp al,0
    je skipAdd2
    inc tempCount
    skipAdd2:
    inc si
    loop checkEmpty2

    cmp tempCount, 0
    je no_bookings2

    mov cx, 0  ; Initialize counter
    lea si, booking_details_array

view_order_loop2:
    mov al,0
    cmp [si+3],al
    je printNextBooking2
    cmp cl, booking_details_count
    jge view_order_end2

    ; Display Booking Number
    lea dx, booking_number_display
    call display_string
    mov al, cl
    inc al
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h
    call display_newline

    ; Display Booking ID
    lea dx, booking_id_display
    call display_string
    mov di, si
    mov bx, 6
    call display_booking_detail
    call display_newline

    ; Display Movie ID
    lea dx, movie_id_display
    call display_string
    add si, 6
    mov di, si
    mov bx, 10
    call display_booking_detail
    call display_newline

    ; Display Selected Seats
    lea dx, selected_seats_display
    call display_string
    add si, 10
    mov di, si
    mov bx, 30
    call display_booking_detail
    call display_newline

    add si, 30  ; Move to next booking entry
    inc cl
    call display_newline
    jmp view_order_loop2

    printNextBooking2:
    add si, 46  ; Move to next booking entry
    inc cl
    call display_newline
    jmp view_order_loop2

view_order_end2:
    jmp check_qualify

no_bookings2:
    lea dx, no_bookings_message
    call display_string
    call display_newline

    call display_newline
    lea dx, press_any_key_prompt
    call display_string
    mov ah, 01h
    int 21h
    call Order
check_qualify:
    cmp booking_details_count, 0
    jne view_order_exit2
    call display_newline
    lea dx, press_any_key_prompt
    call display_string
    mov ah,01H
    int 21h 
    call order
view_order_exit2:
    call display_newline
    lea dx, delete_question
    call display_string
    
    lea dx,deleteInput
    mov ah,0AH
    int 21h
    
    mov al,[deleteInput+2]
    mov al,1
    cmp [deleteInput+1],al
    jne continueDelete
    mov al,'0'
    cmp [deleteInput+2],al
    jne continueDelete
    call order
    continueDelete:
    xor ch,ch
    mov cl,[deleteInput+1]
    cmp cx,2
    ja invalid_order 
    lea si, deleteInput+2
    convertToNumericDelete:
    mov al,[si]
    sub al,'0'
    cmp [deleteInput+1],2
    je twoDigitDelete
    mov deleteBookNumericValue,al
    inc si
    loop convertToNumericDelete
    jmp continueDelete2
    twoDigitDelete:
    mov bl,10
    mul bl
    mov deleteBookNumericValue,al
    inc si
    mov al,[si]
    add deleteBookNumericValue,al
    sub deleteBookNumericValue,'0'
    loop convertToNumericDelete

    continueDelete2:    
    call display_string
    mov al,booking_details_count
    mov dl,deleteBookNumericValue
    cmp dl,al
    ja invalid_order
    jmp deleteOrderConfirmed

    invalid_order:
    lea dx,invalid_order_option
    mov ah,09H
    int 21h
    jmp view_order_exit2

    deleteOrderConfirmed:
    xor bx,bx
    lea si,booking_details_array
    mov bl,deleteBookNumericValue
    mov al,booking_detail_entry_size
    dec bl
    mul bl
    add si,ax
    mov cx,46
    resetingLoop:
    mov al,0
    mov [si],al
    inc si 
    loop resetingLoop

    lea si,booked_seats
    mov cx,720
    resetingLoop2:
    mov al,[si]
    cmp al,deleteBookNumericValue
    jne skipReset
    mov al,0
    mov [si],al
    skipReset:
    inc si
    loop resetingLoop2
    ret
dlt_order endp

display_order_menu proc
    call display_newline
    lea dx, booking_menu1
    mov ah,09h 
    int 21h
    lea dx, booking_menu2
    int 21h
    lea dx, booking_menu3
    int 21h
    lea dx, booking_menu4
    int 21h
    call display_newline

    ret
display_order_menu endp
clearscreen2 proc
    mov ax, 3
    int 10h
    ret
clearscreen2 endp
END MAIN					; end of program
