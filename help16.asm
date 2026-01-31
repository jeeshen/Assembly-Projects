TITLE	ASSIGNMENT      LOGIN LOGOUT FOR FOOD ORDERING SYSTEM

.MODEL  SMALL
.STACK  100                                                                                        ; stack segment
.DATA                                                                                              ; data segment

		newline 	DW 0d0aH, "$"					                               ; newline characters
		divisor 	DB 10
		quotient 	DB 0
		remainder 	DB 0

		;---Welcome header
		welcome			DB                0DH, 0AH, "     _      __ ___ _    ____ ___  __  __ ___	"
						DB                0DH, 0AH, "    | | /| / / __/ /  / ___/ __ \/  |/  / __/	"
						DB                0DH, 0AH, "    | |/ |/ / _// /__/ /__/ /_/ / /|_/ / _/  	"
						DB                0DH, 0AH, "    |__/|__/___/____/\___/\____/_/  /_/___/  	", "$"

		;---logo 
		logo			      DB                0DH, 0AH
						DB                0DH, 0AH, "             ___                ___  "
						DB                0DH, 0AH, "            (o o)              (o o) "
						DB                0DH, 0AH, "           (  V  ) Quick Eats (  V  )"
						DB                0DH, 0AH, "           --m-m----------------m-m--"
						DB                0DH, 0AH, "$"

		;---main Page 
		loginMenu		      DB		      0DH, 0AH
						DB			0DH, 0AH, "            Welcome to QUICK EATS !" 
						DB                0DH, 0AH, "             +-----------------+"
                                    DB                0DH, 0AH, "  	     | 1. LOG IN       |"
                                    DB                0DH, 0AH, "  	     | 2. REGISTER     |"
                                    DB                0DH, 0AH, "  	     +-----------------+"
                                    DB                0DH, 0AH, "            Enter Your Option(1-2) > $"
    	      choosen                 DB                ?
            nextline                DB                0DH, 0AH, "$"
            failmsg                 DB                0DH, 0AH, "            Please enter only [1-2]!$" 
            numofGuestO	DB 0
	      numofReg	DB 0
            numofLogin  DB 0

		 ;---register page
            regPage                 DB                0DH, 0AH, "    Welcome to Register Page!"
                                    DB                0DH, 0AH
                                    DB                0DH, 0AH, "    Please Fill in all the details to register.$"
            rgt1                    DB                0DH, 0AH, "    Please enter your name : $"
            rgt2                    DB                0DH, 0AH, "    Please enter your IC number without including(-) : $"
            rgt3                    DB                0DH, 0AH, "    Please enter your Phone Number without including(-) : $"
            rgt4                    DB                0DH, 0AH, "    Please enter your Password in any 8 or above alphanumeric symbols : $"
            rgt5                    DB                0DH, 0AH, "    Your Name is $"
            rgt6                    DB                0DH, 0AH, "    Your ic number is $"
            rgt7                    DB                0DH, 0AH, "    Your Phone Number is $"
            rgt8                    DB                0DH, 0AH, "    Your Password is $"
            rgt9                    DB                0DH, 0AH, "    Register Successful! Press any to log in. $"
            rgt10                   DB                0DH, 0AH, "    Fail to register. Press any to register again. $"
            confirmrgt              DB                0DH, 0AH, "    Please comfirm your details. "
                                    DB                0DH, 0AH, "    Do you confirm to register ? [Y=yes, N=no] :$. "
            wronginsert             DB                0DH, 0AH, "    Please key in just Y or N !!$. "
            wrongname               DB                0DH, 0AH, "    Please key in 3 word or above !!$. "
            wrongic                 DB                0DH, 0AH, "    Please key in just 12 numbers!!$. "
            wrongphone              DB                0DH, 0AH, "    Please key in just 10/11 numbers!!$. "
            wrongpass               DB                0DH, 0AH, "    Please key in 8 or above as password!!$. "
            choosergt               DB                ?
            conf		            DB                          "    Do you want to confirm(Y=yes|N=no)? ", "$"
	      eromsgconf	            DB                          "    Please enter Y or N only!!$"

            namelist                label byte
            maxname                 DB                20
            actname                 DB                ?
            nameinput               DB                20 DUP("$")

            iclist                  label byte
            maxic                   DB                13
            actic                   DB                ?
            icinput                 DB                20 DUP("$")

            phonelist               label byte
            maxphone                DB                12
            actphone                DB                ?
            phoneinput              DB                20 DUP("$")

            passlist                label byte
            maxpass                 DB                20
            actpass                 DB                ?
            passinput               DB                20 DUP("$")

            ;---login page
            loginLogo               DB                0DH, 0AH
                                    DB                0DH, 0AH, "             _                _         "
                                    DB                0DH, 0AH, "            | |    ___   __ _(_)_ __    "
                                    DB                0DH, 0AH, "            | |   / _ \ / _` | | '_ \   "
                                    DB                0DH, 0AH, "            | |__| (_) | (_| | | | | |  "
                                    DB                0DH, 0AH, "            |_____\___/ \__, |_|_| |_|  "
                                    DB                0DH, 0AH, "                        |___/          $" 

            logPage                 DB                 0DH, 0AH, "            Welcome to Login Page!"
                                    DB                 0DH, 0AH
                                    DB                 0DH, 0AH, "    Please Fill in the IC number and Password to Login.$"
            lgn1                    DB                 0DH, 0AH, "    Please enter your IC number(without [-])  :$"
            lgn2                    DB                 0DH, 0AH, "    Please enter your Password  :$"
            lgn3                    DB                 0DH, 0AH, "    Wrong IC Number! Please press any to login again!$"
            lgn4                    DB                 0DH, 0AH, "    Wrong Password! Please press any to login agin!$"
            validate                DB                 0DH, 0AH, "    Login Successul!$"
            lgnnum                  DB                 ?

            UserI                   label byte
            maxI                    DB                20
            actI                    DB                ?
            inputI                  DB                20 DUP("$")

            UserP                   label byte
            maxP                    DB                20
            actP                    DB                ?
            inputP                  DB                20 DUP("$")

            ;--- Customer menu
            CustomerMenu	      DB                0DH, 0AH, "             +-----------------------+"
                                    DB                0DH, 0AH, "  	     | 1. Order Food & Drink |"
                                    DB                0DH, 0AH, "  	     | 2. Log Out            |"
                                    DB                0DH, 0AH, "  	     +-----------------------+"
	             	            DB                0DH, 0AH, "            Enter Your Option(1-2) > $"
            input		            DB	            ?
            chk1n2		      DB	            0DH, 0AH, "    Invalid input, please only enter [1-]!$"

            ;---Order menu
		orderMenu 		      DB                0DH, 0AH, "            .__________________."
			                  DB                0DH, 0AH, "            |___ORDER OPTION___|"
			                  DB                0DH, 0AH, "            |  1. Burger       |"
			                  DB                0DH, 0AH, "            |  2. Drink        |"
			                  DB                0DH, 0AH, "            |  3. Exit         |"
			                  DB                0DH, 0AH, "            '------------------'", "$"
	      ostate		      DB                0DH, 0AH, "    Please enter your option : $"
	      onum		          DB                ?
	      eromsgorder		  DB                0DH, 0AH, "    Please enter only [1-3]! $"

            ;--- burger Menu

            burgerMenuList          db                "     ___                                              _..----.._       ", 10, 13 
                                    db                "    (  _ \                                          .'     o    '.     ", 10, 13
                                    db                "    | (_) )_   _ _ __   __    __  _ __             /   o       o  \    ", 10, 13
                                    db                "    |  _ (( ) ( )  __)/ _  \/ __ \  __)           |o        o     o|   ", 10, 13
                                    db                "    | (_) ) (_) | |  ( (_) |  ___/ |              /'-.._o     __.-'\   ", 10, 13
                                    db                "    (____/ \___/(_)   \__  |\____)_)              \      `````     /   ", 10, 13
                                    db                "                     ( )_) |                      |``--........--'`|   ", 10, 13
                                    db                "                      \___/                        `'-------------'`   ", 10, 13
                                    db                "           __________________________________________", 10, 13
                                    db                "          |________________________|____Price(RM)____|", 10, 13 ,"$"                     
            bur1                    db                "          | B1. Beef Burger    --------   7.20       |", 10, 13 ,"$"
            bur2                    db                "          | B2. Chicken Burger --------   6.80       |", 10, 13 ,"$"
            bur3                    db                "          | B3. Pork Burger    --------   8.40       |", 10, 13 ,"$"
            bur4                    db                "          | B4. Lamb Burger    --------   10.90      |", 10, 13 ,"$"
            bur5                    db                "          | B5. Veggie Burger  --------   5.10       |", 10, 13 
                                    db                "          -------------------------------------------", 10, 13, "$"
            fprice		      		db                7, 6, 8, 10, 5 
	      	fpriceD		      		db                20, 80, 40, 90, 10          
            optionBurger            db                "    Enter your choice and amount (max amount is 9, 0 to skip): $"
            bnum		            db                1, 2, 3, 4, 5
	      	bqty		            db                5 DUP (0)                                                                                     
            addOn		            db                "    Do you want to add on(Y=yes|N=no)? $"
	      	eromsgf		      		db                "    Please enter input from 1 to 5 only!! $"
            input1		      		db                1
      

      ;--- Drink Menu
      ;----------Drink Menu

      ;----------Drink Menu

      drinkMenu                     DB      "           ______                              __                   /           " 
                                    DB      "          |   _   \   __ ___   __    __ ___   |  |              .--/--.         "
                                    DB      "          | |   \  | |  '__ | (__)  |  '__ \  |  | ___          | '-' |         " 
                                    DB      "          | |    | | |  |     |  |  |  | |  | |  |/  /          |     |         "
                                    DB      "          | | _ /  | |  |     |  |  |  | |  | |     <           |     |         " 
                                    DB      "          |______ /  |__|     |__|  |__| |__| |__|\__\          | ___ |         "

				            		DB      10,13,"          .________________________________________________________. "
  				            		DB      10,13,"          |_______________________________________|___Price (RM)___|$"
      drink1	      				DB      10,13,"          |  D1. Ice Lemon Tea                    |      7.80      |$"
      drink2			     		DB      10,13,"          |  D2. Ice Chocolate                    |      11.20     |$"
      drink3			      		DB      10,13,"          |  D3. Soft Drinks                      |      3.00      |$"
      drink4			      		DB      10,13,"          |  D4. Juice                            |      8.90      |$" 
      drink5			      		DB      10,13,"          |  D5. Coffee                           |      9.70      |"
  			            			DB      10,13,"          .--------------------------------------------------------.",10,13,'$'

      dsqty			            DW      5   DUP (100)
      QTYDH			            DB	  	4 DUP (0)
      QTYD			            DB	  	4 DUP (0)
      dprice		            DB      7, 11, 3, 8, 9
      dpriceD		            DB      80, 20, 00, 90, 70
      optionDrink			   	DB      "    Enter your choice and amount (max amount is 9, 0 to skip): $"
      dnum			            DB      1, 2, 3, 4, 5
      dqty			            DB      5 DUP (0)
      eromsgd		            DB      "    Please enter input from 1 to 5 only!! $"
	  bsmsg						DB 		"    Press any key to return...$"

      ;--- Order
      orderList		            DB      "        .__________________.", 0DH, 0AH
			                  DB      "        |_______Order______|", 0DH, 0AH
			                  DB      "        | 1. Make Payment  |", 0DH, 0AH
			                  DB      "        | 2. Cancel order  |", 0DH, 0AH
			                  DB      "        '------------------'", "$"
	mstate		            DB      "    Enter module option : $"
	mnum		                  DB ?
	eromsgm		            DB      "    Please enter input 1 or 2 only!! $"

      ;--- data for payment
	payment		            DB      "        ._________________________________________________________________.", 0dH, 0aH
			                DB      "        |_____________________________PAYMENT_____________________________|", 0dH, 0aH
			            	DB      "        |-----------------ITEMS-----------------|---Qty---|-Subtotal (RM)-|", 0dH, 0aH, "$"
	space1		            DB      "        |    $"
	subTf		            DW 3 DUP (0)
	subTDf		            Dw 3 DUP (0)
	subTb		            DW 4 DUP (0)
	subTDb		            Dw 4 DUP (0)
	space2		            DB      "        |$"
	space3		            DB      "     |$"
	space4                  DB      "   |    $"
	paymentL	                  DB      "        '-----------------------------------------------------------------'", 0dH, 0aH, "$"
	SSTstate	                  DB      "                                          SST(5%) : RM   $"
	SSTTax		            DB    5																											; 5%
	SST		                DB 		0
	SSTD		            DB 0
	round16		            DB     		  "-0.01", 0dH, 0aH, "$"
	round27		            DB      "-0.02", 0dH, 0aH, "$"
	round38		            DB      "+0.02", 0dH, 0aH, "$"
	round49		            DB      "+0.01", 0dH, 0aH, "$"
	round50		            DB      " 0.00", 0dH, 0aH, "$"
	totalstate	            DB      "                                            TOTAL : RM  $"
	total		                  DW 0
	totalD		            DW 0
	cashstate	                  DB "Enter Cash amount : RM $"
	cashIN		            DB 4 DUP ("$")
	cashIND		            DB 2 DUP (0)
	cash		                  DW 0
	cashD		                  DB 0
	eromsgc		            DB "    Please enter in the format of RM xxx.xx !", 0dH, 0aH, "$"
	eromsgc1	                  DB "    Insufficient amount of cash has been entered. Please enter again.", 0dH, 0aH, "$"
	errcount	                  DB 0
	chgstate	                  DB "    Change : RM $"
	change		            DW 0
	changeD		            DB 0
	ten						DB	10
	hundred					DB	100
	paymentE	                  DB "       \Thank you for coming/", 0dH, 0aH
			                  DB "   \Please come again next time./", 0dH, 0aH, "$"
	btmenu		            DB "     Press any to proceed...... $"

	burn1 db 'B1. Beef Burger                    |    $'
	burn2 db 'B2. Chicken Burger                 |    $'
	burn3 db 'B3. Pork Burger                    |    $'
	burn4 db 'B4. Lamb Burger                    |    $'
	burn5 db 'B5. Veggie Burger                  |    $'

	drinkn1 db 'D1. Ice Lemon Tea                  |    $'
	drinkn2 db 'D2. Ice Chocolate                  |    $'
	drinkn3 db 'D3. Soft Drinks                    |    $'
	drinkn4 db 'D4. Juice                          |    $'
	drinkn5 db 'D5. Coffee                         |    $'
