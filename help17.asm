.MODEL SMALL
.STACK 200H
.DATA
; Login and menu messages
msg1 db 10,13,"----- Login ----$"
msg2 db 0dh,0ah, "Enter your staff ID (5 to 10 characters): $"
msg3 db 0dh,0ah, "Enter your password (5 to 10 characters): $"
msg4 db 0dh,0ah, "Invalid input. Please try again.$"

menuMsg db 10,13,"------ Main Menu ------$"
menuOpt1 db 0dh,0ah, "1. Book processing$"
menuOpt2 db 0dh,0ah, "2. Book managing$"
menuOpt3 db 0dh,0ah, "3. Book viewing$"
menuOpt4 db 0dh,0ah, "4. Generating report$"
menuOpt5 db 0dh,0ah, "5. Logout$"
menuOpt6 db 0dh,0ah, "6. Logout$"
menuChoiceMsg db 0dh,0ah, "Choose an option (1-6): $"
invalidChoiceMsg db 0dh,0ah, "Invalid choice. Please select between 1 and 5.$"

; Book Processing messages
bookProcessingMsg db 0dh,0ah, "---- Book processing ----$"
processingopt1 db 0dh,0ah, "1. Borrowing$"
processingopt2 db 0dh,0ah, "2. Returning$"
processingopt3 db 0dh,0ah, "3. Exit to main menu$"
processingOptMsg db 0dh,0ah, "Choose an option (1-3): $"

; Borrowing messages
borrowMsg db 0dh,0ah, "---- Borrowing a book ----$"
borrowMemberIDMsg db 0dh,0ah, "Enter Member ID: $"
borrowBookISBNMsg db 0dh,0ah, "Enter Book ISBN: $"
borrowSuccessMsg db 0dh, 0ah, "Book borrowed successfully!", '$'
noborrow db 10,13,'No book available for booking$'
borrowcount db 0 
borrowtotal db 0,0,0,0,0
borrowenter db 10,13,'Enter book number you wish to borrow (0-Exit): $'

; Returning messages
returnenter db 10,13,'Enter book number you wish to return (0-Exit): $'
returnMsg db 0dh,0ah, "---- Returning a book ----$"
returnMemberIDMsg db 0dh,0ah, "Enter Member ID: $"
returnBookAmountMsg db 0dh,0ah, "Enter number of books to return: $"
returnBookISBNMsg db 0dh,0ah, "Enter Book ISBN: $"
lateReturnMsg db 0dh,0ah, "Was the book returned late? (Y/N): $"
daysLateMsg db 0dh,0ah, "Enter number of days late: $"
memberTypeMsg db 0dh,0ah, "Enter member type (N/P): $"
totalPriceMsg db 0dh,0ah, "Total amount due: RM$"
cashReceivedMsg db 0dh,0ah, "Enter cash received: $"
cashReturnMsg db 0dh,0ah, "Cash to return to member: RM$"
returncount db 0 
returntotal db 0,0,0,0,0 
noreturn db 10,13,'No book available for return$'
successret db 10,13,'Book returned successfully!$'
; Buffers for user input
returnMemberID          db 10 dup(0)  ; Buffer for Member ID
bookAmount              db 10 dup(0)  ; Buffer for number of books
returnBookISBN          db 10 dup(0)  ; Buffer for Book ID
lateReturn              db 2 dup(0)    ; Buffer for late return input
daysLate                db 10 dup('$')   ; Buffer for days late
memberType              db 10 dup(0)   ; Buffer for member type
totalPrice              db 10 dup(0)   ; Buffer for total amount due
cashReceived            db 10 dup('$')   ; Buffer for cash received
cashReturn              db 10 dup(0)   ; Buffer for cash to return

; Book Managing messages
bookManagingMsg db 0dh,0ah, "---- Book managing ----$"
managingopt1 db 0dh,0ah, "1. Adding$"
managingopt2 db 0dh,0ah, "2. Deleting$"
managingopt3 db 0dh,0ah, "3. Main Menu$"
managingOptMsg db 0dh,0ah, "Choose an option (1-3): $"

; Adding book messages
addMsg db 0dh,0ah, "---- Adding a book ----$"
addISBNMsg db 0dh,0ah, "Please enter the book ISBN: $"
addTitleMsg db 0dh,0ah, "Please enter the book title: $"
addAuthorMsg db 0dh,0ah, "Please enter the book author: $"
addQuantityMsg db 0dh,0ah, "Please enter the book quantity: $"
addDateMsg db 0dh,0ah, "Please enter the added date (DD/MM/YYYY): $"
addSuccessMsg db 0dh,0ah, "Book added successfully!$"

