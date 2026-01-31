.model small
.stack 64

compareBook macro bookID, bookName,author,publishDate, nextBookLabel ;avoid using similar book name
    local compareLoop,displayDetail
    lea si,searchInput+2
    lea di,bookName
    compareLoop:
    mov al,[si]
    mov dl,[di]
    cmp dl,'$'
    je displayDetail
    cmp al,dl
    jne nextBookLabel
    inc si
    inc di
    jmp compareLoop
    
    displayDetail:
    lea dx,search3
    mov ah,09h
    int 21h
    
    lea dx,search4
    mov ah,09h
    int 21h
    
    lea dx,bookID
    int 21h
    
    lea dx,search5
    int 21h
    
    lea dx,bookName
    int 21h
    
    lea dx,search6
    int 21h
    
    lea dx,author
    int 21h
    
    lea dx,search7
    int 21h
    
    lea dx,publishDate
    int 21h
    
    lea dx,new
    int 21h
    
    lea dx,search8
    int 21h
    
    mov ah,01h
    int 21h
    
    call mainMenu
        
endm

compareRent macro bookID, bookName,author,publishDate, nextBookLabel
    local compareLoop,displayDetail,rentDayAsk,errorRentDay,rentConfirm,twoDigitDisplay,backToMenu,confirmRent,endRent,nextBookLabel_jump,skipAddingB
    lea si,rentInput+2
    lea di,bookID
    compareLoop:
    mov al,[si]
    mov dl,[di]
    cmp al,'b'
    jne skipAddingB
    sub al, 32
    skipAddingB:
    cmp dl,'$'
    je displayDetail
    cmp al,dl
    jne nextBookLabel_jump
    inc si
    inc di
    jmp compareLoop
    
    nextBookLabel_jump:
    call nextBookLabel

    displayDetail:
    lea dx,rent2
    mov ah,09h
    int 21h
    
    lea dx,search4
    mov ah,09h
    int 21h
    
    lea dx,bookID
    int 21h
    
    lea dx,search5
    int 21h
    
    lea dx,bookName
    int 21h
    
    lea dx,search6
    int 21h
    
    lea dx,author
    int 21h
    
    lea dx,search7
    int 21h
    
    lea dx,publishDate
    int 21h
    
    lea dx,new
    int 21h
    
    rentDayAsk:
    lea dx,rent4
    mov ah,09h
    int 21h

    mov ah,01h
    int 21h

    cmp al,'0'
    jbe errorRentDay
    cmp al,'7'
    ja errorRentDay
    sub al,'0'
    xor ah,ah
    mov rentDay,al
    mov bl,rentPrice
    mul bl
    mov rentPayment,al  
    jmp rentConfirm
    errorRentDay:
    lea dx,rent5 
    mov ah,09h
    int 21h
    jmp rentDayAsk
    rentConfirm:
    lea dx,rent3 
    mov ah,09h
    int 21h
    
    mov ah,01h
    int 21h

    cmp al,'Y'
    je confirmRent
    cmp al,'y'
    je confirmRent
    cmp al,'N'
    je backToMenu 
    cmp al,'n'
    je backToMenu
    lea dx,main6
    mov ah,09h
    int 21h
    jmp rentConfirm
    backToMenu:
    call mainMenu
    confirmRent:
    lea dx,rent6 
    mov ah,09h
    int 21h
    lea dx,bookName
    int 21h 
    lea dx,rent7 
    int 21h 
    mov dl,rentDay
    add dl,'0'
    mov ah,02h
    int 21h 
    lea dx,rent8 
    mov ah,09h
    int 21h 
    lea dx,rent9
    int 21h
    cmp rentPayment,9 
    ja twoDigitDisplay 
    mov dl,rentPayment
    add dl,'0'
    mov ah,02h
    int 21h
    jmp endRent
    twoDigitDisplay:
    xor ah,ah
    mov al,rentPayment
    mov bl,10 
    div bl  
    mov bl,ah
    mov dl,al
    add dl,'0' 
    mov ah,02h
    int 21h
    mov dl,bl
    add dl,'0'  
    mov ah,02h 
    int 21h
    endRent:
    mov ah,01h
    int 21h
    call mainMenu
endm