;----------------------------------------------------------------------------------------------------------------------

.CODE                                                                               ; code segment

    MAIN 	PROC	FAR

	MOV	AX , @DATA
	MOV 	DS , AX

	;MOV		AH , 0																	; set video model
	;MOV		AL , 2																	; set row cols 80 * 26
	;INT 10H


mainPage:

	mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H

	mov ah, 09h
      lea dx, welcome
      int 21h

      mov ah, 09h
      lea dx, logo
      int 21h

      mov ah, 09h
      lea dx, loginMenu
      int 21h

      mov ah, 01h
      int 21h
      mov choosen, al

	mov ah, 09h
	lea dx, nextline
	int 21h

      CMP choosen, "1"
      JE lgnPage
      CMP choosen, "2"
      JE registerPage1
      CMP choosen, "3"
      JE wrongNum

wrongNum:

      mov ah, 09h
      lea dx, failmsg
      int 21h

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov ah, 01h
      int 21h

      jmp mainPage


lgnPage:
      JMP loginPage

registerPage1:
      JMP registerPage


;--- register page

registerPage:

      mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H

      mov ah, 09h
      lea dx, regPage
      int 21h

      mov ah, 09h
      lea dx, nextline
      int 21h

nameRegis:

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov nameinput, 0
      mov ah, 09h
      lea dx, rgt1
      int 21h

      mov ah, 0Ah
      lea dx, namelist
      int 21h

      JMP validatename