maxRecords EQU 10                ; Maximum number of records
recordSize EQU 10                ; Size of each field (e.g., ISBN, Title)

bookISBN db maxRecords * recordSize dup(0)     ; Array to store ISBNs
bookTitle db maxRecords * recordSize dup(0)    ; Array to store titles
bookAuthor db maxRecords * recordSize dup(0)   ; Array to store authors

bookISBNBuffer db recordSize dup(0)            ; Temporary buffer for ISBN input
bookTitleBuffer db recordSize dup(0)           ; Temporary buffer for Title input
bookAuthorBuffer db recordSize dup(0)          ; Temporary buffer for Author input

; Deleting book messages
deleteMsg db 0dh,0ah, "---- Deleting a book ----$"
deleteISBN db 10,13,'Book ISDBN: $'
deletetitle db 10,13,'Book Title: $'
deleteauthor db 10,13,'Book Author: $'
deletenumber db 10,13,'Book Number: $'
deleteISBNMsg db 0dh,0ah, "Please enter the book ISBN to delete: $"
deleteConfirmMsg db 0dh,0ah, "Are you sure you want to delete this book? (Y/N): $"
deleteSuccessMsg db 0dh,0ah, "Book deleted successfully!$"
nodelete db 10,13,'No book available to delete$'
deletetotal db 0,0
deleteenter db 10,13,'Enter book number you wish to delete (0- Exit): $'

; Book Viewing messages
bookViewingMsg db 0dh,0ah, "---- Book Viewing ----$"
viewingOpt1 db 0dh,0ah, "1. Search a book$"
viewingOpt2 db 0dh,0ah, "2. Main Menu$"
viewingOptMsg db 0dh,0ah, "Choose an option (1-2): $"
searchbookname db 0dh,0ah, "Enter the book title to search: $"
displayRecordMsg db 0dh,0ah, "Displaying book records...$"
searchresult db 10,13,'From searching we found:$'
searchinput db 40 dup('$')  ; Buffer to store Member ID input
nosearch db 10,13,'No books found!$'
; Sample book records: Each book has 3 fields: ISBN, Title, Author
bookisdn1 db "978-3-16-148410-0$"
booktitle1 db "Book One$"
bookauthor1 db "Author A$"

bookisdn2 db "978-1-61-729045-9$"
booktitle2 db "Book Two$"
bookauthor2 db "Author B$"

bookisdn3 db "978-1-61-724445-9$"
booktitle3 db "Book Three$"
bookauthor3 db "Author C$"

bookisdn4 db 40 dup ('$')
booktitle4 db 40 dup ('$')
bookauthor4 db 40 dup ('$')

bookisdn5 db 40 dup ('$')
booktitle5 db 40 dup ('$')
bookauthor5 db 40 dup ('$')

msg_found db "Book found: ", 0
msg_not_found db "Book not found.", 0
msg_full db "Library is full.", 0
newline db 10,13,'$'

; Generating Report messages
reportMsg db 0dh,0ah, "---- Generating Report ----$"
reportOption1 db 0dh,0ah, "1. Book Borrow Times$"
reportOption2 db 0dh,0ah, "2. Main Menu$"
reportOptMsg db 0dh,0ah, "Choose an option (1-2): $"
listNotReturnedMsg db 0dh,0ah, "Listing all books not yet returned...$"
pressany db 10,13,'Press any key to return$'
reportMsg2 db 0dh,0ah, "---- Borrow Report ----$"
reportmsg3 db 10,13,'Borrow Times: $'

staffID db 11 dup('$')  ; Buffer for staff ID (10 chars + null terminator)
password db 11 dup('$')  ; Buffer for password (10 chars + null terminator)

max_records equ 10          ; Maximum number of book records
record_size equ 100                ; Size of each book record (ISBN + title + author)
input_isbn db 20 dup ('$')         ; Buffer for ISBN input
input_title db 50 dup ('$')         ; Buffer for Title input
input_author db 50 dup ('$')        ; Buffer for Author input
book_status db 0,0,0,2,2
bookcount db 0
deletecount db 0 
borrow_data db 0,0,0,0,0
max_book db 10,13,'You cannot have more than 2 books!$'
invalidchoice db 10,13,'Invalid choice!$'
latedays dw 0 
userprice db 0
totalpayment dw 0
totalpaymentcent dw 0
tempnum dw 0 
balance dw 0
balancecent dw 0
multiply db 1,10,100
bookprice db 4
.CODE 
MAIN PROC
    MOV AX, @DATA 
    MOV DS, AX