clearscreen macro
    mov ax, 3
    int 10h
endm

.data
bookID1 db "B0001$"
bookName1 db "the jungle book$"
author1 db "Rudyard Kipling$"
publishDate1 db "2017$"

bookID2 db "B0002$"
bookName2 db "harry potter$"
author2 db "J.K Rowling$"
publishDate2 db "2013$"

bookID3 db "B0003$"
bookName3 db "to kill a mockingbird$"
author3 db "Harper Lee$"
publishDate3 db "1960$"

bookID4 db "B0004$"
bookName4 db "1984$"
author4 db "George Orwell$"
publishDate4 db "1949$"

bookID5 db "B0005$"
bookName5 db "pride and prejudice$"
author5 db "Jane Austen$"
publishDate5 db "1813$"

bookID6 db "B0006$"
bookName6 db "the catch in the rye$"
author6 db "J.D. Salinger$"
publishDate6 db "1951$"

bookID7 db "B0007$"
bookName7 db "the great gatsby$"
author7 db "F. Scott Fitzgerald$"
publishDate7 db "1925$"

bookID8 db "B0008$"
bookName8 db "moby-dick$"
author8 db "Herman Melville$"
publishDate8 db "1851$"

bookID9 db "B0009$"
bookName9 db "war and peace$"
author9 db "Leo Tolstoy$"
publishDate9 db "1869$"

bookID10 db "B0010$"
bookName10 db "one hundred years of solitude$"
author10 db "Gabriel Garcia Marquez$"
publishDate10 db "1967$"

bookID11 db "B0011$"
bookName11 db "the hobbit$"
author11 db "J.R.R Tolkien$"
publishDate11 db "1937$"

bookID12 db "B0012$"
bookName12 db "brave new world$"
author12 db "Aldous Huxley$"
publishDate12 db "1932$"

bookID13 db "B0013$"
bookName13 db "crime and punishment$"
author13 db "Fyodor Dostoevsky$"
publishDate13 db "1866$"

bookID14 db "B0014$"
bookName14 db "the odyssey$"
author14 db "Homer$"
publishDate14 db "700 BC$"

bookID15 db "B0015$"
bookName15 db "the brothers karamazov$"
author15 db "Fyodor Dostoevsky$"
publishDate15 db "1880$"

;view formatting
view1 db 10,13,"    ** Viewing Book List **$"
view4 db "    Press any key to continue!$"
view5 db " Book ID  ==          Book Name           ==      Author     ==  Publish Date$"
view6 db "===============================================================================$"



;search formatting
search1 db "    ** Searching for Book (Case Sensitive) **$"
search2 db 10,13,"    Enter book name you looking for (0 - Exit): $"
search3 db 10,13,10,13,"    ** From your searching we found: **$"
search4 db 10,13,"    Book ID: $"
search5 db 10,13,"    Book Name: $"
search6 db 10,13,"    Author: $"
search7 db 10,13,"    Published Date: $"
search8 db 10,13,"    Press any key to return to main menu!$"                                              
search9 db 10,13,"    The book you are looking for is not available!$"

;mainmenu formatting
main1 db 10,13,"    ** Main Menu **$"
main2 db 10,13,"    1. View book list$"
main3 db 10,13,"    2. Search for a book$"
main4 db 10,13,"    4. Exit program",10,13,"$"
main5 db 10,13,"    Enter your selection: $"
main6 db 10,13,"    Invalid selection!$"
main7 db 10,13,"    3. Rent Book$"
;input search
searchInput db 50 dup ('$')

;rent 
rent1 db 10,13,"    Enter book ID to rent (0 - Exit): $"
rent2 db 10,13,"    ** Book Rent Confirmation **$"
rent3 db 10,13,"    Are you sure to want to rent this (Y/N)? $"
rent4 db 10,13,"    How many days do you want to rent (Maximum 1 Week)? $"
rent5 db 10,13,"    You cannot rent less than 1 day and more than 7 days!$"
rent6 db 10,13,"    You have successfully rent the book ($"
rent7 db ") for $"
rent8 db " days.$"
rent9 db 10,13,"    You have been charged RM$"
rentPrice db 3
rentDay db 0
rentPayment db 0
rentInput db 50 dup('$')