validatename:
  
      je goodname
      je nameRegis

goodname:

      mov al, actname
      cmp al, 3
      jl errorname
      jge icRegis

errorname:

      mov ah, 09h
      lea dx, wrongname
      int 21h
      
      jmp nameRegis

icRegis:

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov icinput, 0
      mov ah, 09h
      lea dx, rgt2
      int 21h

      mov ah, 0Ah
      lea dx, iclist
      int 21h

      JMP validateic

validateic:

      je goodic
      je icRegis

goodic:

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov al, actic 
      cmp al, 12
      jl erroric
      jge phoneRegis

erroric:

      mov ah, 09h
      lea dx, wrongic
      int 21h

      jmp icRegis

phoneRegis:

      mov phoneinput, 0
      mov ah, 09h
      lea dx, rgt3
      int 21h

      mov ah, 0Ah
      lea dx, phonelist
      int 21h

      JMP validatephone

validatephone:

     
      je goodphone
      je phoneRegis

goodphone:

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov al, actphone
      cmp al, 10
      jl errorphone
      jge passRegis

errorphone:

      mov ah, 09h
      lea dx, wrongphone
      int 21h

      jmp phoneRegis


passRegis:


      mov passinput, 0
      mov ah, 09h
      lea dx, rgt4
      int 21h

      mov ah, 0Ah
      lea dx, passlist
      int 21h

      JMP validatepass