StartInput:
    ; Print login header
    LEA DX, msg1        
    MOV AH, 09H
    INT 21H

InputStaffID:
        ; Input staff ID
    LEA DX, msg2        
    MOV AH, 09H
    INT 21H

    ; Read staff ID
    MOV AH, 0AH
    LEA DX, staffID
    INT 21H

    ; Validate staff ID length
    MOV AL, staffID[1] ; Get length of input
    CMP AL, 5          ; Check if length is at least 5
    JL InvalidInput
    CMP AL, 10         ; Check if length is at most 10
    JG InvalidInput

InputPassword:
    ; Input password
    LEA DX, msg3
    MOV AH, 09H
    INT 21H

    ; Read password
    MOV AH, 0AH
    LEA DX, password
    INT 21H

    ; Validate password length
    MOV AL, password[1] ; Get length of input
    CMP AL, 5           ; Check if length is at least 5
    JL InvalidInput
    CMP AL, 10          ; Check if length is at most 10
    JG InvalidInput

    ; Proceed to main menu
    JMP MainMenu

InvalidInput:
    ; Print invalid input message
    LEA DX, msg4
    MOV AH, 09H
    INT 21H
    JMP StartInput

MainMenu:
    ; Print main menu
    LEA DX, menuMsg
    MOV AH, 09H
    INT 21H
    LEA DX, menuOpt1
    MOV AH, 09H
    INT 21H
    LEA DX, menuOpt2
    MOV AH, 09H
    INT 21H
    LEA DX, menuOpt3
    MOV AH, 09H
    INT 21H
    LEA DX, menuOpt4
    MOV AH, 09H
    INT 21H
    LEA DX, menuOpt5
    MOV AH, 09H
    INT 21H

    ; Read menu choice
    LEA DX, menuChoiceMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'          ; Convert from ASCII to integer

    ; Check menu choice
    CMP AL, 1
    JE BookProcessing
    CMP AL, 2
    JE Main_BookManaging
    CMP AL, 3
    JE Main_BookViewing
    CMP AL, 4
    JE Main_GeneratingReport
    CMP AL, 5
    JE Main_Logout
    JMP InvalidMenuChoice

Main_BookManaging:
    jmp BookManaging

Main_BookViewing:
    jmp BookViewing

Main_GeneratingReport:
    jmp GeneratingReport

Main_Logout:
    jmp StartInput
InvalidMenuChoice:
    ; Print invalid choice message
    LEA DX, invalidChoiceMsg
    MOV AH, 09H
    INT 21H
    JMP MainMenu

BookProcessing:
    ; Print book processing menu
    LEA DX, bookProcessingMsg
    MOV AH, 09H
    INT 21H
    LEA DX, processingopt1
    MOV AH, 09H
    INT 21H
    LEA DX, processingopt2
    MOV AH, 09H
    INT 21H
    LEA DX, processingopt3
    MOV AH, 09H
    INT 21H

    ; Read processing choice
    LEA DX, processingOptMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'

    CMP AL, 1
    JE BorrowingBook
    CMP AL, 2
    JE BookProcessing_ReturningBook
    CMP AL, 3
    JMP MainMenu
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp BookProcessing

BookProcessing_ReturningBook:
    jmp ReturningBook

