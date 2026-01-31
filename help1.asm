.model small
.stack 64

printBookDetail macro bookID, bookName, author, publishDate 
    lea dx,view2
    mov ah,09h
    int 21h
    
    lea dx,bookID
    int 21h
    
    lea dx,view3
    int 21h
    
    lea dx,bookName
    int 21h
    
    lea dx,view3
    int 21h
    
    lea dx,author
    int 21h
    
    lea dx,view3
    int 21h
    
    lea dx,publishDate
    int 21h
endm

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
clearscreen macro
    mov ax, 3
    int 10h
endm

.data
;book 1 details
bookID1 db "B0001$"
bookName1 db "The Jungle Book$"
author1 db "Rudyard Kipling$"
publishDate1 db "03-09-2017$"

bookID2 db "B0002$"
bookName2 db "Harry Potter$"
author2 db "J.K Rowling$"
publishDate2 db "05-03-2013$"

;view formatting
view1 db 10,13,"    ** Viewing Book List **$"
view2 db 10,13,"    $"
view3 db " - $"
view4 db "    Press any key to continue!$"
view5 db "    Book ID - Book Name - Author - Publish Date$"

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
main4 db 10,13,"    3. Exit program",10,13,"$"
main5 db 10,13,"    Enter your selection: $"
main6 db 10,13,"    Invalid selection!$"

;input search
searchInput db 50 dup ('$')
    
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
    
    lea dx,view5
    int 21h
    
    printBookDetail bookID1,bookName1,author1,publishDate1
    printBookDetail bookID2,bookName2,author2,publishDate2
    
    lea dx,new
    int 21h
    
    lea dx,view4
    int 21h
    
    mov ah,01h
    int 21h
    call mainMenu     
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
    compareBook bookID2, bookName2, author2, publishDate2,bookNotFound 
    bookNotFound:
    lea dx,search9
    mov ah,09h
    int 21h
    jmp bookInput            
searchBook endp
mainMenu proc
    clearScreen
    lea dx,main1
    mov ah,09h
    int 21h
    
    lea dx,main2
    int 21h
    
    lea dx,main3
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
    je exit
    lea dx,main6
    mov ah,09h
    int 21h
    jmp mainMenuSelection
    
    main_view:
    call viewBook
    main_search:
    call searchBook 
mainMenu endp
exit proc
   mov ax,4c00h
   int 21h 
exit endp
end main