;other formatting
new db 10,13,"$"

.code
main proc
    mov ax,@data
    mov ds,ax
    
    call mainMenu       
main endp
viewBook proc
    clearscreen
    lea dx,view1
    mov ah,09h
    int 21h
    
    lea dx,new
    int 21h
	
	lea dx,view6
	int 21h
	
	lea dx,new
    int 21h
    
    lea dx,view5
    int 21h
	
	lea dx,new
    int 21h
	
	lea dx,view6
	int 21h
	
	lea dx,new
    int 21h
    
    ; Book 1 display
    ; Set cursor for Book ID at row 5, column 0
    mov ah, 02h
    mov bh, 0
    mov dh, 5
    mov dl, 1
    int 10h
    lea dx,bookID1
    mov ah,09h
    int 21h

    ; Set cursor for Book Name at row 5, column 10
    mov ah, 02h
    mov dh, 5
    mov dl, 12
    int 10h
    lea dx,bookName1
    mov ah,09h
    int 21h

    ; Set cursor for Author at row 5, column 40
    mov ah, 02h
    mov dh, 5
    mov dl, 44
    int 10h
    lea dx,author1
    mov ah,09h
    int 21h

    ; Set cursor for Publish Date at row 5, column 65
    mov ah, 02h
    mov dh, 5
    mov dl, 68
    int 10h
    lea dx,publishDate1
    mov ah,09h
    int 21h
	
    ; Book 2 display
    mov ah, 02h
    mov dh, 6
    mov dl, 1
    int 10h
    lea dx,bookID2
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 6
    mov dl, 12
    int 10h
    lea dx,bookName2
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 6
    mov dl, 44
    int 10h
    lea dx,author2
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 6
    mov dl, 68
    int 10h
    lea dx,publishDate2
    mov ah,09h
    int 21h

    ; Book 3 display
    mov ah, 02h
    mov dh, 7
    mov dl, 1
    int 10h
    lea dx,bookID3
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 7
    mov dl, 12
    int 10h
    lea dx,bookName3
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 7
    mov dl, 44
    int 10h
    lea dx,author3
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 7
    mov dl, 68
    int 10h
    lea dx,publishDate3
    mov ah,09h
    int 21h
	
	; Book 4 display
    mov ah, 02h
    mov dh, 8
    mov dl, 1
    int 10h
    lea dx,bookID4
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 8
    mov dl, 12
    int 10h
    lea dx,bookName4
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 8
    mov dl, 44
    int 10h
    lea dx,author4
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 8
    mov dl, 68
    int 10h
    lea dx,publishDate4
    mov ah,09h
    int 21h
	
	; Book 5 display
    mov ah, 02h
    mov dh, 9
    mov dl, 1
    int 10h
    lea dx,bookID5
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 9
    mov dl, 12
    int 10h
    lea dx,bookName5
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 9
    mov dl, 44
    int 10h
    lea dx,author5
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 9
    mov dl, 68
    int 10h
    lea dx,publishDate5
    mov ah,09h
    int 21h
	
	; Book 6 display
    mov ah, 02h
    mov dh, 10
    mov dl, 1
    int 10h
    lea dx,bookID6
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 10
    mov dl, 12
    int 10h
    lea dx,bookName6
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 10
    mov dl, 44
    int 10h
    lea dx,author6
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 10
    mov dl, 68
    int 10h
    lea dx,publishDate6
    mov ah,09h
    int 21h
	
	; Book 7 display
    mov ah, 02h
    mov dh, 11
    mov dl, 1
    int 10h
    lea dx,bookID7
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 11
    mov dl, 12
    int 10h
    lea dx,bookName7
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 11
    mov dl, 44
    int 10h
    lea dx,author7
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 11
    mov dl, 68
    int 10h
    lea dx,publishDate7
    mov ah,09h
    int 21h
	
	; Book 8 display
    mov ah, 02h
    mov dh, 12
    mov dl, 1
    int 10h
    lea dx,bookID8
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 12
    mov dl, 12
    int 10h
    lea dx,bookName8
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 12
    mov dl, 44
    int 10h
    lea dx,author8
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 12
    mov dl, 68
    int 10h
    lea dx,publishDate8
    mov ah,09h
    int 21h
	
	; Book 9 display
    mov ah, 02h
    mov dh, 13
    mov dl, 1
    int 10h
    lea dx,bookID9
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 13
    mov dl, 12
    int 10h
    lea dx,bookName9
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 13
    mov dl, 44
    int 10h
    lea dx,author9
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 13
    mov dl, 68
    int 10h
    lea dx,publishDate9
    mov ah,09h
    int 21h

	; Book 9 display
    mov ah, 02h
    mov dh, 14
    mov dl, 1
    int 10h
    lea dx,bookID9
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 14
    mov dl, 12
    int 10h
    lea dx,bookName9
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 14
    mov dl, 44
    int 10h
    lea dx,author9
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 14
    mov dl, 68
    int 10h
    lea dx,publishDate9
    mov ah,09h
    int 21h
	
	; Book 10 display
    mov ah, 02h
    mov dh, 15
    mov dl, 1
    int 10h
    lea dx,bookID10
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 15
    mov dl, 12
    int 10h
    lea dx,bookName10
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 15
    mov dl, 44
    int 10h
    lea dx,author10
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 15
    mov dl, 68
    int 10h
    lea dx,publishDate10
    mov ah,09h
    int 21h
	
	; Book 11 display
    mov ah, 02h
    mov dh, 16
    mov dl, 1
    int 10h
    lea dx,bookID11
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 16
    mov dl, 12
    int 10h
    lea dx,bookName11
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 16
    mov dl, 44
    int 10h
    lea dx,author11
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 16
    mov dl, 68
    int 10h
    lea dx,publishDate11
    mov ah,09h
    int 21h
	
	; Book 12 display
    mov ah, 02h
    mov dh, 17
    mov dl, 1
    int 10h
    lea dx,bookID12
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 17
    mov dl, 12
    int 10h
    lea dx,bookName12
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 17
    mov dl, 44
    int 10h
    lea dx,author12
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 17
    mov dl, 68
    int 10h
    lea dx,publishDate12
    mov ah,09h
    int 21h
	
	; Book 13 display
    mov ah, 02h
    mov dh, 18
    mov dl, 1
    int 10h
    lea dx,bookID13
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 18
    mov dl, 12
    int 10h
    lea dx,bookName13
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 18
    mov dl, 44
    int 10h
    lea dx,author13
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 18
    mov dl, 68
    int 10h
    lea dx,publishDate13
    mov ah,09h
    int 21h
	
	; Book 14 display
    mov ah, 02h
    mov dh, 19
    mov dl, 1
    int 10h
    lea dx,bookID14
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 19
    mov dl, 12
    int 10h
    lea dx,bookName14
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 19
    mov dl, 44
    int 10h
    lea dx,author14
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 19
    mov dl, 68
    int 10h
    lea dx,publishDate14
    mov ah,09h
    int 21h
	
	; Book 15 display
    mov ah, 02h
    mov dh, 20
    mov dl, 1
    int 10h
    lea dx,bookID15
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 20
    mov dl, 12
    int 10h
    lea dx,bookName15
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 20
    mov dl, 44
    int 10h
    lea dx,author15
    mov ah,09h
    int 21h

    mov ah, 02h
    mov dh, 20
    mov dl, 68
    int 10h
    lea dx,publishDate15
    mov ah,09h
    int 21h
	
    lea dx,new
    int 21h
	
	lea dx,view6
	int 21h
    
    ret    