BorrowingBook:
    ; Handle borrowing a book 
    mov borrowcount,0
    mov borrowtotal[0],0
    mov borrowtotal[1],0
    mov borrowtotal[2],0
    mov borrowtotal[3],0
    mov returntotal[4],0

    LEA DX, borrowMsg
    MOV AH, 09H
    INT 21H
    
    cmp book_status[0],0 
    je printBorrow 
    cmp book_status[1],0 
    je printBorrow 
    cmp book_status[2],0 
    je printBorrow 
    cmp book_status[3],0 
    je printBorrow 
    cmp book_status[4],0 
    je printBorrow 
    lea dx,noborrow
    mov ah,09h 
    int 21h 
    jmp BookProcessing

    printBorrow:
    cmp book_status[0],0
    jne borrowbook2  
    inc borrowcount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,borrowcount
    mov borrowtotal[0],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn1
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle1
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor1
    int 21h
    lea dx,newline
    int 21h

    cmp book_status[1],0
    jne borrowbook3

    borrowbook2:
    cmp book_status[1],0
    jne borrowbook3  
    inc borrowcount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,borrowcount
    mov borrowtotal[1],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor2
    int 21h
    lea dx,newline
    int 21h

    cmp book_status[2],0
    jne borrowbook4

    borrowbook3:
    cmp book_status[2],0
    jne borrowbook4
    inc borrowcount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,borrowcount
    mov borrowtotal[2],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn3
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle3
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor3
    int 21h
    lea dx,newline
    int 21h

    cmp book_status[3],0
    jne borrowbook5

    borrowbook4:
    cmp book_status[3],0
    jne borrowbook5
    inc borrowcount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,borrowcount
    mov borrowtotal[3],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn4+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle4+2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor4+2
    int 21h
    lea dx,newline
    int 21h

    cmp book_status[4],0
    jne askBorrowBook

    borrowbook5:
    cmp book_status[4],0
    jne askBorrowBook
    inc borrowcount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,borrowcount
    mov borrowtotal[4],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn5+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle5+2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor5+2
    int 21h
    lea dx,newline
    int 21h

    askBorrowBook:
    lea dx,borrowenter
    mov ah,09h 
    int 21h 

    mov ah,01h 
    int 21h 
    sub al,'0'

    cmp al,0
    jl nochoiceborrow
    cmp al,borrowcount 
    ja nochoiceborrow
    jmp checkborrow

    nochoiceborrow:
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h
    jmp askBorrowBook
    
    checkborrow_BookProcessing:
    jmp BookProcessing

    checkborrow:
    cmp al,0
    je checkborrow_BookProcessing
    mov bx,0 
    searchBorrow:
    cmp borrowtotal[bx],al
    je borrowbook6 
    inc bx 
    jmp searchBorrow

    borrowbook6:
    cmp bx,0
    je bookbor1 
    cmp bx,1
    je bookbor2
    cmp bx,2
    je bookbor3
    cmp bx,3
    je bookbor4
    mov book_status[4],1 
    lea dx,borrowSuccessMsg
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    inc borrow_data[4]
    jmp BookProcessing

    bookbor1:
    mov book_status[0],1 
    lea dx,borrowSuccessMsg
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    inc borrow_data[0]
    jmp BookProcessing

    bookbor2:
    mov book_status[1],1 
    lea dx,borrowSuccessMsg
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    inc borrow_data[1]
    jmp BookProcessing

    bookbor3:
    mov book_status[2],1 
    lea dx,borrowSuccessMsg
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    inc borrow_data[2]
    jmp BookProcessing

    bookbor4:
    mov book_status[3],1 
    lea dx,borrowSuccessMsg
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    inc borrow_data[3]
    jmp BookProcessing

ReturningBook:
    mov returncount,0
    mov returntotal[0],0
    mov returntotal[1],0
    mov returntotal[2],0
    mov returntotal[3],0
    mov returntotal[4],0

    LEA DX, returnMsg
    MOV AH, 09H
    INT 21H
    
    cmp book_status[0],1
    je printReturn 
    cmp book_status[1],1
    je printReturn 
    cmp book_status[2],1
    je printReturn 
    cmp book_status[3],1
    je printReturn 
    cmp book_status[4],1
    je printReturn 
    lea dx,noreturn
    mov ah,09h 
    int 21h 
    jmp BookProcessing

    printReturn:
    cmp book_status[0],1
    jne returnbook2  
    inc returncount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,returncount
    mov returntotal[0],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn1
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle1
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor1
    int 21h
    lea dx,newline
    int 21h

    cmp book_status[1],1
    jne returnbook3

    returnbook2:
    cmp book_status[1],1
    jne returnbook3  
    inc returncount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,returncount
    mov returntotal[1],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor2
    int 21h
    lea dx,newline
    int 21h

    cmp book_status[2],1
    jne returnbook4

    returnbook3:
    cmp book_status[2],1
    jne returnbook4
    inc returncount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,returncount
    mov returntotal[2],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn3
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle3
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor3
    int 21h
    lea dx,newline
    int 21h

    cmp book_status[3],1
    jne returnbook5

    returnbook4:
    cmp book_status[3],1
    jne returnbook5
    inc returncount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,returncount
    mov returntotal[3],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn4+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle4+2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor4+2
    int 21h
    lea dx,newline
    int 21h

    cmp book_status[4],1
    jne askReturnBook

    returnbook5:
    cmp book_status[4],1
    jne askReturnBook
    inc returncount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,returncount
    mov returntotal[4],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn5+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle5+2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor5+2
    int 21h
    lea dx,newline
    int 21h

    askReturnBook:
    lea dx,returnenter
    mov ah,09h 
    int 21h 

    mov ah,01h 
    int 21h 
    sub al,'0'

    cmp al,0
    jl nochoicereturn
    cmp al,returncount 
    ja nochoicereturn
    jmp checkreturn

    nochoicereturn:
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h
    jmp askReturnBook
    
    checkreturn_BookProcessing:
    jmp BookProcessing

    checkreturn:
    cmp al,0
    je checkreturn_BookProcessing
    mov bx,0 
    searchreturn:
    cmp returntotal[bx],al
    je returnbook6 
    inc bx 
    jmp searchreturn

    returnbook6:
    cmp bx,0
    je bookret1 
    cmp bx,1
    je bookret2
    cmp bx,2
    je bookret3
    cmp bx,3
    je bookret4
    mov book_status[4],0
    jmp ProcessLateReturn

    bookret1:
    mov book_status[0],0
    jmp ProcessLateReturn

    bookret2:
    mov book_status[1],0
    jmp ProcessLateReturn

    bookret3:
    mov book_status[2],0
    jmp ProcessLateReturn

    bookret4:
    mov book_status[3],0
    jmp ProcessLateReturn

