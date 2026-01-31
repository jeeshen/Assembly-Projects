.MODEL SMALL
.STACK 100
.DATA
	NL DB 0AH,0DH,'$'
;-----------------------------------------VIEW STOCK----------------------------------------------------------------
	VIEW0 DB "+--------------------------------------+", 0DH, 0AH, '$'
	VIEW1 DB "  MODEL ID |   MODEL NAME   |  STOCK   " ,0DH, 0AH, '$'
	VIEW2 DB "    $"
	VIEW3 DB "      | $"
	VIEW4 DB "        | $"
	ID DB 1,2,3,4,5,6
	MODEL1 DB "ZEN 001", '$'
	MODEL2 DB "Z PRO++", '$'
	MODEL3 DB "Z SHOTS", '$'
	MODEL4 DB "Z SMALL", '$'
	MODEL5 DB "Z EOS13", '$'
	MODEL6 DB "ZENVLOG", '$'
	MODELARRAY DW MODEL1, MODEL2, MODEL3, MODEL4, MODEL5, MODEL6
	STOCK DW 1100,1410,999,888,1000,950
	DONTSKIP DB 0
	TEN DW 10
	HUN DW 100
;-------------------------------------------MENU-------------------------------------------------------------------
	CNAME DB "MENU " ,0AH,0DH, "$" 
	TABLE DB "+-----------------------------+", 0DH, 0AH
		  DB "|  Option  |  Description     |", 0DH, 0AH
		  DB "+-----------------------------+", 0DH, 0AH
	      DB "|    1     |  UPDATE STOCK    |", 0DH, 0AH
	      DB "|    2     |  REPORT          |", 0DH, 0AH
	      DB "|    3     |  EXIT            |", 0DH, 0AH
		  DB "+-----------------------------+", 0DH, 0AH, '$'
	ASK DB "Enter your option : $" 
	INPUT DB ?
	
;------------------------------------------UPDATE STOCK----------------------------------------------------------------
	ASKUPDATE DB "1. ADD STOCK ", 0DH, 0AH
	          DB "2. REMOVE STOCK", 0DH, 0AH, '$'
	UPDATE DB ?
	;ID
	ASKID DB "Enter ID: $"
	TYPE_AGAIN DB "Please Type Again$"
	CHOOSEID DB ?
	WHATID DB ?
	;QUANTITY
	ASKQUANTI DB "Enter Quantity: $"
	QUANTITY DW ?
	;INPUT STRING
	STRQUANTI LABEL BYTE
	MAXIN DB 5
	ACTN DB ?
	OUTQUANTI DB 6 DUP('$')
	;TOTAL
	DISTOTAL DB "Total: $"
	DIGITS DB 5 DUP('$')
	TOTAL DW 0
	UPDATETIME DW ?
;-----------------------------------------REPORT--------------------------------------------------------------------
	REPORTID DB 11 DUP (0),"$"
	REPORTIQU DB 11 DUP (0),"$"
	REPORTVIEW DB "+--------------------------------------+----------+", 0DH, 0AH
		       DB "|  MODEL ID |   MODEL NAME   |   TYPE  | QUANTITY |  " ,0DH, 0AH
		       DB "+--------------------------------------+----------+", 0DH, 0AH, '$'
	
	stocktype db 10 dup (0),"$"
add1 db"  Add Stock $"
rem db "Remove Stock$"
optionmain db "add stock or remove stock(1/2):$"
opt db ?
opt1 db ?
OPTITEM DB 10 dup (0), "$"
continue db 'do you want to continue(Y/N):$'
reportmenu db "| EDIT TYPE  |$"
label1 db "|$"
line1 db '+------------------------------------------------------------------------+$'
line2 db ' ----------$'
returnopt db ?
invalidmsg db "invalid option,please enter again...$"
returnmsg db "do you want to return back(Y/N):$"
nl db 10,13,"$"
dontskip db 0 
ten db 10
REMAIN DB ?
STOCK DW 1100,1410,999,888,1000,950
ID DB 1,2,3,4,5,6
MODEL1 DB "ZEN 001", '$'
	MODEL2 DB "Z PRO++", '$'
	MODEL3 DB "Z SHOTS", '$'
	MODEL4 DB "Z SMALL", '$'
	MODEL5 DB "Z EOS13", '$'
	MODEL6 DB "ZENVLOG", '$'