viewBook endp
searchBook proc
    clearscreen
    lea dx,search1
    mov ah,09h
    int 21h
    
    lea dx,new
    int 21h
    
    bookInput:
    lea dx,search2
    int 21h
    
    lea dx,searchInput
    mov ah,0Ah
    int 21h
    
    cmp [searchInput+1], 1
    jne compareBook1
    cmp [searchInput+2], '0'
    jne compareBook1 
    call mainMenu
    
    compareBook1:
    compareBook bookID1, bookName1, author1, publishDate1,compareBook2
    compareBook2:
    compareBook bookID2, bookName2, author2, publishDate2,compareBook3
	compareBook3:
    compareBook bookID3, bookName3, author3, publishDate3,compareBook4
	compareBook4:
    compareBook bookID4, bookName4, author4, publishDate4,compareBook5
	compareBook5:
    compareBook bookID5, bookName5, author5, publishDate5,compareBook6
	compareBook6:
    compareBook bookID6, bookName6, author6, publishDate6,compareBook7
	compareBook7:
    compareBook bookID7, bookName7, author7, publishDate7,compareBook8
	compareBook8:
    compareBook bookID8, bookName8, author8, publishDate8,compareBook9
	compareBook9:
    compareBook bookID9, bookName9, author9, publishDate9,compareBook10
	compareBook10:
    compareBook bookID10, bookName10, author10, publishDate10,compareBook11
	compareBook11:
    compareBook bookID11, bookName11, author11, publishDate11,compareBook12
	compareBook12:
    compareBook bookID12, bookName12, author12, publishDate12,compareBook13
	compareBook13:
    compareBook bookID13, bookName13, author13, publishDate13,compareBook14
	compareBook14:
    compareBook bookID14, bookName14, author14, publishDate14,compareBook15
	compareBook15:
    compareBook bookID15, bookName15, author15, publishDate15,bookNotFound
	bookNotFound:
    lea dx,search9
    mov ah,09h
    int 21h
    jmp bookInput            