validatepass:

      je goodpass
      je passRegis

goodpass:


      mov ah, 09h
      lea dx, nextline
      int 21h

      mov al, actpass
      cmp al, 8
      jl errorpass
      jge checkdetails

errorpass:

      mov ah, 09h
      lea dx, wrongpass
      int 21h

      jmp passRegis


checkdetails:

      mov ah, 09h
      lea dx, nextLine
      int 21h

      mov ah, 09h
      lea dx, rgt5
      int 21h

      mov ah, 09h
      lea dx, nameinput
      int 21h

      mov ah, 09h
      lea dx, rgt6
      int 21h

      mov ah, 09h
      lea dx, icinput
      int 21h

      mov ah, 09h
      lea dx, rgt7
      int 21h

      mov ah, 09h
      lea dx, phoneinput
      int 21h

      mov ah, 09h
      lea dx, rgt8
      int 21h

      mov ah, 09h
      lea dx, passinput
      int 21h

      mov ah, 09h
      lea dx, nextline
      int 21h

      JMP makeconfirm

makeconfirm:

      mov ah, 09h
      lea dx, confirmrgt
      int 21h

      mov choosergt, 0
      mov ah, 01h
      int 21h
      mov choosergt, al

      cmp choosergt, "Y"
      je rgtdone
      cmp choosergt, "y"
      je rgtdone
      je rgtfail
      cmp choosergt, "N"
      cmp choosergt, "n"
      je rgtfail
      jne wrgtype


rgtdone:

      mov ah, 09h
      lea dx, nextline
      int 21h

      inc numofGuestO
      mov ah, 09h
      lea dx, rgt9
      int 21h

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov ah, 01h
      int 21h
      inc numofReg
      jmp loginPage1

rgtfail:


      mov nameinput, 0
      mov icinput, 0
      mov phoneinput, 0
      mov passinput, 0

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov ah, 09h
      lea dx, rgt10
      int 21h

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov ah, 01h
      int 21h

      jmp registerPage1 

wrgtype:

      mov ah, 09h
      lea dx, wronginsert
      int 21h

      JMP makeconfirm

mainPage1:
      JMP mainPage

loginPage1:
      jmp loginPage

;---register page end

;---login page

loginPage:
	mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H

      mov ah, 09h
      lea dx, loginLogo
      int 21h

      mov ah, 09h
      lea dx, newline
      int 21h

      mov ah, 09h
      lea dx, logPage
      int 21h

      CALL lgnIC

lgnIC:

       mov ah, 09h
       lea dx, newline
       int 21h

        mov ah, 09h
        lea dx, lgn1
        int 21h

        mov ah, 0Ah
        lea dx, UserI
        int 21h

        mov cx, 12
        mov si, 0

chkIC:
        mov al, inputI[si]
        cmp al, icinput[si]
        JNE failIcnum
        inc si
        LOOP chkIC

        JMP lgnPass

failIcnum:

        mov ah, 09h
        lea dx, lgn3
        int 21h

        mov ah, 09h
        lea dx, nextline
        int 21h

        mov ah, 01h
        int 21h

        jmp loginPage1


lgnPass:

        mov ah, 09h
        lea dx, lgn2
        int 21h

        mov ah, 0Ah
        lea dx, UserP
        int 21h

        mov cx, 15
        mov si, 0
        
chkPass:
        mov al, inputP[si]
        cmp al, passinput[si]
        JNE failPass
        inc si
        LOOP chkPass

        JMP finishlogin

failPass:

        mov ah, 09h
        lea dx, lgn4
        int 21h

        mov ah, 09h
        lea dx, nextline
        int 21h

        mov ah, 01h
        int 21h

        jmp loginPage1


finishlogin:

	mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H
      inc numofLogin
      mov ah, 09h
      lea dx, validate
      int 21h

      mov ah, 09h
      lea dx, nextline
      int 21h

      JMP customerModule

customerModule:
	mov ah, 09H
	lea dx, CustomerMenu
	int 21H

	mov ah, 01H
	int 21H
	mov input, al

	mov ah, 09H
	lea dx, newline
	int 21H

      cmp input, "1"
	jl custError
	je custOrder
	cmp input, "2"
	jg custError
	je mainPage2
	cmp input, "3"
	je wrongNum1

mainPage2:
      jmp mainPage
      
wrongNum1:

      mov ah, 09h
      lea dx, failmsg
      int 21h

      mov ah, 09h
      lea dx, nextline
      int 21h

      mov ah, 01h
      int 21h

      jmp mainPage

custError:
	mov ah, 09H
	lea dx, chk1n2
	int 21H
	jmp customerModule

custOrder:
	jmp OMenu


;--- Order Menu
OMenu:

	mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H

      mov ah, 09H
	lea dx, logo
	int 21H

	mov ah, 09H
	lea dx, orderMenu
	int 21H

    mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, ostate
	int 21H

    mov ah, 01H
	int 21H
	mov onum, al

	cmp onum, "1"
	je burgerMenu1
	cmp onum, "2"
	je drinkMenu1
	cmp onum, "3"
	je customerModule1
	mov ah, 09H
	lea dx, chk1n2
	int 21H
	mov ah,01h 
	int 21h
	jmp OMenu

customerModule1:
	jmp customerModule

drinkMenu1:
      jmp DMenu

errormsgo:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgorder
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H

	jmp OMenu

burgerMenu1:
      jmp burgerMenu