VIEW1 DB "  MODEL ID |   MODEL NAME   |  AMOUNT UPDATED   |  STOCK   |" ,0DH, 0AH, '$'
VIEW2 DB "    $"
VIEW3 DB "      | $"
SPACE8 DB "        |$"
 STRITEMUPD DB "UPDATE RECORD$"
optMODEL DB "ZEN 001(1)$","Z PRO++(2)$", "Z SHOTS(3)$", "Z SMALL(4)$",  "Z EOS13(5)$", "ZENVLOG(6)$"
STROPTION DB "ITEM TO BE UPDATE:$"
amount_updated db 10 dup (0), "$"
STR_AMOUNT_UPDATE DB "Enter amount:$"
	
	
	
.CODE
MAIN PROC
     MOV AX,@DATA
	 MOV DS,AX
	 
	 MOV AH,03H
	 INT 10H
	
GOVIEW:
	 MOV AH, 09H
	 LEA DX, NL
 	 INT 21H
		
	 MOV AH,09H
	 LEA DX,VIEW1
	 INT 21H
	 MOV AH,09H
	 LEA DX,VIEW0
	 INT 21H
	 
	 MOV SI,0
	 MOV DI,0
	 MOV CX,6
	VIEW:
		MOV AH,09H
		LEA DX,VIEW2
		INT 21H
		 ;Display Model ID
		MOV AH, 02H
		MOV DL, ID[SI]
		ADD DL,30H
		INT 21H
		MOV AH,09H
		LEA DX,VIEW3
		INT 21H
		
		MOV AH, 09H
		MOV DX, MODELARRAY[DI]
		INT 21H
		MOV AH,09H
		LEA DX,VIEW4
		INT 21H
;STOCKKKKKKKKKKK
		PUSH CX
		MOV AX,STOCK[DI]
	 
		MOV CX,4
			L1:
			MOV DX,0
			DIV TEN
			PUSH DX
			LOOP L1
		
		MOV DONTSKIP,0
		MOV CX,4
			L2:
			POP DX
			CMP DL,0
			JNE PRINT
			CMP DONTSKIP,1
			JNE SKIP_ZERO
			
				PRINT:
				MOV DONTSKIP,1
				MOV AH,02H
				ADD DL,30H
				INT 21H
				
			SKIP_ZERO:
			LOOP L2
		
		POP CX
		INC SI 
		ADD DI,2
		
		MOV AH, 09H
		LEA DX, NL  
		INT 21H
		
		LOOP VIEW
	
		MOV AH, 09H
		LEA DX, NL
		INT 21H
		
MENU :
	 MOV AH, 09H
	 LEA DX, NL
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,CNAME
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,TABLE
	 INT 21H

ASKMENU:
	 MOV AH,09H
	 LEA DX,ASK
	 INT 21H
	 
	 MOV AH,01H
	 INT 21H
	 SUB AL,30H
	 MOV INPUT,AL
	 
	 MOV AH,09H
	 LEA DX,NL
	 INT 21H
	 
;-----------------------------------------OPTION----------------------------------------------------------------
	 CMP INPUT,1
	 JE UPDATESTOCK
	 CMP INPUT,2
	 JE GOREPORT
	 CMP INPUT,3
	 JE GOFIN
	 
	 MOV AH,09H
	 LEA DX,TYPE_AGAIN
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,NL
	 INT 21H
	 
	 LOOP ASKMENU
		 
GOREPORT:
	 JMP REPORT
	 
GOFIN:
	 JMP FIN