ProcessLateReturn:
    lea dx,lateReturnMsg
    mov ah,09h 
    int 21h 

    mov ah,01h 
    int 21h 

    cmp al,'Y'
    je ProcessLateReturn2
    cmp al,'y'
    je ProcessLateReturn2
    cmp al,'N'
    je jump_BookProcessing
    cmp al,'n'
    je jump_BookProcessing
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    jmp ProcessLateReturn

    jump_BookProcessing:
    lea dx,successret
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    jmp bookProcessing

    ProcessLateReturn2:
    LEA DX, daysLateMsg
    MOV AH, 09H
    INT 21H

    MOV AH, 0AH
    LEA DX, daysLate
    INT 21H

    lea si,daysLate+2 
    mov cl,daysLate+1 
    call STRING_TO_NUMBER 
    cmp tempnum,0 
    je ProcessLateReturn2
    mov ax,tempnum 
    mov tempnum,0 
    mov latedays,ax

    inputmembertype:
    LEA DX, memberTypeMsg
    MOV AH, 09H
    INT 21H
    mov ah,01h 
    int 21h 

    cmp al,'N'
    je addnormal 
    cmp al,'n'
    je addnormal 
    cmp al,'P'
    je addpremium 
    cmp al,'p'
    je addpremium
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    jmp inputmembertype

    addpremium:
    mov userprice,50 

    ;first calculation
    addnormal:
    mov ax,latedays 
    mov bx,1 
    mul bx  
    mov totalpayment,ax  

    ;second calculation
    xor ah,ah
    mov al,bookprice
    add totalpayment, ax
    mov totalpaymentcent, 0

    ;third calculation
    cmp userprice,0
    je skipdiscount
    xor dx,dx
    mov ax,totalpayment 
    xor bh,bh
    mov bl,userprice 
    mul bx 
    mov bx,100
    div bx
    mov totalpayment,ax 
    mov totalpaymentcent,dx

    skipdiscount:
    lea dx,totalPriceMsg
    mov ah,09H
    int 21h 

    mov ax,totalpayment 
    call PRINT_NUMBER 
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,totalpaymentcent
    call PRINT_NUMBER 

    cashreceiveinput:
    lea dx,cashReceivedMsg
    mov ah,09H
    int 21h 

    lea dx,cashReceived
    mov ah,0ah 
    int 21h 

    lea si,cashReceived+2 
    mov cl,cashReceived+1 
    call STRING_TO_NUMBER 
    cmp tempnum,0
    je cashreceiveinput

    ;fourth calculation
    mov cx,0
    mov ax,tempnum
    mov tempnum,0
    mov bx,totalpayment
    inc bx
    cmp ax,bx
    jl cashreceiveinput
    cmp totalpaymentcent,0
    je skipdeductcent
    dec ax
    mov cx,100 
    sub cx,totalpaymentcent
    skipdeductcent:
    sub ax, totalpayment
    mov balance, ax
    mov balancecent,cx

    lea dx,cashReturnMsg
    mov ah,09h 
    int 21h 

    mov ax,balance 
    call PRINT_NUMBER
    mov dl,'.'
    mov ah,02h 
    int 21h 
    mov ax,balancecent
    call PRINT_NUMBER 
    lea dx,successret
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    jmp bookProcessing