drinkMenu2:
      jmp drinkMenu1

custError1:
	mov ah, 09H
	lea dx, eromsgorder
	int 21H
	jmp customerModule
	
mainPage3:
      jmp mainPage


burgerMenu:

    mov si, offset fprice
	mov di, offset fpriceD

    mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H

	mov     ah, 09h                         ;to display the burger menu
	lea     dx, burgerMenuList
	int     21h

	mov     ah, 09h                         
	lea     dx, bur1
	int     21h

	mov     ah, 09h                         
	lea     dx, bur2
	int     21h

	mov     ah, 09h                         
	lea     dx, bur3
	int     21h

	mov     ah, 09h                         
	lea     dx, bur4
	int     21h

	mov     ah, 09H
	lea     dx, bur5
	int     21H

	mov ah, 09h 
	lea dx, newline
	int 21h 
	jmp orderbur
;------ Get user burger order

burgerMenuList1:
	jmp burgerMenuList2

orderbur:
	mov ah, 09H
	lea dx, optionBurger
	int 21h

    mov ah, 02H
	mov dl, "B"
	int 21h

	mov ax, 0
	mov si, 0
	mov di, 0

	mov ah, 01H
	int 21h
	sub al, 30H

	mov cx, 5

	cmp al, 0
	je L3
	cmp al, 0
	jl errormsgf
	cmp al, 6
	jge errormsgf

L2:
	cmp bnum[si], al
	je bamount
	inc si
	inc di
	loop L2

L3:
	mov optionBurger, al
	mov ah, 09H
	lea dx, newLine
	int 21H
	jmp OMenu

burgerMenuList2:
	jmp burgerMenuList1

errormsgf:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgf
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H

	jmp orderbur

errormsgf1:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgconf
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H

	jmp orderbur

bamount:	
	mov cx, 0
	mov cl, al

	mov ah, 09H
	lea dx, newLine
	int 21H

	;--- Confirmation
	mov ah, 09H
	lea dx, conf
	int 21H

	mov ah, 01H
	int 21H

	cmp al, "Y"
	je R1
	cmp al, "y"
	je R1
	cmp al, "N"
	je L4
	cmp al, "n"
	je L4
	jne errormsgf1
R1:
	inc bqty[si]
	jl skip1
skip1:
    jmp baddon
L4:
	mov ah, 09H
	lea dx, newLine
	int 21H
	jmp orderbur

baddon:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ax, 0
	mov ah, 09H
	lea dx, addOn
	int 21H

	mov ah, 01H
	int 21H

	cmp al, "Y"
	je f1
	cmp al, "y"
	je f1
	cmp al, "N"
	je burgerMenuList3
	cmp al, "n"
	je burgerMenuList3
	mov ah, 09H
	lea dx, eromsgconf
	int 21H

	jmp baddon

	burgerMenuList3:
	jmp orderOption

	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgconf
	int 21H

	jmp baddon
f1:
	mov ah, 09H
	lea dx, newLine
	int 21H

DMenu:

;--- Clear Screen
	mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H

	mov ah, 09H
	lea dx, drinkMenu
	int 21H

	;------ Display drink1
	mov si, offset dprice
	mov di, offset dpriceD

	mov ah, 09H
	lea dx, drink1
	int 21H
	

	;------ Display drink2
	mov ah, 09H
	lea dx, drink2
	int 21H

	;------ Display drink3
	mov ah, 09H
	lea dx, drink3
	int 21H

	;------ Display drink4
	mov ah, 09H
	lea dx, drink4
	int 21H
	
	;------ Display drink5
	mov ah, 09h
	lea dx, drink5
	int 21h

;------ Get user drink order
orderb:
	mov ah, 09H
	lea dx, optionDrink
	int 21H

	mov ah, 02H
	mov dl, "D"
	int 21H

	mov ax, 0
	mov si, 0
	mov di, 0

	mov ah, 01H
	int 21H
	sub al, 30H
	mov cx, 5

	cmp al, 0
	je L7
	cmp al, 0
	jl errormsgb
	cmp al, 6
	jge errormsgb

L6:
	cmp bnum[si], al
	je damount
	inc si
	inc di
	loop L6
	jmp DMenu

L7:
	jmp OMenu

errormsgb:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgd
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H

	jmp orderb

errormsgb1:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgconf
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H
	jmp orderb

damount:
	mov cx, 0
	mov cl, al

	mov ah, 09H
	lea dx, newLine
	int 21H

	;--- Confirmation
	mov ah, 09H
	lea dx, conf
	int 21H

	mov ah, 01H
	int 21H

	cmp al, "Y"
	je R2
	cmp al, "y"
	je R2
	cmp al, "N"
	je L8
	cmp al, "n"
	je L8
	jne errormsgb1
R2:
	inc dqty[si]
	jmp daddon
L8:
	mov ah, 09H
	lea dx, newLine
	int 21H
	jmp orderb


daddon:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ax, 0
	mov ah, 09H
	lea dx, addOn
	int 21h

	mov ah, 01H
	int 21H

	cmp al, "Y"
	je b1
	cmp al, "y"
	je b1
	cmp al, "N"
	je orderList1
	cmp al, "n"
	je orderList1

	orderList1:
		jmp orderOption

	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgconf
	int 21H
	jmp daddon

b1:
	mov ah, 09H
	lea dx, newLine
	int 21H
	jmp orderb

orderOption:

    mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H

	mov ah, 09H
	lea dx, orderList
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, mstate
	int 21H

	;------ Get user order option
	mov ah, 01H
	int 21H
	sub al, 30H

	cmp al, 0
	jle errormsgm
	cmp al, 3
	jge errormsgm

	mov cx, 0
	mov cl, al

	mov ah, 09H
	lea dx, newLine
	int 21H

	;--- Confirmation
	mov ah, 09H
	lea dx, conf
	int 21H

	mov ah, 01H
	int 21H

	cmp al, "Y"
	je R3
	cmp al, "y"
	je R3
	cmp al, "N"
	je orderOption
	cmp al, "n"
	je orderOption
	jne errormsgm1