searchBook endp
rentBook proc
    call viewBook

    rentBookInput:
    lea dx,rent1
    int 21h

    lea dx,rentInput
    mov ah,0ah 
    int 21h 

    cmp [rentInput+1], 1
    jne compareRent1
    cmp [rentInput+2], '0'
    jne compareRent1 
    call mainMenu

    compareRent1:
    compareRent bookID1,bookName1,author1,publishDate1,compareRent2 
    compareRent2:
    compareRent bookID2,bookName2,author2,publishDate2,compareRent3 
    compareRent3:
    compareRent bookID3,bookName3,author3,publishDate3,compareRent4
    compareRent4:
    compareRent bookID4,bookName4,author4,publishDate4,compareRent5
    compareRent5:
    compareRent bookID5,bookName5,author5,publishDate5,compareRent6
    compareRent6:
    compareRent bookID6,bookName6,author6,publishDate6,compareRent7
    compareRent7:
    compareRent bookID7,bookName7,author7,publishDate7,compareRent8
    compareRent8:
    compareRent bookID8,bookName8,author8,publishDate8,compareRent9
    compareRent9:
    compareRent bookID9,bookName9,author9,publishDate9,compareRent10
    compareRent10:
    compareRent bookID10,bookName10,author10,publishDate10,compareRent11
    compareRent11:
    compareRent bookID11,bookName11,author11,publishDate11,compareRent12
    compareRent12:
    compareRent bookID12,bookName12,author12,publishDate12,compareRent13
    compareRent13:
    compareRent bookID13,bookName13,author13,publishDate13,compareRent14
    compareRent14:
    compareRent bookID14,bookName14,author14,publishDate14,compareRent15
    compareRent15:
    compareRent bookID15,bookName15,author15,publishDate15,bookIDNotFound
    bookIDNotFound:
    lea dx,search9
    mov ah,09h
    int 21h
    jmp rentBookInput 
rentBook endp
mainMenu proc
    clearScreen
    lea dx,main1
    mov ah,09h
    int 21h
    
    lea dx,main2
    int 21h
    
    lea dx,main3
    int 21h
    
    lea dx,main7
    int 21h

    lea dx,main4
    int 21h
    
    mainMenuSelection:
    lea dx,main5
    mov ah,09h
    int 21h
    
    mov ah,01h
    int 21h
    
    cmp al,'1'
    je main_view
    cmp al,'2'
    je main_search
    cmp al,'3'
    je main_rent
    cmp al,'4'
    je exit
    lea dx,main6
    mov ah,09h
    int 21h
    jmp mainMenuSelection
    
    main_view:
    call viewBook
    lea dx,new 
    mov ah,09h
    int 21h
    lea dx,view4
    int 21h
    mov ah,01h
    int 21h
    call mainMenu 
    main_search:
    call searchBook 
    main_rent:
    call rentBook
mainMenu endp
exit proc
   mov ax,4c00h
   int 21h 
exit endp
end main