UPDATESTOCK:
	 MOV AH, 09H
	 LEA DX, NL  
	 INT 21H
		
	 MOV AH, 09H
	 LEA DX, NL  
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,ASKUPDATE
	 INT 21H
	 
	 MOV AH,01H
	 INT 21H
	 SUB AL,30H
	 MOV UPDATE,AL
	 
	 MOV AH,09H
	 LEA DX,NL
	 INT 21H
	 
	 MOV CX,10
	 CHECKID:
	 MOV AH,09H
	 LEA DX,ASKID
	 INT 21H
	 
	 MOV AH,01H
	 INT 21H
	 SUB AL,30H
	 MOV CHOOSEID,AL
	 
	 CMP CHOOSEID,1
	 JE ID1
	 CMP CHOOSEID,2
	 JE ID2
	 CMP CHOOSEID,3
	 JE ID3
	 CMP CHOOSEID,4
	 JE ID4
	 CMP CHOOSEID,5
	 JE ID5
	 CMP CHOOSEID,6
	 JE ID6
	 
	 MOV AH,09H
	 LEA DX,NL
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,TYPE_AGAIN
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,NL
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,NL
	 INT 21H
	 
	 INC UPDATETIME
	 
	 LOOP CHECKID

	 ID1:
	 MOV SI,0
	 MOV WHATID,1
	 MOV REPORTID[SI],'1'
	 INC SI
	 JMP CHECKQUANTITY
	 ID2:
	 MOV WHATID,2
	 MOV REPORTID[SI],'2'
	 INC SI
	 JMP CHECKQUANTITY
	 ID3:
	 MOV WHATID,3
	 MOV REPORTID[SI],'3'
	 INC SI
	 JMP CHECKQUANTITY
	 ID4:
	 MOV WHATID,4
	 MOV REPORTID[SI],'4'
	 INC SI
	 JMP CHECKQUANTITY
	 ID5:
	 MOV WHATID,5
	 MOV REPORTID[SI],'5'
	 INC SI
	 JMP CHECKQUANTITY
	 ID6:
	 MOV WHATID,6
	 MOV REPORTID[SI],'6'
	 INC SI
	 JMP CHECKQUANTITY
		
CHECKQUANTITY:
	 MOV TOTAL,0
	 MOV AH,09H
	 LEA DX,NL
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,ASKQUANTI
	 INT 21H
	 
	 MOV AH,0AH
	 LEA DX,STRQUANTI
	 INT 21H
	 
	 MOV AH,09H
	 LEA DX,NL
	 INT 21H
	 
	 MOV CX,2
	 MOV SI,0
	 ASCIITOVAL:
	 MOV AL,OUTQUANTI[SI]
	 SUB AL,30H
	 MOV DIGITS[SI],AL
	 INC SI
	 LOOP ASCIITOVAL
	 
	 MOV CX,2
	 MOV SI,1
	 MOV BX,1
	 CALCTOTAL:
	 MOV AH,0
	 MOV AL,DIGITS[SI]
	 MUL BX
	 ADD TOTAL,AX
	 MOV AX,BX
	 MUL TEN
	 MOV BX,AX
	 DEC SI
	 LOOP CALCTOTAL
	 
	 
	 MOV AH,09H
	 LEA DX,DISTOTAL
	 INT 21H
	 
	 CMP WHATID,1
	 JE STOCK1
	 CMP WHATID,2
	 JE STOCK2
	 CMP WHATID,3
	 JE STOCK3
	 CMP WHATID,4
	 JE STOCK4
	 CMP WHATID,5
	 JE STOCK5
	 CMP WHATID,6
	 JE STOCK6
	 
	 STOCK1:
	 MOV DI,0
	 JMP CHECKINPUT
	 STOCK2:
	 MOV DI,2
	 JMP CHECKINPUT
	 STOCK3:
	 MOV DI,4
	 JMP CHECKINPUT
	 STOCK4:
	 MOV DI,6
	 JMP CHECKINPUT
	 STOCK5:
	 MOV DI,8
	 JMP CHECKINPUT
	 STOCK6:
	 MOV DI,10
	 JMP CHECKINPUT
	 
CHECKINPUT:
	 CMP UPDATE,1
	 JE CALCUADD
	 CMP UPDATE,2
	 JE CALCUREMOVE
	 
	 
CALCUADD: 
	 MOV AX,STOCK[DI]
	 ADD AX,TOTAL
	 MOV STOCK[DI],AX
	 JMP DISPLAY
	 