R3:
	mov mnum, cl

	mov ah, 09H
	lea dx, newLine
	int 21H

	cmp cl, 1
	je PMenu
	cmp cl, 2
	je L9

L9:
	jmp OMenu

errormsgm:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgm
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H

	jmp orderOption

errormsgm1:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, eromsgconf
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H

	jmp orderOption

;------------ Display payment
PMenu:
;--- Clear Screen
	mov ax, 0600H
	mov bh, 07H
	mov cx, 0000H
	mov dx, 184FH
	int 10H

	mov ah, 02H
	mov bh, 00
	mov dx, 0000H
	int 10H

	mov ah, 09H
	lea dx, payment
	int 21H

;------ food
NL1:
	mov bx, 0
	cmp bqty[bx], 0
	je NL2
	DisplayF1:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, burn1
		int 21H

		;------ Display qty food1
		call DisplayBqty

		;------ Display subtotal food1
		call DisplaySubtotalf

		mov ax, subTDF[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQ1
		jl QQ2
QQ1:
		sub totalD, 100
		inc total
QQ2:
		mov ax, subTF[bx]
		add total, ax



		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

NL2:
	inc bx
	cmp bqty[bx], 0
	je NL3
	DisplayF2:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, burn2
		int 21H

		;------ Display qty food2
		call DisplayBqty

		;------ Display subtotal food2
		call DisplaySubtotalf

		mov ax, subTDF[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQ3
		jl QQ4
QQ3:
		sub totalD, 100
		inc total
QQ4:
		mov ax, subTF[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

NL3:
	inc bx
	cmp bqty[bx], 0
	je NL4
	DisplayF3:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, burn3
		int 21H

		;------ Display qty food3
		call DisplayBqty

		;------ Display subtotal food3
		call DisplaySubtotalf

		mov ax, subTDF[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQ5
		jl QQ6
QQ5:
		sub totalD, 100
		inc total
QQ6:
		mov ax, subTF[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

NL4:
	inc bx
	cmp bqty[bx], 0
	je NL5
	DisplayF4:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, burn4
		int 21H

		;------ Display qty food3
		call DisplayBqty

		;------ Display subtotal food3
		call DisplaySubtotalf

		mov ax, subTDF[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQQ7
		jl QQQ8
QQQ7:
		sub totalD, 100
		inc total
QQQ8:
		mov ax, subTF[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

NL5:
	inc bx
	cmp bqty[bx], 0
	je D1
	DisplayF5:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, burn5
		int 21H

		;------ Display qty food3
		call DisplayBqty

		;------ Display subtotal food3
		call DisplaySubtotalf

		mov ax, subTDF[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQQ9
		jl QQQ10
QQQ9:
		sub totalD, 100
		inc total
QQQ10:
		mov ax, subTF[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H
;------ drink
D1:
	mov bx, 0
	cmp dqty[bx], 0
	je D2
	DisplayD1:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, drinkn1
		int 21H

		;------ Display qty drink1
		call DisplayBqty

		;------ Display subtotal drink1
		call DisplaySubtotalb

		mov ax, subTDB[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQ7
		jl QQ8
QQ7:
		sub totalD, 100
		inc total
QQ8:
		mov ax, subTB[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

D2:
	inc bx
	cmp dqty[bx], 0
	je D3
	DisplayD2:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, drinkn2
		int 21H

		;------ Display qty drink2
		call DisplayBqty

		;------ Display subtotal drink2
		call DisplaySubtotalb

		mov ax, subTDB[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQ9
		jl QQ10
QQ9:
		sub totalD, 100
		inc total
QQ10:
		mov ax, subTB[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

D3:
	inc bx
	cmp dqty[bx], 0
	je D4
	DisplayD3:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, drinkn3
		int 21H

		;------ Display qty drink3
		call DisplayBqty

		;------ Display subtotal drink3
		call DisplaySubtotalb

		mov ax, subTDB[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQ11
		jl QQ12
QQ11:
		sub totalD, 100
		inc total
QQ12:
		mov ax, subTB[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

D4:
	inc bx
	cmp dqty[bx], 0
	je D5
	DisplayD4:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, drinkn4
		int 21H

		;------ Display qty drink4
		call DisplayBqty

		;------ Display subtotal drink4
		call DisplaySubtotalb

		mov ax, subTDB[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQ13
		jl QQ14
QQ13:
		sub totalD, 100
		inc total
QQ14:
		mov ax, subTB[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H
D5:
	inc bx
	cmp dqty[bx], 0
	je L16
	DisplayD5:
		mov ah, 09H
		lea dx,space1 
		int 21h
		lea dx, drinkn5
		int 21H

		;------ Display qty drink5
		call DisplayBqty

		;------ Display subtotal drink5
		call DisplaySubtotalb

		mov ax, subTDB[bx]
		add totalD, ax
		cmp totalD, 100
		jge QQ15
		jl QQ16
QQ15:
		sub totalD, 100
		inc total
QQ16:
		mov ax, subTB[bx]
		add total, ax

		mov ah, 09H
		lea dx, space3
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

L16:
	mov ah, 09H
	lea dx, paymentL
	int 21H

;------ SST
SSTax:
	mov ah, 09H
	lea dx, SSTstate
	int 21H

	;--- Count SST Tax for food
SSTF:
	mov bx, 0
	mov cx, 5
	L29:
		mov dx, 0
		cmp subTf[bx], 0
		jg L30
		LL3:
		inc bx
		loop L29
		jmp SSTB

	L30:
		mov ax, subTf[bx]
		mul SSTTax
		div hundred
		add SST, al

		mov dl, ah
		mov ax, 0
		mov ax, subTDf[bx]
		mul SSTTax
		div hundred
		add dl, al

		cmp ah, 50
		jge L31
		jl L32
		L31:
			inc dl
		L32:
			add dl, SSTD
			cmp dx, 100
			jge L33
			jl L34
			L33:
				sub dx, 100
				inc SST
			L34:
				mov SSTD, dl
				jmp LL3

	;--- Count SST Tax for drink
SSTB:
	mov bx, 0
	mov cx, 5
	L35:
		mov dx, 0
		cmp subTb[bx], 0
		jg L36
		LL4:
		inc bx
		loop L35
		jmp SSTDisplay

	L36:
		mov ax, subTb[bx]
		mul SSTTax
		div hundred
		add SST, al

		mov dl, ah
		mov ax, 0
		mov ax, subTDb[bx]
		mul SSTTax
		div hundred
		add dl, al

		cmp ah, 50
		jge L37
		jl L38
		L37:
			inc dl
		L38:
			add dl, SSTD
			cmp dx, 100
			jge L39
			jl L40
			L39:
				sub dx, 100
				inc SST
			L40:
				mov SSTD, dl
				jmp LL4

	;------ Display SST Tax
SSTDisplay:
	mov ax, 0
	mov al, SST
	div ten
	add al, 30H
	mov quotient, al
	add ah, 30H
	mov remainder, ah

	mov ah, 02H
	mov dl, quotient
	int 21H

	mov ah, 02H
	mov dl, remainder
	int 21H

	mov ah, 02H
	mov dx, "."
	int 21H

	mov ax, 0
	mov al, SSTD
	div ten
	add al, 30H
	mov quotient, al
	add ah, 30H
	mov remainder, ah

	mov ah, 02H
	mov dl, quotient
	int 21H

	mov ah, 02H
	mov dl, remainder
	int 21H

	mov ah, 09H
	lea dx, newLine
	int 21H

	jmp DisplayTotal

;------ Total price
DisplayTotal:	
	;------ Add SST subTotal to total
	mov ax, 0
	mov al, SSTD
	add totalD, ax
	cmp totalD, 100
	jge L59
	jl L60
	L59:
		sub totalD, 100
		add total, 1
	L60:
		mov al, SST
		add total, ax
TotalDisplay:
	mov ah, 09H
	lea dx, totalstate
	int 21H

	cmp total, 100
	jge L71
	jl L72
	L71:
		mov dx, 0
		mov ax, total
		div hundred
		mov remainder, ah
		
		mov ah, 02H
		mov dl, al
		add dl, 30H
		int 21H

		mov al, remainder
		mov ah, 0
		jmp L73
	L72:
		mov ah, 02H
		mov dl, 20H
		int 21H

		mov ax, total

	L73:
		div ten
		add al, 30H
		mov quotient, al
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, quotient
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H

		mov ah, 02H
		mov dx, "."
		int 21H

		mov ax, 0
		mov ax, totalD
		div ten
		add al, 30H
		mov quotient, al
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, quotient
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

	jmp cashDisplay

;------ Prompt and read Cash from user
	L79:
		jmp errormsgc
cashDisplay:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, cashstate
	int 21H

	;------ Get user input for cash
	mov cx, 4
	mov si, 0
	mov bx, 0
L56:
	mov ah, 01H
	int 21H
	cmp al, "."
	je L57
	sub al, 30H
	mov cashIN[si], al

	cmp al, 0
	jl L79
	cmp al, 9
	jg L79

	inc si
	loop L56

L57:
	mov cx, 2
L58:
	mov ah, 01H
	int 21H
	sub al, 30H
	mov cashIND[bx], al

	cmp al, 0
	jl L79
	cmp al, 9
	jg L79

	inc bx
	loop L58

	mov ax, 0
	mov al, cashIND[0]
	mul ten
	add al, cashIND[1]
	mov cashD, al

	;------ Confirmation
cashConfirm:
	mov ah, 09H
	lea dx, newLine
	int 21H

	mov ah, 09H
	lea dx, conf
	int 21H

	mov ah, 01H
	int 21H

	cmp al, "Y"
	je R4
	cmp al, "y"
	je R4
	cmp al, "N"
	je cashDisplay
	cmp al, "n"
	je cashDisplay
	jne errormsgc1
R4:
	mov ah, 09H
	lea dx, newLine
	int 21H

	cmp si, 1
	je L77
	cmp si, 2
	je L78
	cmp si, 3
	je L80
	L77:
		mov ax, 0
		mov al, cashIN[0]
		mov cash, ax
		jmp changeDisplay
	L78:
		mov ax, 0
		mov al, cashIN[0]
		mul ten
		mov cash, ax

		mov ax, 0
		mov al, cashIN[1]
		add cash, ax
		jmp changeDisplay
	L80:
		mov ax, 0
		mov al, cashIN[0]
		mul hundred
		mov cash, ax

		mov ax, 0
		mov al, cashIN[1]
		mul ten
		add cash, ax

		mov ax, 0
		mov al, cashIN[2]
		add cash, ax
		jmp changeDisplay

	errormsgc1:
		mov ah, 09H
		lea dx, newLine
		int 21H

		mov ah, 09H
		lea dx, eromsgconf
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

		jmp cashDisplay

	errormsgc:
		mov ah, 09H
		lea dx, newLine
		int 21H

		mov ah, 09H
		lea dx, eromsgc
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

		jmp cashDisplay

	;------ change
changeDisplay:
	;------ Calculate Change
L81:
	mov ax, 0
	mov al, cashD
	cmp ax, totalD
	jge L83
	jl L82
	L82:
		dec cash
		add ax, 100
	L83:
		sub ax, totalD
		mov changeD, al
		mov ax, cash
		cmp ax, total
		jge L85
		jl L84
		L84:
			mov ah, 09H
			lea dx, eromsgc1
			int 21H
			jmp cashDisplay
		L85:
			sub ax, total
			mov change, ax
			jmp DisplayChange

	;------ Display change
DisplayChange:
	mov ah, 09H
	lea dx, chgstate
	int 21H

	cmp change, 100
	jge L86
	jl L87	
	L86:
		mov dx, 0
		mov ax, change
		div hundred
		mov remainder, ah

		mov ah, 02H
		mov dl, al
		add dl, 30H
		int 21H

		mov al, remainder
		mov ah, 0
		jmp L88

	L87:
		mov ax, change

	L88:
		div ten
		add al, 30H
		mov quotient, al
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, quotient
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H

		mov ah, 02H
		mov dx, "."
		int 21H

		mov ax, 0
		mov al, changeD
		div ten
		add al, 30H
		mov quotient, al
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, quotient
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H

		mov ah, 09H
		lea dx, newLine
		int 21H

		mov ah, 09H
		lea dx, paymentE
		int 21H

		mov ah, 09H
		lea dx, newline
		int 21H

		mov dqty[0],0
		mov dqty[1],0
		mov dqty[2],0
		mov dqty[3],0
		mov dqty[4],0
		mov bqty[0],0
		mov bqty[1],0
		mov bqty[2],0
		mov bqty[3],0
		mov bqty[4],0 
		mov cashin[0],0
		mov cashin[1],0
		mov cashin[2],0
		mov cashin[3],0
		mov cashD[0],0
		mov cashD[1],0
		mov cashD[2],0
		mov cashD[3],0
		mov totalD,0
		mov total,0
		mov SST,0
		mov SSTD,0
	backtm:
		mov ah, 09H
		lea dx, btmenu
		int 21H

		mov ah, 01H
		int 21H

	jmp Omenu
		;--- Display subtotal for food price
main endp
;--- Display Dqty
DisplayDqty proc
	cmp dqty[bx], 10
	jge L13
	jl L14
	L13:
		mov ax, 0
		mov al, dqty[bx]
		div ten
		add al, 30H
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, al
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H
		jmp L15

	L14:
		mov ah, 02H
		mov dl, 20H	; space
		int 21H

		mov ah, 02H
		mov dl, dqty[bx]
		add dl, 30H
		int 21H

	L15:
		mov ah, 09H
		lea dx, space1
		int 21H
	ret
DisplayDqty endp
	;--- Display subtotal for drink price
DisplaySubtotalb proc
	mov cl, dqty[bx]
	mov ax, 0
	subtotalb:
		mov al, dpriceD[bx]
		add subTDb[bx], ax
		cmp subTDb[bx], 100
		jge jump6
		jl jump7

		jump6:
			sub subTDb[bx], 100
			add subTb[bx], 1

		jump7:
			mov al, dprice[bx]
			add subTb[bx], ax
		loop subtotalb

	cmp subTb[bx], 100
	jge jump8
	jl jump9
		
	jump8:
		mov dx, 0
		mov ax, subTb[bx]
		div hundred
		mov remainder, ah

		mov ah, 02H
		mov dl, al
		add dl, 30H
		int 21H

		mov al, remainder
		mov ah, 0
		jmp jump10

	jump9:
		mov ah, 02H
		mov dl, 20H	; space
		int 21H

		mov ax, subTb[bx]

	jump10:
		div ten
		add al, 30H
		mov quotient, al
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, quotient
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H

		mov ah, 02H
		mov dx, "."
		int 21H

		mov ax, 0
		mov ax, subTDb[bx]
		div ten
		add al, 30H
		mov quotient, al
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, quotient
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H
	ret
DisplaySubtotalb endp
DisplaySubtotalf proc
	mov cl, bqty[bx]
	mov ax, 0
	subtotalf:
		mov al, fpriceD[bx]
		add subTDf[bx], ax
		cmp subTDf[bx], 100
		jge jump1
		jl jump2

		jump1:
			sub subTDf[bx], 100
			add subTf[bx], 1

		jump2:
			mov al, fprice[bx]
			add subTf[bx], ax
		loop subtotalf

	cmp subTf[bx], 100
	jge jump3
	jl jump4
		
	jump3:
		mov dx, 0
		mov ax, subTf[bx]
		div hundred
		mov remainder, ah

		mov ah, 02H
		mov dl, al
		add dl, 30H
		int 21H

		mov al, remainder
		mov ah, 0
		jmp jump5

	jump4:
		mov ah, 02H
		mov dl, 20H
		int 21H

		mov ax, subTf[bx]

	jump5:
		div ten
		add al, 30H
		mov quotient, al
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, quotient
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H

		mov ah, 02H
		mov dx, "."
		int 21H

		mov ax, 0
		mov ax, subTDf[bx]
		div ten
		add al, 30H
		mov quotient, al
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, quotient
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H
	ret
DisplaySubtotalf endp
DisplayBqty proc
	cmp bqty[bx], 10
	jge L10
	jl L11
	L10:
		mov ax, 0
		mov al, bqty[bx]
		div ten
		add al, 30H
		add ah, 30H
		mov remainder, ah

		mov ah, 02H
		mov dl, al
		int 21H

		mov ah, 02H
		mov dl, remainder
		int 21H
		jmp L12

	L11:
		mov ah, 02H
		mov dl, 20H	; space
		int 21H

		mov ah, 02H
		mov dl, bqty[bx]
		add dl, 30H
		int 21H

	L12:
		mov ah, 09H
		lea dx, space4
		int 21H
	
	ret
DisplayBqty endp
end main