BookManaging:
    ; Print book managing menu
    LEA DX, bookManagingMsg
    MOV AH, 09H
    INT 21H
    LEA DX, managingopt1
    MOV AH, 09H
    INT 21H
    LEA DX, managingopt2
    MOV AH, 09H
    INT 21H
    LEA DX, managingopt3
    MOV AH, 09H
    INT 21H

    ; Read managing choice
    LEA DX, managingOptMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'

    CMP AL, 1
    JE AddingBook
    CMP AL, 2
    JE JMP_DeletingBook
    CMP AL, 3
    je BookManaging_Main
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp bookManaging

BookManaging_Main:
    jmp MainMenu
JMP_DeletingBook:
    jmp DeletingBook

AddingBook:
    cmp bookcount,2
    jl AskAddBook
    lea dx,max_book 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp BookManaging

    AddingBook_addBook:
    jmp addBook
    
    AskAddBook:
    cmp bookisdn4[2],'$'
    jne AddingBook_addBook
    
    LEA DX, addMsg
    MOV AH, 09H
    INT 21H

    addenterisbn1:
    LEA DX, addISBNMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 0AH
    LEA DX, bookisdn4
    INT 21H
    cmp bookisdn4+1,0
    je addenterisbn1
    
    cmp bookisdn4[5],'-'
    jne addenterisbn1
    cmp bookisdn4[7],'-'
    jne addenterisbn1
    cmp bookisdn4[10],'-'
    jne addenterisbn1
    cmp bookisdn4[17],'-'
    jne addenterisbn1
    cmp bookisdn4+1,18
    ja addenterisbn1

    addentertitle1:
    LEA DX, addTitleMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 0AH
    LEA DX, booktitle4
    INT 21H
    cmp booktitle4+1,0
    je addentertitle1

    addenterauthor1:
    LEA DX, addAuthorMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 0AH
    LEA DX, bookauthor4
    INT 21H
    cmp bookauthor4+1,0
    je addenterauthor1

    inc bookcount 
    mov book_status[3],0

    LEA DX, addSuccessMsg
    MOV AH, 09H
    INT 21H
    mov ah,01h 
    int 21h
    JMP BookManaging

    addBook:
    LEA DX, addMsg
    MOV AH, 09H
    INT 21H

    addenterisbn2:
    LEA DX, addISBNMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 0AH
    LEA DX, bookisdn5
    INT 21H
    cmp bookisdn5+1,0
    je addenterisbn2

    cmp bookisdn5[5],'-'
    jne addenterisbn2
    cmp bookisdn5[7],'-'
    jne addenterisbn2
    cmp bookisdn5[10],'-'
    jne addenterisbn2
    cmp bookisdn5[17],'-'
    jne addenterisbn2
    cmp bookisdn5+1,18
    ja addenterisbn2

    addentertitle2:
    LEA DX, addTitleMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 0AH
    LEA DX, booktitle5
    INT 21H
    cmp booktitle5+1,0
    je addentertitle2

    addenterauthor2:
    LEA DX, addAuthorMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 0AH
    LEA DX, bookauthor5
    INT 21H
    cmp bookauthor5+1,0
    je addenterauthor2

    inc bookcount 
    mov book_status[4],0

    LEA DX, addSuccessMsg
    MOV AH, 09H
    INT 21H
    mov ah,01h 
    int 21h
    JMP BookManaging