CALCUREMOVE: 
	 MOV AX,STOCK[DI]
	 SUB AX,TOTAL
	 MOV STOCK[DI],AX
	 JMP DISPLAY
	 
DISPLAY:
	MOV CX,4
		U1:
		MOV DX,0
		DIV TEN
		PUSH DX
		LOOP U1
		
	MOV DONTSKIP,0
	MOV CX,4
		U2:
		POP DX
		CMP DL,0
		JNE PRINTTOTAL
		CMP DONTSKIP,1
		JNE SKIP_ZERO1
			
		PRINTTOTAL:
		MOV DONTSKIP,1
		MOV AH,02H
		ADD DL,30H
		INT 21H
				
	    SKIP_ZERO1:
		LOOP U2
		
		MOV AH, 09H
		LEA DX, NL  
		INT 21H
		
		JMP GOVIEW
	 
;---------------------------------------------------------------REPORT-----------------------------------------------------------------------------------------	 
REPORT:


main1: 
mov si,0
mov di,0
mov bx,0
         jmp update_stock
;move "+" to compare afterward to determine to Add
add_stock:
  mov stocktype[Di],"+"
   
     mov ah,09h
     lea dx,continue
     int 21h
   
     mov ah,01h
     int 21h
     mov opt1,al
   
     mov ah,09h
     lea dx,nl
     int 21h
 inc di
         jmp compare
;move "-" to compare afterward to determine to remove
remove_stock:
  mov stocktype[Di],"-"
   
     mov ah,09h
     lea dx,continue
     int 21h
   
     mov ah,01h
     int 21h
     mov opt1,al
   
     mov ah,09h
     lea dx,nl
     int 21h
 inc di
         jmp compare

update_stock:
MOV SI,0
MOV CX,6
MOV DX,0
MOV AX,0
UPDATE_sTOCK2:
;DISPLAY OPTION TO CHOOSE
    mov ah,09h
      lea dx, LINE2
     int 21h
   
     mov ah,09h
     lea dx, nl
     int 21h
    
     mov ah,02H
  MOV DL,'|'
     int 21h
     mov ah,09h
     lea dx, optMODEL[SI]
     int 21h
	
     mov ah,02H
     MOV DL,'|'
     int 21h 
   
     mov ah,09h
     lea dx, nl
     int 21h
   
  ADD SI,11
         LOOP update_stock2
     mov ah,09h
     lea dx, LINE2
     int 21h
   
     mov ah,09h
     lea dx,nl
     int 21h
;WHICH ITEM TO BE UPDATED
     mov ah,09h
     lea dx,STROPTION
     int 21h
   
     mov ah,01h
     int 21h
  mov OPTITEM[di],al
   
     mov ah,09h
     lea dx,nl
     int 21h

   
CMP OPTITEM[di], '1'
         JNE ITEM2
   
     mov ah,09h
     lea dx, view1
     int 21h
   

     mov ah,09h
     lea dx,VIEW2
     int 21h
   
     mov ah,02h
  mov dl, id[0]
     add dl,30h
     int 21h
   
     mov ah,09h
     lea dx, view3
     int 21h
    
     mov ah,09h
     lea dx,VIEW2
     int 21h
   
     mov ah,09h
     lea dx, MODEL1
     int 21h
   
    	
	 MOV AH, 09H
	 LEA DX, nl 
	 INT 21H

         JMP ADD_OR_REM

JMP_UPDATE:
         JMP update_stock2
ITEM2:
CMP OPTITEM[di], '2'
         JNE ITEM3
  mov ah,09h
     lea dx,optMODEL[11]
     int 21h
         JMP ADD_OR_REM
ITEM3:
CMP OPTITEM[di], '3'
         JNE ITEM4
     mov ah,09h
     lea dx,optMODEL[22]
     int 21h
         JMP ADD_OR_REM
   
ITEM4:
CMP OPTITEM[di], '4'
         JNE ITEM5
     mov ah,09h
     lea dx,optMODEL[33]
     int 21h
         JMP ADD_OR_REM
   
ITEM5:
CMP OPTITEM[di], '5'
         JNE ITEM6
     mov ah,09h
     lea dx,optMODEL[44]
     int 21h
        JMP ADD_OR_REM
ITEM6:  
CMP OPTITEM[di], '6'
         JNE JMP_UPDATE
     mov ah,09h
     lea dx,optMODEL[55]
     int 21h
         JMP ADD_OR_REM

JMP_ADD_STOCK:;跳板
         JMP add_stock
JMP_remove_stock:;跳板
         JMP remove_stock
JMP_UPDATE_STOCK:;跳板
         JMP update_stock;跳板
;let user choose add or remove and amount 
ADD_OR_REM:
  
     mov ah,09h
     lea dx,NL
     int 21h
   
     mov ah,09h
     lea dx,optionmain
     int 21h

     mov ah,01h
     int 21h
  mov opt,al
   
     mov ah,09h
     lea dx,nl
     int 21h
;input amount
     mov ah,09h
	 lea dx,STR_AMOUNT_UPDATE
	 int 21h
			
     MOV AH,01H   
     INT 21H ;INPUT WILL BE STORED IN AL
  SUB AL,30H
     MOV amount_updated[bx],AL
  inc bx
     
     mov ah,09h
     lea dx,nl
     int 21h

;compare to determine where add stock or remove stock   
ADD_OR_REMOVE:
cmp opt,'1'
         je JMP_add_stock
cmp opt,'2'
         je JMP_remove_stock
;compare to determine continue or no   
compare:   
cmp opt1,'Y'
         je JMP_update_stock
cmp opt1,'y'
         je JMP_UPDATE_STOCK
         jmp report_cmp

;display "edit type"
report_cmp:
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,line1
     int 21h
   
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,reportmenu
     int 21h
   
     MOV AH,09H
     LEA DX, VIEW1
     INT 21H
   
     mov ah,09h
     lea dx,line1
     int 21h
; to set up cx and di to display 
compare1:
mov cx,di	
  mov di,0
  mov bx,0
   
; compare to let system know to display add or remove  
compare11:
cmp stocktype[di],'+'
         je disadd
cmp stocktype[di],'-'
         je JMP_disrem2
         jmp return
;display add string and added item
disadd:
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,label1
     int 21h
   
     mov ah,09h
     lea dx,add1
     int 21h
   
     mov ah,09h
     lea dx,label1
     int 21h
   
cmp OPTITEM[di], '1'
         JNE DIS_MODEL2
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[0]
     ADD DL,30H
     int 21h

     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   
     mov ah,09h
     lea dx, MODEL1
     int 21h
   
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
 
   
         JMP DISADD_REST

JMP_disrem2:;跳板
         JMP JMP_disrem1
DIS_MODEL2:
cmp optitem[di], '2'
         JNE DIS_MODEL3
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[1]
     ADD DL,30H
     int 21h
  
     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   
     mov ah,09h
     lea dx, MODEL2
     int 21h
   
     mov ah,09h
     LEA dX, SPACE8
     INT 21H

   
         JMP DISADD_REST
JMP_compare11:
mov si,0
         jmp compare11
DIS_MODEL3:
cmp optitem[di], '3'
         JNE dis_MODEL4
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[2]
     ADD DL,30H
     int 21h
  
     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   
     mov ah,09h
     lea dx, MODEL3
     int 21h
   
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         JMP DISADD_REST
 
DIS_MODEL4:
cmp optitem[di], '4'
         JNE DIS_MODEL5
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[3]
     ADD DL,30H
     int 21h
  
     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   
     mov ah,09h
     lea dx, MODEL4
     int 21h
   
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         JMP DISADD_REST
JMP_disrem1: ;跳板
        JMP disrem
DIS_MODEL5:
cmp optitem[di], '5'
         JNE DIS_MODEL6
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[4]
     ADD DL,30H
     int 21h
  
     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   
     mov ah,09h
     lea dx, MODEL5
     int 21h
   	
	 mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         JMP DISADD_REST

   