DeletingBook:
    ; Handle deleting a book 
    mov deletecount,0
    mov deletetotal[0],0
    mov deletetotal[1],0
    LEA DX, deleteMsg
    MOV AH, 09H
    INT 21H

    cmp bookcount,0
    jne deletebook
    lea dx,nodelete 
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp BookManaging

    deletebook:
    cmp bookisdn4[2],'$'
    je deletebook2 
    inc deletecount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,deletecount
    mov deletetotal[0],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn4+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle4+2 
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor4+2 
    int 21h
    lea dx,newline
    int 21h

    cmp bookisdn5[2],'$'
    je deletebook3

    deletebook2:
    inc deletecount
    lea dx,deletenumber 
    mov ah,09h 
    int 21h
    mov dl,deletecount
    mov deletetotal[1],dl
    add dl,'0'
    mov ah,02h 
    int 21h
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn5+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle5+2 
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor5+2 
    int 21h
    lea dx,newline
    int 21h

    deletebook3:
    lea dx,deleteenter
    mov ah,09h 
    int 21h 

    mov ah,01h 
    int 21h 
    sub al,'0'

    cmp al,0
    jl nochoicedelete
    cmp al,deletecount 
    ja nochoicedelete
    jmp checkdelete

    nochoicedelete:
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h
    jmp deletebook3
    
    checkdelete_BookManaging:
    jmp BookManaging

    checkdelete:
    cmp al,0
    je checkdelete_BookManaging
    mov bx,0 
    searchDelete:
    cmp deletetotal[bx],al
    je deleteBook4 
    inc bx 
    jmp searchDelete

    deleteBook4:
    cmp bx,1
    je deleteBookData1 

    mov cx,40 
    lea si,bookisdn4 
    resetBook1:
    mov al,'$'
    mov [si],al  
    inc si
    loop resetBook1

    mov cx,40 
    lea si,booktitle4 
    resetBook2:
    mov al,'$'
    mov [si],al  
    inc si
    loop resetBook2

    mov cx,40 
    lea si,bookauthor4 
    resetBook3:
    mov al,'$'
    mov [si],al  
    inc si
    loop resetBook3

    lea dx,deleteSuccessMsg
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    mov book_status[3],2
    dec bookcount
    jmp BookManaging

    deleteBookData1:
    mov cx,40 
    lea si,bookisdn5
    resetBook4:
    mov al,'$'
    mov [si],al  
    inc si
    loop resetBook4

    mov cx,40 
    lea si,booktitle5
    resetBook5:
    mov al,'$'
    mov [si],al  
    inc si
    loop resetBook5

    mov cx,40 
    lea si,bookauthor5
    resetBook6:
    mov al,'$'
    mov [si],al  
    inc si
    loop resetBook6

    lea dx,deleteSuccessMsg
    mov ah,09h 
    int 21h 
    mov ah,01H
    int 21h 
    mov book_status[4],2
    dec bookcount
    jmp BookManaging

ConfirmDelete:
    ; Logic to delete the book (dummy for now)
    LEA DX, deleteSuccessMsg
    MOV AH, 09H
    INT 21H
    JMP BookManaging

BookViewing:
    ; Print book viewing menu
    LEA DX, bookViewingMsg
    MOV AH, 09H
    INT 21H
    LEA DX, viewingOpt1
    MOV AH, 09H
    INT 21H
    LEA DX, viewingOpt2
    MOV AH, 09H
    INT 21H

    ; Read viewing choice
    LEA DX, viewingOptMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'

    CMP AL, 1
    JE SearchBook
    CMP AL, 2
    je BookViewing_MainMenu
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp BookViewing

BookViewing_MainMenu:
jmp MainMenu

SearchBook:
    lea dx,searchbookname
    mov ah,09h 
    int 21h 

    lea dx,searchinput
    mov ah,0ah 
    int 21h 

    lea dx,searchresult
    mov ah,09h 
    int 21h 

    lea si,searchinput+2 
    lea di,booktitle1
    xor ch,ch
    mov cl,searchinput+1
    comparebookloop1:
    mov al,[si]
    cmp [di],al
    jne comparebook2 
    inc si 
    inc di   
    loop comparebookloop1
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn1
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle1
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor1
    int 21h
    lea dx,pressany
    int 21h
    mov ah,01h 
    int 21h 
    jmp bookViewing 

    comparebook2:
    lea si,searchinput+2 
    lea di,booktitle2
    xor ch,ch
    mov cl,searchinput+1
    comparebookloop2:
    mov al,[si]
    cmp [di],al
    jne comparebook3
    inc si 
    inc di   
    loop comparebookloop2
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor2
    int 21h
    lea dx,pressany
    int 21h
    mov ah,01h 
    int 21h 
    jmp bookViewing

    comparebook3:
    lea si,searchinput+2 
    lea di,booktitle3
    xor ch,ch
    mov cl,searchinput+1
    comparebookloop3:
    mov al,[si]
    cmp [di],al
    jne comparebook4
    inc si 
    inc di   
    loop comparebookloop3
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn3
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle3
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor3
    int 21h
    lea dx,pressany
    int 21h
    mov ah,01h 
    int 21h 
    jmp bookViewing

    comparebook4:
    lea si,searchinput+2 
    lea di,booktitle4+2
    xor ch,ch
    mov cl,searchinput+1
    comparebookloop4:
    mov al,[si]
    cmp [di],al
    jne comparebook5
    inc si 
    inc di   
    loop comparebookloop4
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn4+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle4+2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor4+2
    int 21h
    lea dx,pressany
    int 21h
    mov ah,01h 
    int 21h 
    jmp bookViewing

    comparebook5:
    lea si,searchinput+2 
    lea di,booktitle5+2
    xor ch,ch
    mov cl,searchinput+1
    comparebookloop5:
    mov al,[si]
    cmp [di],al
    jne nosearchfound
    inc si 
    inc di   
    loop comparebookloop5
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn5+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle5+2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor5+2
    int 21h
    lea dx,pressany
    int 21h
    mov ah,01h 
    int 21h 
    jmp bookViewing

    nosearchfound:
    lea dx,nosearch
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp bookViewing