DIS_MODEL6:
cmp optitem[di], '6'
         JNE ITEMUPD
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[5]
     ADD DL,30H
     int 21h
  
     mov ah,09h
     LEA dX, VIEW3
     INT 21H

     mov ah,09h
     lea dx, MODEL6
     int 21h
   
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         jmp DISADD_REST
 
ITEMUPD:
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,STRITEMUPD
     int 21h
;display rest of the add 
DISADD_REST:
     mov ah,02h
     mov dl, amount_updated[bx]
     add dl,30h
     int 21h
   
  inc bx
   
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,line1
     int 21h
   
  inc di
JMP_COMPARE111: ;跳板
         JMP JMP_compare11
   

 
disrem: ;display Remove
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,label1
     int 21h
   
     mov ah,09h
     lea dx,rem
     int 21h
   
     mov ah,09h
     lea dx,label1
     int 21h
;to check which item chosen 
cmp OPTITEM[di], '1'
         JNE DISREM_MODEL2
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[0]
     ADD DL,30H
     int 21h
   
   
   
     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   

     mov ah,09h
     lea dx, MODEL1
     int 21h
   
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         JMP DISREM_REST
   

   
   
DISREM_MODEL2:
cmp optitem[di], '2'
         JNE DISREM_MODEL3
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[1]
     add dl,30h
     int 21h
   
  
   
     mov ah,09h
     LEA dX, VIEW3
     INT 21H

   
     mov ah,09h
     lea dx, MODEL2
     int 21h
      
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         JMP DISREM_REST

JMPREM_compare11:
         jmp JMP_compare111
DISrem_MODEL3:
cmp optitem[di], '3'
         JNE disREM_MODEL4
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[2]
     add dl,30h
     int 21h
   
   
   
     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   
     mov ah,09h
     lea dx, MODEL3
     int 21h
   
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         JMP DISREM_REST



DISrem_MODEL4:
cmp optitem[di], '4'
         JNE DISREM_MODEL5
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[3]
     add dl,30h
     int 21h
   
  
   
     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   
     mov ah,09h
     lea dx, MODEL4
     int 21h
      
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         JMP disrem_REST
JMP_UPDATESTOCK:
         JMP update_stock
DISrem_MODEL5:
cmp optitem[di], '5'
         JNE DISREM_MODEL6
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[4]
     add dl,30h
     int 21h
   
  
   
     mov ah,09h
     LEA dX, VIEW3
     INT 21H
   
     mov ah,09h
     lea dx, MODEL5
     int 21h
      
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         JMP DISREM_REST
 
DISrem_MODEL6:
     cmp optitem[di], '6'
     JNE ITEMREMUPD
   
     mov ah,09h
     LEA dX, VIEW2
     INT 21H
   
     mov ah,02h
     mov dl, id[5]
     add dl,30h
     int 21h

     mov ah,09h
     LEA dX, VIEW3
     INT 21H

     mov ah,09h
     lea dx, MODEL6
     int 21h
      
     mov ah,09h
     LEA dX, SPACE8
     INT 21H
   
         jmp DISREM_REST
	  
update_stock1: ;跳板
         jmp JMP_UPDATESTOCK
 
ITEMREMUPD:
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,STRITEMUPD
     int 21h

;display rest of ther remove item
DISREM_REST:

     mov ah,02h
     mov dl,amount_updated[bx]
     add dl,30h
     int 21h
   
  inc bx
   
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,line1
     int 21h
   
  inc di
         JMP JMPREM_compare11

;ask whether to return or not 		 
return:
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,returnmsg
     int 21h
   
     mov ah,01h
     int 21h
     mov returnopt,al
   
     mov ah,09h
     lea dx,nl
     int 21h
 ; compare to determine to return or not   
cmp returnopt,"Y"
         je update_stock1
cmp returnopt,"y"
         je update_stock1
cmp returnopt,"N"
         je exit_program
cmp returnopt,"n"
         je exit_program
         jmp invalid
;display invalid
invalid:
     mov ah,09h
     lea dx,nl
     int 21h
   
     mov ah,09h
     lea dx,invalidmsg
     int 21h
   
         jmp return

	
	 
	 
	

FIN: 
	 MOV AX,4C00H
	 INT 21H
MAIN ENDP
END MAIN