GeneratingReport:
    ; Print generating report menu
    LEA DX, reportMsg
    MOV AH, 09H
    INT 21H
    LEA DX, reportOption1
    MOV AH, 09H
    INT 21H
    LEA DX, reportOption2
    MOV AH, 09H
    INT 21H

    ; Read report option choice
    LEA DX, reportOptMsg
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    SUB AL, '0'

    CMP AL, 1
    JE ListBooksNotReturned
    CMP AL, 2
    JE GeneratingReport_MainMenu
    lea dx,invalidchoice
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h 
    jmp GeneratingReport

GeneratingReport_MainMenu:
jmp mainMenu

ListBooksNotReturned:
    lea dx,reportmsg2 
    mov ah,09h 
    int 21h 

    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn1
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle1
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor1
    int 21h
    lea dx,reportmsg3
    int 21h 
    mov dl,borrow_data[0]
    add dl,'0'
    mov ah,02h 
    int 21h 
    lea dx,newline
    mov ah,09h 
    int 21h 
    
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor2
    int 21h
    lea dx,reportmsg3
    int 21h 
    mov dl,borrow_data[1]
    add dl,'0'
    mov ah,02h 
    int 21h 
    lea dx,newline
    mov ah,09h 
    int 21h 

    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn3
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle3
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor3
    int 21h
    lea dx,reportmsg3
    int 21h 
    mov dl,borrow_data[2]
    add dl,'0'
    mov ah,02h 
    int 21h 
    lea dx,newline
    mov ah,09h 
    int 21h 

    cmp bookisdn4[2],'$'
    je printreport1 
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn4+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle4+2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor4+2
    int 21h
    lea dx,reportmsg3
    int 21h 
    mov dl,borrow_data[3]
    add dl,'0'
    mov ah,02h 
    int 21h 
    lea dx,newline
    mov ah,09h 
    int 21h

    mov ah,01H
    int 21h

    printreport1:
    cmp bookisdn5[2],'$'
    je printreport2
    lea dx,deleteISBN
    mov ah,09h 
    int 21h 
    lea dx,bookisdn5+2
    int 21h 
    lea dx,deletetitle
    int 21h 
    lea dx,booktitle5+2
    int 21h
    lea dx,deleteauthor
    int 21h 
    lea dx,bookauthor5+2
    int 21h
    lea dx,reportmsg3
    int 21h 
    mov dl,borrow_data[4]
    add dl,'0'
    mov ah,02h 
    int 21h 
    lea dx,newline
    mov ah,09h 
    int 21h

    printreport2:
    lea dx,pressany
    mov ah,09h 
    int 21h 
    mov ah,01h 
    int 21h
    jmp GeneratingReport
Logout:
    ; Print logout message and exit
    LEA DX, msg_not_found
    MOV AH, 09H
    INT 21H
    ; Exit program
    MOV AX, 4C00H
    INT 21H

MAIN ENDP
;fifth calculation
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
    xor cx, cx    
    mov bx, 10

PN_DIVIDE_LOOP:
    xor dx, dx
    div bx         
    push dx         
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
;sixth calculation
STRING_TO_NUMBER proc
    xor ax, ax     
    xor bx, bx      
    xor ch,ch
    dec cx
    lea di,MULTIPLY
    add di,cx
STN_SKIP_SPACES:
    lodsb
    cmp al, ' '
    je STN_SKIP_SPACES
    cmp al, 0Dh 
    je STN_DONE
    cmp al, 0Ah  
    je STN_DONE
    dec si       
STN_LOOP:
    lodsb           
    cmp al, 13      
    je STN_DONE
    cmp al, 10   
    je STN_DONE
    cmp al, '0'
    jb STN_INVALID
    cmp al, '9'
    ja STN_INVALID
    sub al, '0'     
    mov bl,[di]
    mul bl          
    add TEMPNUM, AX      
    dec di
    jmp STN_LOOP

STN_INVALID:
    xor ax, ax
    ret

STN_DONE:
    mov ax, bx   
    ret
STRING_TO_NUMBER endp
END MAIN


   
