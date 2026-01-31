.MODEL SMALL
.STACK 256
.DATA
	header_0	DB	"	****************************************$" 
	header_1 	DB 	"	**     M   M  EEEEE  N   N  U   U     **$"
   	header_2 	DB 	"	**     MM MM  E      NN  N  U   U     **$"
    	header_3 	DB 	"	**     M M M  EEEE   N N N  U   U     **$"
    	header_4 	DB 	"	**     M   M  E      N  NN  U   U     **$"
    	header_5 	DB 	"	**     M   M  EEEEE  N   N  UUUUU     **$"
	header_6	DB	"	****************************************$"

	menu_1		DB	"1.Fresh Milk Tea Series $"
	menu_2		DB	"2.Brew Tea Series $"
	menu_3		DB	"3.Tea Macchiato Series $"
	menu_4		DB	"4.Fresh Fruit Tea Series $"
	menu_5		DB	"5.Tea Series $"
    	menu_prompt 	DB 	"Choice: $"

	header1_0	DB	"	*************************************************$"
	header1_1	DB	"	**            Fresh Milk Tea Series            **$"
	header1_2	DB	"	*************************************************$"

	menu_price	DB	"                                        Regular          Large  $"
	menu1_1		DB	"M1.Camellia Oolong Milk Tea             RM14.90         RM16.90 $"
	menu1_2		DB	"M2.Da Hong Pao Milk Tea                 RM12.90         RM14.90 $"
	menu1_3		DB	"M3.Glutinous Green Milk Tea             RM12.90         RM14.90 $"
	menu1_4		DB	"M4.Jasmine Green Milk Tea               RM11.90         RM13.90 $"
	menu1_5		DB	"M5.Lapsang Souchong Black Milk Tea      RM13.90         RM15.90 $"
	menu1_6		DB	"M6.Osmanthus Long Jing Milk Tea         RM14.90         RM16.90 $"
	menu1_7		DB	"M7.Tie Guan Yin Milk Tea                RM14.90         RM16.90 $"
	menu1_8		DB	"M8.White Peach Oolong Milk Tea          RM11.90         RM13.90 $"
	menu1_9		DB	"M9.Yunnan Puer Milk Tea                 RM11.90         RM13.90 $"
	
	milkTea1	DB	"M1.Camellia Oolong Milk Tea $"
	milkTea2	DB	"M2.Da Hong Pao Milk Tea $"	
	milkTea3	DB	"M3.Glutinous Green Milk Tea $"
	milkTea4	DB	"M4.Jasmine Green Milk Tea $"	
	milkTea5	DB	"M5.Lapsang Souchong Black Milk Tea $"
	milkTea6	DB	"M6.Osmanthus Long Jing Milk Tea $"	
	milkTea7	DB	"M7.Tie Guan Yin Milk Tea $"
	milkTea8	DB	"M8.White Peach Oolong Milk Tea $"	
	milkTea9	DB	"M9.Yunnan Puer Milk Tea $"

	header2_0	DB	"	**************************************************$"
	header2_1	DB	"	**             Cold Brew Tea Series             **$"
	header2_2	DB	"	**************************************************$"
	
	menu2_1		DB	"B1.Da Hong Pao Cold Brew                RM14.90         RM16.90 $"
	menu2_2		DB	"B2.Oriental Beauty Cold Brew            RM14.90         RM16.90 $"
	menu2_3		DB	"B3.Tie Guan Yin Cold Brew               RM12.90         RM14.90 $"

	header2_3	DB	"	***************************************************$"
	header2_4	DB	"	**                Pure Tea Series                **$"
	header2_5	DB	"	***************************************************$"

	menu2_4		DB	"B4.Camellia Oolong Pure Tea             RM12.90         RM14.90 $"
	menu2_5		DB	"B5.Da Hong Pao Pure Tea                 RM11.90         RM13.90 $"
	menu2_6		DB	"B6.Glutinous Green Pure Tea             RM11.90         RM13.90 $"
	menu2_7		DB	"B7.Osmanthus Long Jing Pure Tea         RM12.90         RM14.90 $"
	menu2_8		DB	"B8.Tie Guan Yin Pure Tea                RM12.90         RM14.90 $"
	menu2_9		DB	"B9.Yunnan Puer Tea                      RM12.90         RM14.90 $"
	
	brewTea1	DB	"B1.Da Hong Pao Cold Brew $"
	brewTea2	DB	"B2.Oriental Beauty Cold Brew $"	
	brewTea3	DB	"B3.Tie Guan Yin Cold Brew $"
	brewTea4	DB	"B4.Camellia Oolong Pure Tea $"	
	brewTea5	DB	"B5.Da Hong Pao Pure Tea $"
	brewTea6	DB	"B6.Glutinous Green Pure Tea $"	
	brewTea7	DB	"B7.Osmanthus Long Jing Pure Tea $"
	brewTea8	DB	"B8.Tie Guan Yin Pure Tea $"	
	brewTea9	DB	"B9.Yunnan Puer Tea $"	

	header3_0	DB	"	****************************************************$"
	header3_1	DB	"	**              Tea Macchiato Series              **$"
	header3_2	DB	"	****************************************************$"

	menu3_1		DB	"T1.Camellia Oolong Tea Macchiato        RM14.90         RM16.90 $"
	menu3_2		DB	"T2.Da Hong Pao Tea Macchiato            RM13.90         RM15.90 $"
	menu3_3		DB	"T3.Glutinous Green Tea Macchiato        RM12.90         RM14.90 $"
	menu3_4		DB	"T4.Osmanthus Long Jing Tea Macchiato    RM14.90         RM16.90 $"
	menu3_5		DB	"T5.Tie Guan Yin Tea Macchiato           RM14.90         RM16.90 $"
	menu3_6		DB	"T6.Yunnan Puer Tea Macchiato            RM12.90         RM14.90 $"

	teaMacc1	DB	"T1.Camellia Oolong Tea Macchiato $"
	teaMacc2	DB	"T2.Da Hong Pao Tea Macchiato $"
	teaMacc3	DB	"T3.Glutinous Green Tea Macchiato $"
	teaMacc4	DB	"T4.Osmanthus Long Jing Tea Macchiato $"
	teaMacc5	DB	"T5.Tie Guan Yin Tea Macchiato $"
	teaMacc6	DB	"T6.Yunnan Puer Tea Macchiato $"

	header4_0	DB	"	**************************************************$"
	header4_1	DB	"	**            Fresh Fruit Tea Series            **$"
	header4_2	DB	"	**************************************************$"
	
	menu4_1		DB	"F1.Grapefruit Jasmine Tea               RM11.90         RM13.90 $"
	menu4_2		DB	"F2.Jasmine Peach Tea                    RM11.90         RM13.90 $"
	menu4_3		DB	"F3.Lemon Glutinous Green Tea            RM11.90         RM13.90 $"
	menu4_4		DB	"F4.Orange Jasmine Tea                   RM13.90         RM15.90 $"
	menu4_5		DB	"F5.Watermelon Jasmine Tea               RM14.90         RM16.90 $"
	menu4_6		DB	"F6.Tie Guan Yin Coconut Tea Frappe      RM14.90         RM16.90 $"
	
	fruitTea1	DB	"F1.Grapefruit Jasmine Tea $"	
	fruitTea2	DB	"F2.Jasmine Peach Tea $"	
	fruitTea3	DB	"F3.Lemon Glutinous Green Tea $"	
	fruitTea4	DB	"F4.Orange Jasmine Tea $"	
	fruitTea5	DB	"F5.Watermelon Jasmine Tea $"	
	fruitTea6	DB	"F6.Tie Guan Yin Coconut Tea Frappe $"
	
	header5_0	DB	"	**************************************************$"
	header5_1	DB	"	**                  Tea Series                  **$"
	header5_2	DB	"	**************************************************$"
	
	menu5_1		DB	"L1.Camellia Oolong Perfume Lemon Tea    RM13.90         RM15.90 $"
	menu5_2		DB	"L2.Citrus Jasmine Tea                   RM13.90         RM15.90 $"
	menu5_3		DB	"L3.Da Hong Pao Perfume Lemon Tea        RM13.90         RM15.90 $"
	menu5_4		DB	"L4.Jasmine Perfume Lemon Tea            RM13.90         RM15.90 $"
	menu5_5		DB	"L5.Minty Citrus Jasmine Tea             RM14.90         RM16.90 $"
	menu5_6		DB	"L6.Tie Guan Yin Coconut Tea             RM14.90         RM16.90 $"

	tea1		DB	"L1.Camellia Oolong Perfume Lemon Tea $"
	tea2		DB	"L2.Citrus Jasmine Tea $"
	tea3		DB	"L3.Da Hong Pao Perfume Lemon Tea $"
	tea4		DB	"L4.Jasmine Perfume Lemon Tea $"
	tea5		DB	"L5.Minty Citrus Jasmine Tea $"
	tea6		DB	"L6.Tie Guan Yin Coconut Tea $"

	size_header0	DB	"	******************************************* $"
	size_header1	DB	"	**         Select Cup Size Level         ** $"
	size_header2	DB	"	******************************************* $"

	size_1		DB	"1.Regular Size $"
	size_2		DB	"2.Large Size $"
	size_prompt	DB	"Cup Size : $"

	sugar_header0	DB	"	****************************************** $"
	sugar_header1	DB	"	**          Select Sugar Level          ** $"
	sugar_header2	DB	"	****************************************** $"

	sugar_1		DB	"1.Normal Sugar $"
	sugar_2		DB	"2.Less Sugar $"
	sugar_3		DB	"3.Half Sugar $"
	sugar_4		DB	"4.No Sugar $"
	sugar_prompt	DB	"Sugar Level : $"

	ice_header0	DB	"	****************************************** $"
	ice_header1	DB	"	**           Select Ice Level           ** $"
	ice_header2	DB	"	****************************************** $"

	ice_1		DB	"1.Normal Ice $"
	ice_2		DB	"2.Less Ice $"
	ice_3		DB	"3.No Ice $"
	ice_prompt	DB	"Ice Level : $"
    
	msg_header0	DB	"	****************************************** $"
	msg_header1	DB	"	**             You Selected             ** $"
	msg_header2	DB	"	****************************************** $"

	return_msg	DB	"00.Go Back to previous menu $"
	quit_msg	DB	"0.Exit $"
	tea_msg		DB	"Tea : $"
	size_msg	DB	"Cup Size : $"
	sugar_msg	DB	"Sugar Level : $"
	ice_msg		DB	"Ice Level : $"
	price_msg	DB	"Price : $"
	order_prompt	DB	"Do you want to order another drink(Maximun 3 in one order)? (Y/N) >> $"
	error_msg	DB	"Only can be Y or N.Please Enter again. $"
	error_msg1 	DB 	"Invalid choice!!!!Please enter again. $"
	comfirm_prompt	DB	"Do you want to confirm your order ?(Already order 3 drink)? (Y/N) >> $"
	payment_type db "Payment Method: $"

	price_1		DB	"RM11.90 $"
	price_2		DB	"RM12.90 $"
	price_3		DB	"RM13.90 $"
	price_4		DB	"RM14.90 $"
	price_5		DB	"RM15.90 $"
	price_6		DB	"RM16.90 $"


	menu_choice	DB	1	dup(?)
	order1Tea	DB	2	dup(?)
	order1Size	DB	1	dup(?)
	order1Sugar	DB	1	dup(?)
	order1Ice	DB	1	dup(?)
	order2Tea	DB	2	dup(?)
	order2Size	DB	1	dup(?)
	order2Sugar	DB	1	dup(?)
	order2Ice	DB	1	dup(?)
	order3Tea	DB	2	dup(?)
	order3Size	DB	1	dup(?)
	order3Sugar	DB	1	dup(?)
	order3Ice	DB	1	dup(?)
	order		DB	1	dup(?)


;------------------------------------------- Payment -------------------------------------------

; Fresh Milk Tea Series 
milk_tea_regular DW 1490, 1290, 1290, 1190, 1390, 1490, 1490, 1190, 1190          ; Regular prices in cents
milk_tea_large   DW 1690, 1490, 1490, 1390, 1590, 1690, 1690, 1390, 1390          ; Large prices in cents

; Brew Tea Series
brew_tea_regular DW 1490, 1490, 1290, 1290, 1190, 1190, 1290, 1290, 1290          ; Regular prices in cents
brew_tea_large   DW 1690, 1690, 1490, 1490, 1390, 1390, 1490, 1490, 1490          ; Large prices in cents

; Tea Macchiato Series 
macchiato_regular DW 1490, 1390, 1290, 1490, 1490, 1290                           ; Regular prices in cents
macchiato_large   DW 1690, 1590, 1490, 1690, 1690, 1490                           ; Large prices in cents

; Fresh Fruit Tea Series 
fruit_tea_regular DW 1190, 1190, 1190, 1390, 1490, 1490                           ; Regular prices in cents
fruit_tea_large   DW 1390, 1390, 1390, 1590, 1690, 1690                           ; Large prices in cents

; Tea Series 
tea_regular DW 1390, 1390, 1390, 1390, 1490, 1490                                 ; Regular prices in cents
tea_large   DW 1590, 1590, 1590, 1590, 1690, 1690                                 ; Large prices in cents

; Messages
total_before_tax_msg      DB "Total Before Tax: RM", '$'
sst_msg                   DB "SST (6%): RM", '$'
discount_msg              DB "Applying 15% discount: RM", '$'
total_after_discount_msg  DB "Total After Discount: RM", '$'
no_discount_msg           DB "No discount applied as criteria not met.$", 13, 10, 0

payment_prompt            DB "Select Payment Method: 1.Credit/Debit Card 2.Cash 3.Mobile Payment (1/2/3) >> $", '$'
payment_method1           DB "Credit/Debit Card$", '$'
payment_method2           DB "Cash$", '$'
payment_method3           DB "Mobile Payment$", '$'
payment_method db "You have selected to pay using $"

invalid_choice            DB "Invalid choice! Please try again.", 13, 10, "$"
receipt_header            DB "*********** Receipt ***********", 13, 10, "$"
thankyou  				  DB "Thanks for supporting! Press any key to continue!$"
start_day    DW 1
start_month  DW 1
start_year   DW 2024
end_day      DW 31
end_month    DW 12
end_year     DW 2025

current_day        DB ?                                        ; Placeholder for storing the current day
current_month      DB ?                                        ; Placeholder for storing the current month
current_year       DW ?                                        ; Placeholder for storing the current year

num_orders DB 0                                                ; To track the number of orders
order1TeaStore DB 5 dup (0)                                              ; To store tea type and size for order 1
order2TeaStore DB 5 dup (0)                                             ; To store tea type and size for order 2
order3TeaStore DB 5 dup (0)                                              ; To store tea type and size for order 3
    current_price DW 0          					; Holds the current price being processed


total_before_tax_res DW 0                                      ; Total amount before tax and discount - 32-bit total for larger amounts
sst_amount_res     DW 0                                        ; Calculated SST (6%)
discount_amount_res DW 0                                       ; Amount of discount applied
final_amount_res   DW 0                                        ; Final amount after discount and tax
payment_choice     DB 0                                        ; To store the payment method chosen by the user


;-----------------------------------------------------------------------------------------------------------------------------------------------------------------

.CODE

main PROC
    ; Set up data segment
    MOV AX, @DATA
    MOV DS, AX

    ; Call procedure to handle orders (up to 3)
    CALL order1            ; Process up to 3 orders

	continueToCalculate:
    ; Call procedure to calculate total payment including tax and discounts
    CALL calculate_payment         ; Calculate total including SST and discounts

    ; Display total before tax and discounts
    CALL display_total_before_tax

    ; Handle payment method selection
    CALL display_payment_method

    ; Display the final receipt with all details
    CALL display_receipt

	call main

main ENDP



;-----------------		ORDER 1		----------------------
order1	PROC
	CALL 	display_menu
	CALL	process1_menu

order1 ENDP

display_menu PROC
    	; Display HEADER MENU
	CALL 	new_line
	LEA	DX,	header_0
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	header_1
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header_2
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header_3
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header_4
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header_5
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header_6
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line
	CALL 	new_line
    
	;display menu
	LEA 	DX,	menu_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu_4
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu_5
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
	
	LEA 	DX, 	quit_msg
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line
	CALL	new_line

	RET

display_menu ENDP

process1_menu PROC
loop_menu:
	; Prompt for choice1
    	LEA 	DX, 	menu_prompt
    	MOV 	AH, 	09H
    	INT 	21H
    
    	; Read choice1
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	menu_choice[0],AL
	
	CMP	menu_choice[0],'1'
	JE	order1_1    	
    	CMP     menu_choice[0], '2'
    	JE      order1_2
	CMP	menu_choice[0],'3'
	JE	order1_3
    	CMP     menu_choice[0], '4'
    	JE      order1_4
	CMP	menu_choice[0],'5'
	JE	order1_5
	CMP	menu_choice[0],'0'
	JE	jump1_0

    	; If invalid choice, error msg
	CALL	errorMsg1
    	JMP 	loop_menu
process1_menu ENDP

jump1_0 	PROC
	JMP	exit_program
jump1_0	ENDP

order1_1 PROC
	CALL 	display_menu1
	JMP	process_order1
order1_1 ENDP

order1_2 PROC
	CALL 	display_menu2
	JMP	process_order1
order1_2 ENDP

order1_3 PROC
	CALL 	display_menu3
	JMP	process_order1
order1_3 ENDP

order1_4 PROC
	CALL 	display_menu4
	JMP	process_order1
order1_4 ENDP

order1_5	PROC
	CALL 	display_menu5
	JMP	process_order1
order1_5	ENDP

display_menu1 PROC
	CALL 	new_line
	;display menu1 header
	LEA	DX,	header1_0
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	header1_1
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header1_2
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line
	CALL	new_line

	;display menu1
	LEA 	DX,	menu_price
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu1_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu1_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu1_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu1_4
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu1_5
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu1_6
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu1_7
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu1_8
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu1_9
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	return_msg
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line
	RET

display_menu1 ENDP

display_menu2 	PROC	
	;display menu2 header
	LEA	DX,	header2_0
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	header2_1
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header2_2
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line
	CALL	new_line

	;display menu2
	LEA 	DX,	menu_price
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu2_1
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu2_2
    	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA 	DX,	menu2_3
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line
	CALL	new_line

	;display menu2 header
	LEA	DX,	header2_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	header2_4
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header2_5
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line
	CALL	new_line

	LEA 	DX,	menu_price
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line

	LEA 	DX, 	menu2_4
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu2_5
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line

	LEA 	DX,	menu2_6
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line

	LEA 	DX, 	menu2_7
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu2_8
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu2_9	
	MOV	AH,	09H
	INT	21H
    	CALL 	new_line

	LEA 	DX, 	return_msg
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line
	
	RET

display_menu2 ENDP

display_menu3 PROC
	CALL 	new_line
	;display menu3 header
	LEA	DX,	header3_0
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	header3_1
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header3_2
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line
	CALL	new_line

	;display menu2
	LEA 	DX,	menu_price
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu3_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu3_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu3_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu3_4
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu3_5
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu3_6
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	return_msg
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	RET

display_menu3 ENDP

display_menu4 PROC
	CALL 	new_line
	;display menu4 header
	LEA	DX,	header4_0
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	header4_1
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header4_2
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line
	CALL	new_line

	LEA 	DX,	menu_price
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu4_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu4_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu4_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu4_4
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu4_5
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu4_6
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	return_msg
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	RET
display_menu4 ENDP

display_menu5 PROC
	CALL 	new_line
	;display menu5 header
	LEA	DX,	header5_0
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	header5_1
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line

	LEA	DX,	header5_2
	MOV	AH,	09H
	INT	21H
   	CALL 	new_line
	CALL	new_line

	LEA 	DX,	menu_price
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu5_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu5_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu5_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	menu5_4
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	menu5_5
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	menu5_6
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX, 	return_msg
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	RET
display_menu5	ENDP

;----------------	PROCESS SUBMENU		---------------

process_order1 PROC
	; Prompt for order1Tea
order1_tea:
	CALL	new_line
    	LEA 	DX, 	menu_prompt
    	MOV 	AH, 	09H
  	INT 	21H
    
    	; Read order1Tea (2 characters)
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order1Tea[0], AL
		MOV     order1TeaStore[0],AL
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order1Tea[1], AL
		MOV     order1TeaStore[1],AL	
	;check is 00 return menu
    	CMP     order1Tea[0], '0'
    	JE      order1_0
	CMP     order1Tea[0], 'M'
    	JE      order1_tea2
	CMP     order1Tea[0], 'B'
    	JE      order1_tea2
	CMP     order1Tea[0], 'T'
    	JE      order1_tea3
	CMP     order1Tea[0], 'F'
    	JE      order1_tea3
	CMP     order1Tea[0], 'L'
    	JE      order1_tea3

	CALL	errorMsg1
    	JMP 	order1_tea
	
order1_0:
	CMP     order1Tea[1], '0'
	JE      return1

	CALL	errorMsg1
    	JMP 	order1_tea

order1_tea2:
	CMP     order1Tea[1], '1'
	JE      order1_size
	CMP     order1Tea[1], '2'
	JE      order1_size
	CMP     order1Tea[1], '3'
	JE      order1_size
	CMP     order1Tea[1], '4'
	JE      order1_size
	CMP     order1Tea[1], '5'
	JE      order1_size
	CMP     order1Tea[1], '6'
	JE      order1_size
	CMP     order1Tea[1], '7'
	JE      order1_size
	CMP     order1Tea[1], '8'
	JE      order1_size
	CMP     order1Tea[1], '9'
	JE      order1_size

	; If invalid choice, return to order
    	CALL	errorMsg1
    	JMP 	order1_tea

order1_tea3:
	CMP     order1Tea[1], '1'
	JE      order1_size
	CMP     order1Tea[1], '2'
	JE      order1_size
	CMP     order1Tea[1], '3'
	JE      order1_size
	CMP     order1Tea[1], '4'
	JE      order1_size
	CMP     order1Tea[1], '5'
	JE      order1_size
	CMP     order1Tea[1], '6'
	JE      order1_size

	; If invalid choice, return to order
	CALL	errorMsg1
    	JMP 	order1_tea
process_order1 ENDP

return1	PROC
	JMP	order1
return1	ENDP

	;if valid choice ,prompt for order1 option
order1_option	PROC
order1_size:
	; Display and Prompt for cup size
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	size_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	size_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	size_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	size_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	size_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	size_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order1Size[0], AL

	CMP     order1Size[0], '1'
    	JE      order1_sugar
	CMP     order1Size[0], '2'
    	JE      order1_sugar

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order1_size

order1_sugar:
	; Display and Prompt for sugar
	MOV     order1TeaStore[2],AL
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	sugar_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	sugar_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	sugar_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	sugar_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	sugar_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	sugar_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	sugar_4
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	sugar_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order1Sugar[0], AL
		MOV     order1TeaStore[3],AL

	CMP     order1Sugar[0], '1'
    	JE      order1_ice
	CMP     order1Sugar[0], '2'
    	JE      order1_ice
	CMP     order1Sugar[0], '3'
    	JE      order1_ice
	CMP     order1Sugar[0], '4'
    	JE      order1_ice

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order1_sugar

order1_ice:
	; Display and Prompt for ice
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	ice_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	ice_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	ice_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	ice_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	ice_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	ice_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	ice_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order1Ice[0], AL
		MOV     order1TeaStore[4],AL

	CMP     order1Ice[0], '1'
    	JE      order1_done
	CMP     order1Ice[0], '2'
    	JE      order1_done
	CMP     order1Ice[0], '3'
    	JE      order1_done

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order1_ice

order1_done:
	CALL 	new_line
	LEA	DX,	order_prompt
	MOV	AH,	09H
	INT 	21H
	MOV	AH,	01H
	INT	21H
	MOV	order[0],AL

	CMP     order[0], 'Y'
    	JE      jumpOrder2 
	CMP     order[0], 'y'
    	JE      jumpOrder2 
	CMP     order[0], 'N'
    	JE      display1
	CMP     order[0], 'n'
    	JE      display1

	; If invalid choice, enter again
	CALL	errorMsg

	;INC num_orders   ; Increment the count for each placed order
	
    	JMP 	order1_done

order1_option	ENDP

jumpOrder2 	PROC
	INC num_orders   ; Increment the count only after a valid 'Y'/'y' 
	JMP	order2
jumpOrder2	ENDP

;----------------------------- DISPLAY ORDER1 ---------------------
display1	PROC
	INC num_orders   ; Increment the count for each placed order
	CALL	display_order1
	call continueToCalculate
display1	ENDP

display_order1	PROC
	; Print results
	CALL 	new_line
	LEA 	DX,	msg_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	msg_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	msg_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line
    
    	; Print tea selection
    	LEA 	DX, 	tea_msg
    	MOV 	AH, 	09H
    	INT 	21H

	;compare order and display
	CMP	order1Tea[0],'M'
	JE	milk_Tea1
	CMP	order1Tea[0],'B'
	JE	jumpBrewTea1
	CMP	order1Tea[0],'T'
	JE	jumpTeaMacc1
	CMP	order1Tea[0],'F'
	JE	jumpFruitTea1
	CMP	order1Tea[0],'L'
	JE	jumpTea1

;---break small jump
jumpBrewTea1:
	JMP	brew_Tea1
jumpTeaMacc1:
	JMP	tea_Macc1
jumpFruitTea1:
	JMP	fruit_Tea1
jumpTea1:
	JMP	tea_1

milk_Tea1:
	CMP	order1Tea[1],'1'
	JE	JmilkTea1_1
	CMP	order1Tea[1],'2'
	JE	JmilkTea1_2
	CMP	order1Tea[1],'3'
	JE	JmilkTea1_3
	CMP	order1Tea[1],'4'
	JE	JmilkTea1_4
	CMP	order1Tea[1],'5'
	JE	JmilkTea1_5
	CMP	order1Tea[1],'6'
	JE	JmilkTea1_6
	CMP	order1Tea[1],'7'
	JE	JmilkTea1_7
	CMP	order1Tea[1],'8'
	JE	JmilkTea1_8
	CMP	order1Tea[1],'9'
	JE	JmilkTea1_9
JmilkTea1_1:
	JMP	milkTea1_1
JmilkTea1_2:
	JMP	milkTea1_2
JmilkTea1_3:
	JMP	milkTea1_3
JmilkTea1_4:
	JMP	milkTea1_4
JmilkTea1_5:
	JMP	milkTea1_5
JmilkTea1_6:
	JMP	milkTea1_6
JmilkTea1_7:
	JMP	milkTea1_7
JmilkTea1_8:
	JMP	milkTea1_8
JmilkTea1_9:
	JMP	milkTea1_9

milkTea1_1:
	LEA	DX,	milkTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	milkTeaPrice1_1
	CMP 	order1Size[0], 	'2'
	JE	milkTeaPrice1_2
milkTeaPrice1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end

milkTea1_2:
	LEA	DX,	milkTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0], 	'1'
	JE	milkTeaPrice2_1
	CMP 	order1Size[0], 	'2'
	JE	milkTeaPrice2_2
milkTeaPrice2_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice2_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTea1_3:
	LEA	DX,	milkTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	milkTeaPrice3_1
	CMP 	order1Size[0],	'2'
	JE	milkTeaPrice3_2
milkTeaPrice3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTea1_4:
	LEA	DX,	milkTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	milkTeaPrice4_1
	CMP 	order1Size[0],	'2'
	JE	milkTeaPrice4_2
milkTeaPrice4_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice4_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTea1_5:
	LEA	DX,	milkTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	milkTeaPrice5_1
	CMP 	order1Size[0],	'2'
	JE	milkTeaPrice5_2
milkTeaPrice5_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice5_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTea1_6:
	LEA	DX,	milkTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	milkTeaPrice6_1
	CMP 	order1Size[0],	'2'
	JE	milkTeaPrice6_2
milkTeaPrice6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTea1_7:
	LEA	DX,	milkTea7
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	milkTeaPrice7_1
	CMP 	order1Size[0],	'2'
	JE	milkTeaPrice7_2
milkTeaPrice7_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice7_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTea1_8:
	LEA	DX,	milkTea8
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	milkTeaPrice8_1
	CMP 	order1Size[0],	'2'
	JE	milkTeaPrice8_2
milkTeaPrice8_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice8_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTea1_9:
	LEA	DX,	milkTea9
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	milkTeaPrice9_1
	CMP 	order1Size[0],	'2'
	JE	milkTeaPrice9_2
milkTeaPrice9_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
milkTeaPrice9_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
	
brew_Tea1:
	CMP	order1Tea[1],'1'
	JE	JbrewTea1_1
	CMP	order1Tea[1],'2'
	JE	JbrewTea1_2
	CMP	order1Tea[1],'3'
	JE	JbrewTea1_3
	CMP	order1Tea[1],'4'
	JE	JbrewTea1_4
	CMP	order1Tea[1],'5'
	JE	JbrewTea1_5
	CMP	order1Tea[1],'6'
	JE	JbrewTea1_6
	CMP	order1Tea[1],'7'
	JE	JbrewTea1_7
	CMP	order1Tea[1],'8'
	JE	JbrewTea1_8
	CMP	order1Tea[1],'9'
	JE	JbrewTea1_9
JbrewTea1_1:
	JMP	brewTea1_1
JbrewTea1_2:
	JMP	brewTea1_2
JbrewTea1_3:
	JMP	brewTea1_3
JbrewTea1_4:
	JMP	brewTea1_4
JbrewTea1_5:
	JMP	brewTea1_5
JbrewTea1_6:
	JMP	brewTea1_6
JbrewTea1_7:
	JMP	brewTea1_7
JbrewTea1_8:
	JMP	brewTea1_8
JbrewTea1_9:
	JMP	brewTea1_9
brewTea1_1:
	LEA	DX,	brewTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice1_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice1_2
brewTeaPrice1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTea1_2:
	LEA	DX,	brewTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice2_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice2_2
brewTeaPrice2_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice2_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTea1_3:
	LEA	DX,	brewTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice3_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice3_2
brewTeaPrice3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTea1_4:
	LEA	DX,	brewTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice4_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice4_2
brewTeaPrice4_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice4_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTea1_5:
	LEA	DX,	brewTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice5_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice5_2
brewTeaPrice5_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice5_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTea1_6:
	LEA	DX,	brewTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice6_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice6_2
brewTeaPrice6_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice6_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTea1_7:
	LEA	DX,	brewTea7
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice7_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice7_2
brewTeaPrice7_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice7_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTea1_8:
	LEA	DX,	brewTea8
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice8_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice8_2
brewTeaPrice8_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice8_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTea1_9:
	LEA	DX,	brewTea9
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	brewTeaPrice9_1
	CMP 	order1Size[0],	'2'
	JE	brewTeaPrice9_2
brewTeaPrice9_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
brewTeaPrice9_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end

tea_Macc1:
	CMP	order1Tea[1],'1'
	JE	JmaccTea1_1
	CMP	order1Tea[1],'2'
	JE	JmaccTea1_2
	CMP	order1Tea[1],'3'
	JE	JmaccTea1_3
	CMP	order1Tea[1],'4'
	JE	JmaccTea1_4
	CMP	order1Tea[1],'5'
	JE	JmaccTea1_5
	CMP	order1Tea[1],'6'
	JE	JmaccTea1_6
JmaccTea1_1:
	JMP	maccTea1_1
JmaccTea1_2:
	JMP	maccTea1_2
JmaccTea1_3:
	JMP	maccTea1_3
JmaccTea1_4:
	JMP	maccTea1_4
JmaccTea1_5:
	JMP	maccTea1_5
JmaccTea1_6:
	JMP	maccTea1_6
maccTea1_1:
	LEA	DX,	teaMacc1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	maccTeaPrice1_1
	CMP 	order1Size[0],	'2'
	JE	maccTeaPrice1_2
maccTeaPrice1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTeaPrice1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTea1_2:
	LEA	DX,	teaMacc2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	maccTeaPrice2_1
	CMP 	order1Size[0],	'2'
	JE	maccTeaPrice2_2
maccTeaPrice2_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTeaPrice2_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTea1_3:
	LEA	DX,	teaMacc3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	maccTeaPrice3_1
	CMP 	order1Size[0],	'2'
	JE	maccTeaPrice3_2
maccTeaPrice3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTeaPrice3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTea1_4:
	LEA	DX,	teaMacc4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	maccTeaPrice4_1
	CMP 	order1Size[0],	'2'
	JE	maccTeaPrice4_2
maccTeaPrice4_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTeaPrice4_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTea1_5:
	LEA	DX,	teaMacc5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	maccTeaPrice5_1
	CMP 	order1Size[0],	'2'
	JE	maccTeaPrice5_2
maccTeaPrice5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTeaPrice5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTea1_6:
	LEA	DX,	teaMacc6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	maccTeaPrice6_1
	CMP 	order1Size[0],	'2'
	JE	maccTeaPrice6_2
maccTeaPrice6_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
maccTeaPrice6_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruit_Tea1:
	CMP	order1Tea[1],'1'
	JE	JfruitTea1_1
	CMP	order1Tea[1],'2'
	JE	JfruitTea1_2
	CMP	order1Tea[1],'3'
	JE	JfruitTea1_3
	CMP	order1Tea[1],'4'
	JE	JfruitTea1_4
	CMP	order1Tea[1],'5'
	JE	JfruitTea1_5
	CMP	order1Tea[1],'6'
	JE	JfruitTea1_6
JfruitTea1_1:
	JMP	fruitTea1_1
JfruitTea1_2:
	JMP	fruitTea1_2
JfruitTea1_3:
	JMP	fruitTea1_3
JfruitTea1_4:
	JMP	fruitTea1_4
JfruitTea1_5:
	JMP	fruitTea1_5
JfruitTea1_6:
	JMP	fruitTea1_6
fruitTea1_1:
	LEA	DX,	fruitTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	fruitTeaPrice1_1
	CMP 	order1Size[0],	'2'
	JE	fruitTeaPrice1_2
fruitTeaPrice1_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTeaPrice1_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTea1_2:
	LEA	DX,	fruitTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	fruitTeaPrice2_1
	CMP 	order1Size[0],	'2'
	JE	fruitTeaPrice2_2
fruitTeaPrice2_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTeaPrice2_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTea1_3:
	LEA	DX,	fruitTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	fruitTeaPrice3_1
	CMP 	order1Size[0],	'2'
	JE	fruitTeaPrice3_2
fruitTeaPrice3_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTeaPrice3_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTea1_4:
	LEA	DX,	fruitTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	fruitTeaPrice4_1
	CMP 	order1Size[0],	'2'
	JE	fruitTeaPrice4_2
fruitTeaPrice4_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTeaPrice4_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTea1_5:
	LEA	DX,	fruitTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	fruitTeaPrice5_1
	CMP 	order1Size[0],	'2'
	JE	fruitTeaPrice5_2
fruitTeaPrice5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTeaPrice5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTea1_6:
	LEA	DX,	fruitTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	fruitTeaPrice6_1
	CMP 	order1Size[0],	'2'
	JE	fruitTeaPrice6_2
fruitTeaPrice6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
fruitTeaPrice6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
tea_1:	
	CMP	order1Tea[1],'1'
	JE	JTea1_1
	CMP	order1Tea[1],'2'
	JE	JTea1_2
	CMP	order1Tea[1],'3'
	JE	JTea1_3
	CMP	order1Tea[1],'4'
	JE	JTea1_4
	CMP	order1Tea[1],'5'
	JE	JTea1_5
	CMP	order1Tea[1],'6'
	JE	JTea1_6
JTea1_1:
	JMP	tea1_1
JTea1_2:
	JMP	tea1_2
JTea1_3:
	JMP	tea1_3
JTea1_4:
	JMP	tea1_4
JTea1_5:
	JMP	tea1_5
JTea1_6:
	JMP	tea1_6
tea1_1:
	LEA	DX,	tea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	teaPrice1_1
	CMP 	order1Size[0],	'2'
	JE	teaPrice1_2
teaPrice1_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
teaPrice1_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
tea1_2:
	LEA	DX,	tea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	teaPrice2_1
	CMP 	order1Size[0],	'2'
	JE	teaPrice2_2
teaPrice2_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
teaPrice2_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
tea1_3:
	LEA	DX,	tea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	teaPrice3_1
	CMP 	order1Size[0],	'2'
	JE	teaPrice3_2
teaPrice3_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
teaPrice3_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
tea1_4:
	LEA	DX,	tea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	teaPrice4_1
	CMP 	order1Size[0],	'2'
	JE	teaPrice4_2
teaPrice4_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
teaPrice4_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
tea1_5:
	LEA	DX,	tea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	teaPrice5_1
	CMP 	order1Size[0],	'2'
	JE	teaPrice5_2
teaPrice5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
teaPrice5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
tea1_6:
	LEA	DX,	tea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order1Size[0],	'1'
	JE	teaPrice6_1
	CMP 	order1Size[0],	'2'
	JE	teaPrice6_2
teaPrice6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
teaPrice6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print_tea_end
print_tea_end:
    	; Print sugar level
    	LEA 	DX, 	size_msg
    	MOV 	AH, 	09H
    	INT 	21H

    	CMP 	order1Size[0], '1'
	JE	regularSize
	CMP 	order1Size[0],	'2'
	JE	largeSize
regularSize:
    	LEA 	DX, 	size_1 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end_print_size
largeSize:
	LEA 	DX, 	size_2 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end_print_size
end_print_size:
	; Print sugar level
    	LEA 	DX, 	sugar_msg
    	MOV 	AH, 	09H
    	INT 	21H

    	CMP 	order1Sugar[0], 	'1'
	JE	normalSugar
	CMP 	order1Sugar[0],	'2'
	JE	lessSugar
	CMP 	order1Sugar[0],	'3'
	JE	halfSugar
	CMP 	order1Sugar[0],	'4'
	JE	noSugar
normalSugar:
	LEA 	DX, 	sugar_1 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end_print_sugar
lessSugar:
	LEA 	DX, 	sugar_2 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end_print_sugar
halfSugar:
	LEA 	DX, 	sugar_3
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end_print_sugar
noSugar:
	LEA 	DX, 	sugar_4
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end_print_sugar

end_print_sugar:	
	; Print ice level
    	LEA 	DX, 	ice_msg
    	MOV 	AH, 	09H
    	INT 	21H
    	CMP 	order1Ice[0], 	'1'
	JE	normalIce
	CMP 	order1Ice[0],	'2'
	JE	lessIce
	CMP 	order1Ice[0],	'3'
	JE	noIce

normalIce:
	LEA 	DX, 	ice_1
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end_print_ice
lessIce:
	LEA 	DX, 	ice_2
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end_print_ice
noIce:
    	LEA 	DX, 	ice_3
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end_print_ice

end_print_ice:

	RET
display_order1	ENDP


;----------------------------- ORDER 2 ------------------------------

order2	PROC
	CALL	display_menu
	CALL	process2_menu
	RET
order2	ENDP

process2_menu PROC
loop2_menu:
	; Prompt for order2 choice
    	LEA 	DX, 	menu_prompt
    	MOV 	AH, 	09H
    	INT 	21H
    
    	; Read choice1
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	menu_choice[0],AL
	
	CMP	menu_choice[0],'1'
	JE	order2_1    	
    	CMP     menu_choice[0], '2'
    	JE      order2_2
	CMP	menu_choice[0],'3'
	JE	order2_3
    	CMP     menu_choice[0], '4'
    	JE      order2_4
	CMP	menu_choice[0],'5'
	JE	order2_5
	CMP	menu_choice[0],'0'
	JE	jump2_0

    	; If invalid choice, error msg
	CALL	errorMsg1
    	JMP 	loop2_menu
process2_menu ENDP

jump2_0 	PROC
	JMP	exit_program
jump2_0	ENDP

order2_1 PROC
	CALL 	display_menu1
	JMP	process_order2
order2_1 ENDP

order2_2 PROC
	CALL 	display_menu2
	JMP	process_order2
order2_2 ENDP

order2_3 PROC
	CALL 	display_menu3
	JMP	process_order2
order2_3 ENDP

order2_4 PROC
	CALL 	display_menu4
	JMP	process_order2
order2_4 ENDP

order2_5	PROC
	CALL 	display_menu5
	JMP	process_order2
order2_5	ENDP

process_order2 PROC
	; Prompt for order1Tea
order2_tea:
	CALL	new_line
    	LEA 	DX, 	menu_prompt
    	MOV 	AH, 	09H
  	INT 	21H
    
    	; Read order2Tea (2 characters)
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order2Tea[0], AL
		MOV     order2TeaStore[0],AL
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order2Tea[1], AL

	;check is 00 return menu
    	CMP     order2Tea[0], '0'
    	JE      order2_0
	CMP     order2Tea[0], 'M'
    	JE      order2_tea2
	CMP     order2Tea[0], 'B'
    	JE      order2_tea2
	CMP     order2Tea[0], 'T'
    	JE      order2_tea3
	CMP     order2Tea[0], 'F'
    	JE      order2_tea3
	CMP     order2Tea[0], 'L'
    	JE      order2_tea3

	CALL	errorMsg1
    	JMP 	order2_tea
	
order2_0:
	CMP     order2Tea[1], '0'
	JE      return2

	CALL	errorMsg1
    	JMP 	order2_tea

order2_tea2:
	CMP     order2Tea[1], '1'
	JE      order2_size
	CMP     order2Tea[1], '2'
	JE      order2_size
	CMP     order2Tea[1], '3'
	JE      order2_size
	CMP     order2Tea[1], '4'
	JE      order2_size
	CMP     order2Tea[1], '5'
	JE      order2_size
	CMP     order2Tea[1], '6'
	JE      order2_size
	CMP     order2Tea[1], '7'
	JE      order2_size
	CMP     order2Tea[1], '8'
	JE      order2_size
	CMP     order2Tea[1], '9'
	JE      order2_size

	; If invalid choice, return to order
    	CALL	errorMsg1
    	JMP 	order2_tea

order2_tea3:
	CMP     order2Tea[1], '1'
	JE      order2_size
	CMP     order2Tea[1], '2'
	JE      order2_size
	CMP     order2Tea[1], '3'
	JE      order2_size
	CMP     order2Tea[1], '4'
	JE      order2_size
	CMP     order2Tea[1], '5'
	JE      order2_size
	CMP     order2Tea[1], '6'
	JE      order2_size

	; If invalid choice, return to order
	CALL	errorMsg1
    	JMP 	order2_tea
process_order2 ENDP

return2	PROC
	JMP	order2
return2	ENDP

	;if valid choice ,prompt for order2 option
order2_option	PROC
order2_size:
	MOV     order2TeaStore[1],AL
	; Display and Prompt for cup size
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	size_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	size_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	size_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	size_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	size_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	size_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order2Size[0], AL

	CMP     order2Size[0], '1'
    	JE      order2_sugar
	CMP     order2Size[0], '2'
    	JE      order2_sugar

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order2_size

order2_sugar:
	MOV     order2TeaStore[2],AL
	; Display and Prompt for sugar
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	sugar_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	sugar_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	sugar_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	sugar_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	sugar_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	sugar_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	sugar_4
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	sugar_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order2Sugar[0], AL

	CMP     order2Sugar[0], '1'
    	JE      order2_ice
	CMP     order2Sugar[0], '2'
    	JE      order2_ice
	CMP     order2Sugar[0], '3'
    	JE      order2_ice
	CMP     order2Sugar[0], '4'
    	JE      order2_ice

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order2_sugar

order2_ice:
	MOV     order2TeaStore[3],AL
	; Display and Prompt for ice
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	ice_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	ice_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	ice_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	ice_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	ice_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	ice_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	ice_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order2Ice[0], AL

	CMP     order2Ice[0], '1'
    	JE      order2_done
	CMP     order2Ice[0], '2'
    	JE      order2_done
	CMP     order2Ice[0], '3'
    	JE      order2_done

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order2_ice

order2_done:
	MOV     order2TeaStore[4],AL
	CALL 	new_line
	LEA	DX,	order_prompt
	MOV	AH,	09H
	INT 	21H
	MOV	AH,	01H
	INT	21H
	MOV	order[0],AL

	CMP     order[0], 'Y'
    	JE      jumpOrder3 
	CMP     order[0], 'y'
    	JE      jumpOrder3 
	CMP     order[0], 'N'
    	JE      display2
	CMP     order[0], 'n'
    	JE      display2

	; If invalid choice, enter again
	CALL	errorMsg	
    	JMP 	order2_done

order2_option	ENDP

jumpOrder3 	PROC
	CALL 	new_line
	INC num_orders   ; Increment the count only after a valid 'Y'/'y' 
	JMP	order3
jumpOrder3	ENDP

;----------------------------DISPLAY ORDER2---------------------
display2	PROC
	INC num_orders
	CALL	display_order1
	CALL	display_order2
	CALL continueToCalculate
	RET
display2	ENDP

display_order2	PROC
	; Print results
	CALL 	new_line
    
    	; Print tea selection
    	LEA 	DX, 	tea_msg
    	MOV 	AH, 	09H
    	INT 	21H

	;compare order and display
	CMP	order2Tea[0],'M'
	JE	milk_Tea2
	CMP	order2Tea[0],'B'
	JE	jumpBrewTea2
	CMP	order2Tea[0],'T'
	JE	jumpTeaMacc2
	CMP	order2Tea[0],'F'
	JE	jumpFruitTea2
	CMP	order2Tea[0],'L'
	JE	jumpTea2

;---break small jump
jumpBrewTea2:
	JMP	brew_Tea2
jumpTeaMacc2:
	JMP	tea_Macc2
jumpFruitTea2:
	JMP	fruit_Tea2
jumpTea2:
	JMP	tea_2

milk_Tea2:
	CMP	order2Tea[1],'1'
	JE	JmilkTea2_1
	CMP	order2Tea[1],'2'
	JE	JmilkTea2_2
	CMP	order2Tea[1],'3'
	JE	JmilkTea2_3
	CMP	order2Tea[1],'4'
	JE	JmilkTea2_4
	CMP	order2Tea[1],'5'
	JE	JmilkTea2_5
	CMP	order2Tea[1],'6'
	JE	JmilkTea2_6
	CMP	order2Tea[1],'7'
	JE	JmilkTea2_7
	CMP	order2Tea[1],'8'
	JE	JmilkTea2_8
	CMP	order2Tea[1],'9'
	JE	JmilkTea2_9
JmilkTea2_1:
	JMP	milkTea2_1
JmilkTea2_2:
	JMP	milkTea2_2
JmilkTea2_3:
	JMP	milkTea2_3
JmilkTea2_4:
	JMP	milkTea2_4
JmilkTea2_5:
	JMP	milkTea2_5
JmilkTea2_6:
	JMP	milkTea2_6
JmilkTea2_7:
	JMP	milkTea2_7
JmilkTea2_8:
	JMP	milkTea2_8
JmilkTea2_9:
	JMP	milkTea2_9

milkTea2_1:
	LEA	DX,	milkTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	milkTea2Price1_1
	CMP 	order2Size[0], 	'2'
	JE	milkTea2Price1_2
milkTea2Price1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end

milkTea2_2:
	LEA	DX,	milkTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0], 	'1'
	JE	milkTea2Price2_1
	CMP 	order2Size[0], 	'2'
	JE	milkTea2Price2_2
milkTea2Price2_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price2_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2_3:
	LEA	DX,	milkTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	milkTea2Price3_1
	CMP 	order2Size[0],	'2'
	JE	milkTea2Price3_2
milkTea2Price3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2_4:
	LEA	DX,	milkTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	milkTea2Price4_1
	CMP 	order2Size[0],	'2'
	JE	milkTea2Price4_2
milkTea2Price4_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price4_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2_5:
	LEA	DX,	milkTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	milkTea2Price5_1
	CMP 	order2Size[0],	'2'
	JE	milkTea2Price5_2
milkTea2Price5_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price5_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2_6:
	LEA	DX,	milkTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	milkTea2Price6_1
	CMP 	order2Size[0],	'2'
	JE	milkTea2Price6_2
milkTea2Price6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2_7:
	LEA	DX,	milkTea7
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	milkTea2Price7_1
	CMP 	order2Size[0],	'2'
	JE	milkTea2Price7_2
milkTea2Price7_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price7_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2_8:
	LEA	DX,	milkTea8
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	milkTea2Price8_1
	CMP 	order2Size[0],	'2'
	JE	milkTea2Price8_2
milkTea2Price8_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price8_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2_9:
	LEA	DX,	milkTea9
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	milkTea2Price9_1
	CMP 	order2Size[0],	'2'
	JE	milkTea2Price9_2
milkTea2Price9_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
milkTea2Price9_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
	
brew_Tea2:
	CMP	order2Tea[1],'1'
	JE	JbrewTea2_1
	CMP	order2Tea[1],'2'
	JE	JbrewTea2_2
	CMP	order2Tea[1],'3'
	JE	JbrewTea2_3
	CMP	order2Tea[1],'4'
	JE	JbrewTea2_4
	CMP	order2Tea[1],'5'
	JE	JbrewTea2_5
	CMP	order2Tea[1],'6'
	JE	JbrewTea2_6
	CMP	order2Tea[1],'7'
	JE	JbrewTea2_7
	CMP	order2Tea[1],'8'
	JE	JbrewTea2_8
	CMP	order2Tea[1],'9'
	JE	JbrewTea2_9
JbrewTea2_1:
	JMP	brewTea2_1
JbrewTea2_2:
	JMP	brewTea2_2
JbrewTea2_3:
	JMP	brewTea2_3
JbrewTea2_4:
	JMP	brewTea2_4
JbrewTea2_5:
	JMP	brewTea2_5
JbrewTea2_6:
	JMP	brewTea2_6
JbrewTea2_7:
	JMP	brewTea2_7
JbrewTea2_8:
	JMP	brewTea2_8
JbrewTea2_9:
	JMP	brewTea2_9
brewTea2_1:
	LEA	DX,	brewTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price1_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price1_2
brewTea2Price1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2_2:
	LEA	DX,	brewTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price2_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price2_2
brewTea2Price2_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price2_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2_3:
	LEA	DX,	brewTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price3_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price3_2
brewTea2Price3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2_4:
	LEA	DX,	brewTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price4_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price4_2
brewTea2Price4_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price4_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2_5:
	LEA	DX,	brewTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price5_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price5_2
brewTea2Price5_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price5_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2_6:
	LEA	DX,	brewTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price6_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price6_2
brewTea2Price6_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price6_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2_7:
	LEA	DX,	brewTea7
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price7_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price7_2
brewTea2Price7_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price7_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2_8:
	LEA	DX,	brewTea8
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price8_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price8_2
brewTea2Price8_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price8_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2_9:
	LEA	DX,	brewTea9
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	brewTea2Price9_1
	CMP 	order2Size[0],	'2'
	JE	brewTea2Price9_2
brewTea2Price9_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
brewTea2Price9_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end

tea_Macc2:
	CMP	order2Tea[1],'1'
	JE	JmaccTea2_1
	CMP	order2Tea[1],'2'
	JE	JmaccTea2_2
	CMP	order2Tea[1],'3'
	JE	JmaccTea2_3
	CMP	order2Tea[1],'4'
	JE	JmaccTea2_4
	CMP	order2Tea[1],'5'
	JE	JmaccTea2_5
	CMP	order2Tea[1],'6'
	JE	JmaccTea2_6
JmaccTea2_1:
	JMP	maccTea2_1
JmaccTea2_2:
	JMP	maccTea2_2
JmaccTea2_3:
	JMP	maccTea2_3
JmaccTea2_4:
	JMP	maccTea2_4
JmaccTea2_5:
	JMP	maccTea2_5
JmaccTea2_6:
	JMP	maccTea2_6
maccTea2_1:
	LEA	DX,	teaMacc1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	maccTea2Price1_1
	CMP 	order2Size[0],	'2'
	JE	maccTea2Price1_2
maccTea2Price1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2Price1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2_2:
	LEA	DX,	teaMacc2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	maccTea2Price2_1
	CMP 	order2Size[0],	'2'
	JE	maccTea2Price2_2
maccTea2Price2_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2Price2_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2_3:
	LEA	DX,	teaMacc3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	maccTea2Price3_1
	CMP 	order2Size[0],	'2'
	JE	maccTea2Price3_2
maccTea2Price3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2Price3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2_4:
	LEA	DX,	teaMacc4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	maccTea2Price4_1
	CMP 	order2Size[0],	'2'
	JE	maccTea2Price4_2
maccTea2Price4_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2Price4_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2_5:
	LEA	DX,	teaMacc5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	maccTea2Price5_1
	CMP 	order2Size[0],	'2'
	JE	maccTea2Price5_2
maccTea2Price5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2Price5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2_6:
	LEA	DX,	teaMacc6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	maccTea2Price6_1
	CMP 	order2Size[0],	'2'
	JE	maccTea2Price6_2
maccTea2Price6_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
maccTea2Price6_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruit_Tea2:
	CMP	order2Tea[1],'1'
	JE	JfruitTea2_1
	CMP	order2Tea[1],'2'
	JE	JfruitTea2_2
	CMP	order2Tea[1],'3'
	JE	JfruitTea2_3
	CMP	order2Tea[1],'4'
	JE	JfruitTea2_4
	CMP	order2Tea[1],'5'
	JE	JfruitTea2_5
	CMP	order2Tea[1],'6'
	JE	JfruitTea2_6
JfruitTea2_1:
	JMP	fruitTea2_1
JfruitTea2_2:
	JMP	fruitTea2_2
JfruitTea2_3:
	JMP	fruitTea2_3
JfruitTea2_4:
	JMP	fruitTea2_4
JfruitTea2_5:
	JMP	fruitTea2_5
JfruitTea2_6:
	JMP	fruitTea2_6
fruitTea2_1:
	LEA	DX,	fruitTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	fruitTea2Price1_1
	CMP 	order2Size[0],	'2'
	JE	fruitTea2Price1_2
fruitTea2Price1_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2Price1_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2_2:
	LEA	DX,	fruitTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	fruitTea2Price2_1
	CMP 	order2Size[0],	'2'
	JE	fruitTea2Price2_2
fruitTea2Price2_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2Price2_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2_3:
	LEA	DX,	fruitTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	fruitTea2Price3_1
	CMP 	order2Size[0],	'2'
	JE	fruitTea2Price3_2
fruitTea2Price3_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2Price3_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2_4:
	LEA	DX,	fruitTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	fruitTea2Price4_1
	CMP 	order2Size[0],	'2'
	JE	fruitTea2Price4_2
fruitTea2Price4_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2Price4_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2_5:
	LEA	DX,	fruitTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	fruitTea2Price5_1
	CMP 	order2Size[0],	'2'
	JE	fruitTea2Price5_2
fruitTea2Price5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2Price5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2_6:
	LEA	DX,	fruitTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	fruitTea2Price6_1
	CMP 	order2Size[0],	'2'
	JE	fruitTea2Price6_2
fruitTea2Price6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
fruitTea2Price6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea_2:	
	CMP	order2Tea[1],'1'
	JE	JTea2_1
	CMP	order2Tea[1],'2'
	JE	JTea2_2
	CMP	order2Tea[1],'3'
	JE	JTea2_3
	CMP	order2Tea[1],'4'
	JE	JTea2_4
	CMP	order2Tea[1],'5'
	JE	JTea2_5
	CMP	order2Tea[1],'6'
	JE	JTea2_6
JTea2_1:
	JMP	tea2_1
JTea2_2:
	JMP	tea2_2
JTea2_3:
	JMP	tea2_3
JTea2_4:
	JMP	tea2_4
JTea2_5:
	JMP	tea2_5
JTea2_6:
	JMP	tea2_6
tea2_1:
	LEA	DX,	tea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	tea2Price1_1
	CMP 	order2Size[0],	'2'
	JE	tea2Price1_2
tea2Price1_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2Price1_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2_2:
	LEA	DX,	tea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	tea2Price2_1
	CMP 	order2Size[0],	'2'
	JE	tea2Price2_2
tea2Price2_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2Price2_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2_3:
	LEA	DX,	tea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	tea2Price3_1
	CMP 	order2Size[0],	'2'
	JE	tea2Price3_2
tea2Price3_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2Price3_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2_4:
	LEA	DX,	tea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	tea2Price4_1
	CMP 	order2Size[0],	'2'
	JE	tea2Price4_2
tea2Price4_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2Price4_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2_5:
	LEA	DX,	tea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	tea2Price5_1
	CMP 	order2Size[0],	'2'
	JE	tea2Price5_2
tea2Price5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2Price5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2_6:
	LEA	DX,	tea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order2Size[0],	'1'
	JE	tea2Price6_1
	CMP 	order2Size[0],	'2'
	JE	tea2Price6_2
tea2Price6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
tea2Price6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print2_tea_end
print2_tea_end:
    	; Print sugar level
    	LEA 	DX, 	size_msg
    	MOV 	AH, 	09H
    	INT 	21H

    	CMP 	order2Size[0], '1'
	JE	regularSize2
	CMP 	order2Size[0],	'2'
	JE	largeSize2
regularSize2:
    	LEA 	DX, 	size_1 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end2_print_size
largeSize2:
	LEA 	DX, 	size_2 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end2_print_size
end2_print_size:
	; Print sugar level
    	LEA 	DX, 	sugar_msg
    	MOV 	AH, 	09H
    	INT 	21H

    	CMP 	order2Sugar[0], 	'1'
	JE	normalSugar2
	CMP 	order2Sugar[0],	'2'
	JE	lessSugar2
	CMP 	order2Sugar[0],	'3'
	JE	halfSugar2
	CMP 	order2Sugar[0],	'4'
	JE	noSugar2
normalSugar2:
	LEA 	DX, 	sugar_1 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end2_print_sugar
lessSugar2:
	LEA 	DX, 	sugar_2 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end2_print_sugar
halfSugar2:
	LEA 	DX, 	sugar_3
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end2_print_sugar
noSugar2:
	LEA 	DX, 	sugar_4
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end2_print_sugar

end2_print_sugar:	
	; Print ice level
    	LEA 	DX, 	ice_msg
    	MOV 	AH, 	09H
    	INT 	21H
    	CMP 	order2Ice[0], 	'1'
	JE	normalIce2
	CMP 	order2Ice[0],	'2'
	JE	lessIce2
	CMP 	order2Ice[0],	'3'
	JE	noIce2

normalIce2:
	LEA 	DX, 	ice_1
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end2_print_ice
lessIce2:
	LEA 	DX, 	ice_2
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end2_print_ice
noIce2:
    	LEA 	DX, 	ice_3
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end2_print_ice

end2_print_ice:
	RET
display_order2	ENDP

;----------------------------ORDER 3 ----------------------------

order3	PROC
	CALL	display_menu
	CALL	process3_menu
	RET
order3	ENDP

process3_menu PROC
loop3_menu:
	; Prompt for order3 choice
    	LEA 	DX, 	menu_prompt
    	MOV 	AH, 	09H
    	INT 	21H
    
    	; Read menu_choice
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	menu_choice[0],AL
	
	CMP	menu_choice[0],'1'
	JE	order3_1    	
    	CMP     menu_choice[0], '2'
    	JE      order3_2
	CMP	menu_choice[0],'3'
	JE	order3_3
    	CMP     menu_choice[0], '4'
    	JE      order3_4
	CMP	menu_choice[0],'5'
	JE	order3_5
	CMP	menu_choice[0],'0'
	JE	jump3_0

    	; If invalid choice, error msg
	CALL	errorMsg1
    	JMP 	loop3_menu
process3_menu ENDP

jump3_0 	PROC
	JMP	exit_program
jump3_0	ENDP

order3_1 PROC
	CALL 	display_menu1
	JMP	process_order3
order3_1 ENDP

order3_2 PROC
	CALL 	display_menu2
	JMP	process_order3
order3_2 ENDP

order3_3 PROC
	CALL 	display_menu3
	JMP	process_order3
order3_3 ENDP

order3_4 PROC
	CALL 	display_menu4
	JMP	process_order3
order3_4 ENDP

order3_5	PROC
	CALL 	display_menu5
	JMP	process_order3
order3_5	ENDP

process_order3 PROC
	; Prompt for order3Tea
order3_tea:
	CALL	new_line
    	LEA 	DX, 	menu_prompt
    	MOV 	AH, 	09H
  	INT 	21H
    
    	; Read order3Tea (2 characters)
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order3Tea[0], AL
		MOV     order3TeaStore[0],AL
    	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order3Tea[1], AL
		MOV     order3TeaStore[1],AL

	;check is 00 return menu
    	CMP     order3Tea[0], '0'
    	JE      order3_0
	CMP     order3Tea[0], 'M'
    	JE      order3_tea2
	CMP     order3Tea[0], 'B'
    	JE      order3_tea2
	CMP     order3Tea[0], 'T'
    	JE      order3_tea3
	CMP     order3Tea[0], 'F'
    	JE      order3_tea3
	CMP     order3Tea[0], 'L'
    	JE      order3_tea3

	CALL	errorMsg1
    	JMP 	order3_tea
	
order3_0:
	CMP     order3Tea[1], '0'
	JE      return3

	CALL	errorMsg1
    	JMP 	order3_tea

order3_tea2:
	CMP     order3Tea[1], '1'
	JE      order3_size
	CMP     order3Tea[1], '2'
	JE      order3_size
	CMP     order3Tea[1], '3'
	JE      order3_size
	CMP     order3Tea[1], '4'
	JE      order3_size
	CMP     order3Tea[1], '5'
	JE      order3_size
	CMP     order3Tea[1], '6'
	JE      order3_size
	CMP     order3Tea[1], '7'
	JE      order3_size
	CMP     order3Tea[1], '8'
	JE      order3_size
	CMP     order3Tea[1], '9'
	JE      order3_size

	; If invalid choice, return to order
    	CALL	errorMsg1
    	JMP 	order3_tea

order3_tea3:
	CMP     order3Tea[1], '1'
	JE      order3_size
	CMP     order3Tea[1], '2'
	JE      order3_size
	CMP     order3Tea[1], '3'
	JE      order3_size
	CMP     order3Tea[1], '4'
	JE      order3_size
	CMP     order3Tea[1], '5'
	JE      order3_size
	CMP     order3Tea[1], '6'
	JE      order3_size

	; If invalid choice, return to order
	CALL	errorMsg1
    	JMP 	order3_tea
process_order3 ENDP

return3	PROC
	JMP	order3
return3	ENDP

	;if valid choice ,prompt for order3 option
order3_option	PROC
order3_size:
	; Display and Prompt for cup size
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	size_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	size_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	size_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	size_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	size_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	size_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order3Size[0], AL

	CMP     order3Size[0], '1'
    	JE      order3_sugar
	CMP     order3Size[0], '2'
    	JE      order3_sugar

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order3_size

order3_sugar:
	MOV     order3TeaStore[2],AL
	; Display and Prompt for sugar
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	sugar_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	sugar_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	sugar_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	sugar_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	sugar_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	sugar_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	sugar_4
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	sugar_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order3Sugar[0], AL

	CMP     order3Sugar[0], '1'
    	JE      order3_ice
	CMP     order3Sugar[0], '2'
    	JE      order3_ice
	CMP     order3Sugar[0], '3'
    	JE      order3_ice
	CMP     order3Sugar[0], '4'
    	JE      order3_ice

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order3_sugar

order3_ice:
	MOV     order3TeaStore[3],AL
	; Display and Prompt for ice
    	CALL 	new_line
	CALL 	new_line
    	LEA 	DX,	ice_header0
    	MOV 	AH, 	09H
    	INT 	21H
	CALL 	new_line

	LEA	DX,	ice_header1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	LEA	DX,	ice_header2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
	CALL 	new_line

	LEA 	DX,	ice_1
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line
    
	LEA 	DX, 	ice_2
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA 	DX,	ice_3
    	MOV 	AH, 	09H
    	INT 	21H
    	CALL 	new_line

	LEA	DX,	ice_prompt
	MOV	AH,	09H
	INT 	21H	

	MOV 	AH, 	01H
    	INT 	21H
    	MOV 	order3Ice[0], AL
		MOV     order3TeaStore[4],AL
	CMP     order3Ice[0], '1'
    	JE      order3_done
	CMP     order3Ice[0], '2'
    	JE      order3_done
	CMP     order3Ice[0], '3'
    	JE      order3_done

    	; If invalid choice, enter again
	CALL	errorMsg1
    	JMP 	order3_ice

order3_done:
	
	CALL 	new_line
	LEA	DX,	comfirm_prompt
	MOV	AH,	09H
	INT 	21H
	MOV	AH,	01H
	INT	21H
	MOV	order[0],AL

	CMP     order[0], 'Y'
    	JE      display3
	CMP     order[0], 'y'
    	JE      display3
	CMP     order[0], 'N'
    	JE      quit
	CMP     order[0], 'n'
    	JE      quit

	; If invalid choice, enter again
	CALL	errorMsg	
    	JMP 	order3_done

order3_option	ENDP

quit	PROC
	INC num_orders   ; Increment the count only after a valid 'Y'/'y' 
	JMP	exit_program
quit	ENDP

;--------------------------DISPLAY ORDER 3-------------------------
display3	PROC
	INC num_orders
	CALL	display_order1
	CALL	display_order2
	CALL	display_order3
	CALL continueToCalculate
	RET
display3	ENDP

display_order3	PROC
	; Print results
	CALL 	new_line
    
    	; Print tea selection
    	LEA 	DX, 	tea_msg
    	MOV 	AH, 	09H
    	INT 	21H

	;compare order and display
	CMP	order3Tea[0],'M'
	JE	milk_Tea3
	CMP	order3Tea[0],'B'
	JE	jumpBrewTea3
	CMP	order3Tea[0],'T'
	JE	jumpTeaMacc3
	CMP	order3Tea[0],'F'
	JE	jumpFruitTea3
	CMP	order3Tea[0],'L'
	JE	jumpTea3

;---break small jump
jumpBrewTea3:
	JMP	brew_Tea3
jumpTeaMacc3:
	JMP	tea_Macc3
jumpFruitTea3:
	JMP	fruit_Tea3
jumpTea3:
	JMP	tea_3

milk_Tea3:
	CMP	order3Tea[1],'1'
	JE	JmilkTea3_1
	CMP	order3Tea[1],'2'
	JE	JmilkTea3_2
	CMP	order3Tea[1],'3'
	JE	JmilkTea3_3
	CMP	order3Tea[1],'4'
	JE	JmilkTea3_4
	CMP	order3Tea[1],'5'
	JE	JmilkTea3_5
	CMP	order3Tea[1],'6'
	JE	JmilkTea3_6
	CMP	order3Tea[1],'7'
	JE	JmilkTea3_7
	CMP	order3Tea[1],'8'
	JE	JmilkTea3_8
	CMP	order3Tea[1],'9'
	JE	JmilkTea3_9
JmilkTea3_1:
	JMP	milkTea3_1
JmilkTea3_2:
	JMP	milkTea3_2
JmilkTea3_3:
	JMP	milkTea3_3
JmilkTea3_4:
	JMP	milkTea3_4
JmilkTea3_5:
	JMP	milkTea3_5
JmilkTea3_6:
	JMP	milkTea3_6
JmilkTea3_7:
	JMP	milkTea3_7
JmilkTea3_8:
	JMP	milkTea3_8
JmilkTea3_9:
	JMP	milkTea3_9

milkTea3_1:
	LEA	DX,	milkTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	milkTea3Price1_1
	CMP 	order3Size[0], 	'2'
	JE	milkTea3Price1_2
milkTea3Price1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end

milkTea3_2:
	LEA	DX,	milkTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0], 	'1'
	JE	milkTea3Price2_1
	CMP 	order3Size[0], 	'2'
	JE	milkTea3Price2_2
milkTea3Price2_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price2_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3_3:
	LEA	DX,	milkTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	milkTea3Price3_1
	CMP 	order3Size[0],	'2'
	JE	milkTea3Price3_2
milkTea3Price3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3_4:
	LEA	DX,	milkTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	milkTea3Price4_1
	CMP 	order3Size[0],	'2'
	JE	milkTea3Price4_2
milkTea3Price4_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price4_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3_5:
	LEA	DX,	milkTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	milkTea3Price5_1
	CMP 	order3Size[0],	'2'
	JE	milkTea3Price5_2
milkTea3Price5_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price5_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3_6:
	LEA	DX,	milkTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	milkTea3Price6_1
	CMP 	order3Size[0],	'2'
	JE	milkTea3Price6_2
milkTea3Price6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3_7:
	LEA	DX,	milkTea7
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	milkTea3Price7_1
	CMP 	order3Size[0],	'2'
	JE	milkTea3Price7_2
milkTea3Price7_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price7_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3_8:
	LEA	DX,	milkTea8
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	milkTea3Price8_1
	CMP 	order3Size[0],	'2'
	JE	milkTea3Price8_2
milkTea3Price8_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price8_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3_9:
	LEA	DX,	milkTea9
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	milkTea3Price9_1
	CMP 	order3Size[0],	'2'
	JE	milkTea3Price9_2
milkTea3Price9_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
milkTea3Price9_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
	
brew_Tea3:
	CMP	order3Tea[1],'1'
	JE	JbrewTea3_1
	CMP	order3Tea[1],'2'
	JE	JbrewTea3_2
	CMP	order3Tea[1],'3'
	JE	JbrewTea3_3
	CMP	order3Tea[1],'4'
	JE	JbrewTea3_4
	CMP	order3Tea[1],'5'
	JE	JbrewTea3_5
	CMP	order3Tea[1],'6'
	JE	JbrewTea3_6
	CMP	order3Tea[1],'7'
	JE	JbrewTea3_7
	CMP	order3Tea[1],'8'
	JE	JbrewTea3_8
	CMP	order3Tea[1],'9'
	JE	JbrewTea3_9
JbrewTea3_1:
	JMP	brewTea3_1
JbrewTea3_2:
	JMP	brewTea3_2
JbrewTea3_3:
	JMP	brewTea3_3
JbrewTea3_4:
	JMP	brewTea3_4
JbrewTea3_5:
	JMP	brewTea3_5
JbrewTea3_6:
	JMP	brewTea3_6
JbrewTea3_7:
	JMP	brewTea3_7
JbrewTea3_8:
	JMP	brewTea3_8
JbrewTea3_9:
	JMP	brewTea3_9
brewTea3_1:
	LEA	DX,	brewTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price1_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price1_2
brewTea3Price1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3_2:
	LEA	DX,	brewTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price2_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price2_2
brewTea3Price2_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price2_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3_3:
	LEA	DX,	brewTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price3_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price3_2
brewTea3Price3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3_4:
	LEA	DX,	brewTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price4_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price4_2
brewTea3Price4_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price4_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3_5:
	LEA	DX,	brewTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price5_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price5_2
brewTea3Price5_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price5_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3_6:
	LEA	DX,	brewTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price6_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price6_2
brewTea3Price6_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price6_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3_7:
	LEA	DX,	brewTea7
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price7_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price7_2
brewTea3Price7_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price7_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3_8:
	LEA	DX,	brewTea8
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price8_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price8_2
brewTea3Price8_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price8_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3_9:
	LEA	DX,	brewTea9
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	brewTea3Price9_1
	CMP 	order3Size[0],	'2'
	JE	brewTea3Price9_2
brewTea3Price9_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
brewTea3Price9_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end

tea_Macc3:
	CMP	order3Tea[1],'1'
	JE	JmaccTea3_1
	CMP	order3Tea[1],'2'
	JE	JmaccTea3_2
	CMP	order3Tea[1],'3'
	JE	JmaccTea3_3
	CMP	order3Tea[1],'4'
	JE	JmaccTea3_4
	CMP	order3Tea[1],'5'
	JE	JmaccTea3_5
	CMP	order3Tea[1],'6'
	JE	JmaccTea3_6
JmaccTea3_1:
	JMP	maccTea3_1
JmaccTea3_2:
	JMP	maccTea3_2
JmaccTea3_3:
	JMP	maccTea3_3
JmaccTea3_4:
	JMP	maccTea3_4
JmaccTea3_5:
	JMP	maccTea3_5
JmaccTea3_6:
	JMP	maccTea3_6
maccTea3_1:
	LEA	DX,	teaMacc1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	maccTea3Price1_1
	CMP 	order3Size[0],	'2'
	JE	maccTea3Price1_2
maccTea3Price1_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3Price1_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3_2:
	LEA	DX,	teaMacc2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	maccTea3Price2_1
	CMP 	order3Size[0],	'2'
	JE	maccTea3Price2_2
maccTea3Price2_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3Price2_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3_3:
	LEA	DX,	teaMacc3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	maccTea3Price3_1
	CMP 	order3Size[0],	'2'
	JE	maccTea3Price3_2
maccTea3Price3_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3Price3_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3_4:
	LEA	DX,	teaMacc4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	maccTea3Price4_1
	CMP 	order3Size[0],	'2'
	JE	maccTea3Price4_2
maccTea3Price4_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3Price4_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3_5:
	LEA	DX,	teaMacc5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	maccTea3Price5_1
	CMP 	order3Size[0],	'2'
	JE	maccTea3Price5_2
maccTea3Price5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3Price5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3_6:
	LEA	DX,	teaMacc6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	maccTea3Price6_1
	CMP 	order3Size[0],	'2'
	JE	maccTea3Price6_2
maccTea3Price6_1:
    	LEA	DX,	price_2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
maccTea3Price6_2:
    	LEA 	DX, 	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruit_Tea3:
	CMP	order3Tea[1],'1'
	JE	JfruitTea3_1
	CMP	order3Tea[1],'2'
	JE	JfruitTea3_2
	CMP	order3Tea[1],'3'
	JE	JfruitTea3_3
	CMP	order3Tea[1],'4'
	JE	JfruitTea3_4
	CMP	order3Tea[1],'5'
	JE	JfruitTea3_5
	CMP	order3Tea[1],'6'
	JE	JfruitTea3_6
JfruitTea3_1:
	JMP	fruitTea3_1
JfruitTea3_2:
	JMP	fruitTea3_2
JfruitTea3_3:
	JMP	fruitTea3_3
JfruitTea3_4:
	JMP	fruitTea3_4
JfruitTea3_5:
	JMP	fruitTea3_5
JfruitTea3_6:
	JMP	fruitTea3_6
fruitTea3_1:
	LEA	DX,	fruitTea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	fruitTea3Price1_1
	CMP 	order3Size[0],	'2'
	JE	fruitTea3Price1_2
fruitTea3Price1_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3Price1_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3_2:
	LEA	DX,	fruitTea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	fruitTea3Price2_1
	CMP 	order3Size[0],	'2'
	JE	fruitTea3Price2_2
fruitTea3Price2_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3Price2_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3_3:
	LEA	DX,	fruitTea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	fruitTea3Price3_1
	CMP 	order3Size[0],	'2'
	JE	fruitTea3Price3_2
fruitTea3Price3_1:
    	LEA	DX,	price_1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3Price3_2:
    	LEA 	DX, 	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3_4:
	LEA	DX,	fruitTea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	fruitTea3Price4_1
	CMP 	order3Size[0],	'2'
	JE	fruitTea3Price4_2
fruitTea3Price4_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3Price4_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3_5:
	LEA	DX,	fruitTea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	fruitTea3Price5_1
	CMP 	order3Size[0],	'2'
	JE	fruitTea3Price5_2
fruitTea3Price5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3Price5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3_6:
	LEA	DX,	fruitTea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	fruitTea3Price6_1
	CMP 	order3Size[0],	'2'
	JE	fruitTea3Price6_2
fruitTea3Price6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
fruitTea3Price6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea_3:	
	CMP	order3Tea[1],'1'
	JE	JTea3_1
	CMP	order3Tea[1],'2'
	JE	JTea3_2
	CMP	order3Tea[1],'3'
	JE	JTea3_3
	CMP	order3Tea[1],'4'
	JE	JTea3_4
	CMP	order3Tea[1],'5'
	JE	JTea3_5
	CMP	order3Tea[1],'6'
	JE	JTea3_6
JTea3_1:
	JMP	tea3_1
JTea3_2:
	JMP	tea3_2
JTea3_3:
	JMP	tea3_3
JTea3_4:
	JMP	tea3_4
JTea3_5:
	JMP	tea3_5
JTea3_6:
	JMP	tea3_6
tea3_1:
	LEA	DX,	tea1
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	tea3Price1_1
	CMP 	order3Size[0],	'2'
	JE	tea3Price1_2
tea3Price1_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3Price1_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3_2:
	LEA	DX,	tea2
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	tea3Price2_1
	CMP 	order3Size[0],	'2'
	JE	tea3Price2_2
tea3Price2_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3Price2_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3_3:
	LEA	DX,	tea3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	tea3Price3_1
	CMP 	order3Size[0],	'2'
	JE	tea3Price3_2
tea3Price3_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3Price3_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3_4:
	LEA	DX,	tea4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	tea3Price4_1
	CMP 	order3Size[0],	'2'
	JE	tea3Price4_2
tea3Price4_1:
    	LEA	DX,	price_3
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3Price4_2:
    	LEA 	DX, 	price_5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3_5:
	LEA	DX,	tea5
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	tea3Price5_1
	CMP 	order3Size[0],	'2'
	JE	tea3Price5_2
tea3Price5_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3Price5_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3_6:
	LEA	DX,	tea6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line

	; Print prize
    	LEA 	DX, 	price_msg
  	MOV 	AH, 	09H
    	INT 	21H
	CMP 	order3Size[0],	'1'
	JE	tea3Price6_1
	CMP 	order3Size[0],	'2'
	JE	tea3Price6_2
tea3Price6_1:
    	LEA	DX,	price_4
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
tea3Price6_2:
    	LEA 	DX, 	price_6
	MOV	AH,	09H
	INT	21H
	CALL 	new_line
    	JMP 	print3_tea_end
print3_tea_end:
    	; Print sugar level
    	LEA 	DX, 	size_msg
    	MOV 	AH, 	09H
    	INT 	21H

    	CMP 	order3Size[0], '1'
	JE	regularSize3
	CMP 	order3Size[0],	'2'
	JE	largeSize3
regularSize3:
    	LEA 	DX, 	size_1 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end3_print_size
largeSize3:
	LEA 	DX, 	size_2 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end3_print_size
end3_print_size:
	; Print sugar level
    	LEA 	DX, 	sugar_msg
    	MOV 	AH, 	09H
    	INT 	21H

    	CMP 	order3Sugar[0], 	'1'
	JE	normalSugar3
	CMP 	order3Sugar[0],	'2'
	JE	lessSugar3
	CMP 	order3Sugar[0],	'3'
	JE	halfSugar3
	CMP 	order3Sugar[0],	'4'
	JE	noSugar3
normalSugar3:
	LEA 	DX, 	sugar_1 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end3_print_sugar
lessSugar3:
	LEA 	DX, 	sugar_2 
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end3_print_sugar
halfSugar3:
	LEA 	DX, 	sugar_3
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end3_print_sugar
noSugar3:
	LEA 	DX, 	sugar_4
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
	JMP 	end3_print_sugar

end3_print_sugar:	
	; Print ice level
    	LEA 	DX, 	ice_msg
    	MOV 	AH, 	09H
    	INT 	21H
    	CMP 	order3Ice[0], 	'1'
	JE	normalIce3
	CMP 	order3Ice[0],	'2'
	JE	lessIce3
	CMP 	order3Ice[0],	'3'
	JE	noIce3

normalIce3:
	LEA 	DX, 	ice_1
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end3_print_ice
lessIce3:
	LEA 	DX, 	ice_2
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end3_print_ice
noIce3:
    	LEA 	DX, 	ice_3
	MOV 	AH, 	09H
    	INT 	21H	
	CALL	new_line
    	JMP 	end3_print_ice

end3_print_ice:
	RET
display_order3	ENDP

new_line PROC
    	MOV 	AH, 	02H
    	MOV 	DL, 	0DH
    	INT 	21H
    	MOV 	DL, 	0AH
    	INT 	21H
    	RET
new_line ENDP

errorMsg1	PROC
	CALL 	new_line
	MOV	AH,	09H
	LEA	DX, 	error_msg1
	INT	21H
	CALL 	new_line
	RET 
errorMsg1	ENDP

errorMsg	PROC
	CALL 	new_line
	MOV	AH,	09H
	LEA	DX, 	error_msg
	INT	21H
	CALL 	new_line
	RET 
errorMsg	ENDP

exit_program 	PROC
	MOV	menu_choice,0
	
    	MOV 	AH, 	4CH
    	INT 	21H
    	RET
exit_program 	ENDP


;------------------------------------------------Payment -----------------------------------------------------------

;------------------------------------------------ Get System Date ------------------------------------------------------
get_system_date PROC
    ; This procedure retrieves the current system date
    MOV AH, 2Ah            ; DOS interrupt to get system date
    INT 21h

    MOV current_year, CX   ; Store year in current_year
    MOV current_month, DH  ; Store month in current_month
    MOV current_day, DL    ; Store day in current_day
    RET
get_system_date ENDP



; ----------------- FETCH PRICE ----------------------

fetch_price PROC
	SHL CX,1 
	MOV BX,CX
    CMP DL, '1'         ; Check if it's regular size
    JE fetch_regular
    CMP DL, '2'         ; Check if it's large size
    JE fetch_large
    
    ; Error handling: If DL is neither '1' nor '2', return without action
    RET

fetch_regular:
    MOV AX, [SI+BX]        ; Get regular price from SI (price in cents)
    JMP store_price

fetch_large:
    MOV AX, [DI+BX]        ; Get large price from DI (price in cents)

store_price:
    MOV current_price, AX      ; Store the price in current_price
    ADD total_before_tax_res, AX   ; Add the current price to the total
    RET
fetch_price ENDP



; ----------------- ORDER ENTRY ----------------------

order_entry PROC
    ; Prompts user for tea, cup size, sugar level, and ice level for an order
    ; Input is stored in BX (tea type, size, sugar, ice level)

    ; Prompt for tea selection
    LEA DX, menu_prompt
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    MOV [BX], AL    ; Store tea selection

    ; Prompt for cup size
    ADD BX, 1
    LEA DX, size_prompt
    CALL prompt_input

    ; Prompt for sugar level
    ADD BX, 1
    LEA DX, sugar_prompt
    CALL prompt_input

    ; Prompt for ice level
    ADD BX, 1
    LEA DX, ice_prompt
    CALL prompt_input

    RET
order_entry ENDP

; ----------------- PROMPT INPUT HELPER ----------------------

prompt_input PROC
    MOV AH, 09H
    INT 21H
    MOV AH, 01H
    INT 21H
    MOV [BX], AL
    RET
prompt_input ENDP

; ----------------- PROCESS ORDERS ----------------------
process_orders PROC
    ; Processes up to 3 orders
    MOV AL, num_orders     ; Load number of orders into AL (8-bit register)
    MOV CL, AL             ; Move value to CL for counter
    MOV BX, OFFSET order1TeaStore
    CALL order_entry
    DEC CL                 ; Decrement counter
    JZ done_orders         ; If zero, jump to done

    ADD BX, 4              ; Move to next order's storage
    CALL order_entry
    DEC CL                 ; Decrement counter
    JZ done_orders         ; If zero, jump to done

    ADD BX, 4              ; Move to next order's storage
    CALL order_entry

done_orders:
    RET
process_orders ENDP



; ----------------- CALCULATE INDIVIDUAL ORDER ----------------------
calculate_individual_order PROC
    ; Calculate the price of an individual order based on tea type and size
    PUSH BX
    MOV AL, [BX+0]        ; Get the tea type
    MOV DL, [BX+2]      ; Get cup size ('1' for regular, '2' for large)
	XOR CX,CX
	MOV CL, [BX+1]
	SUB CL,'1'

    CMP AL, 'M'         ; Is it Milk Tea?
    JE process_milk_tea
    CMP AL, 'B'         ; Is it Brew Tea?
    JE process_brew_tea
    CMP AL, 'T'         ; Is it Macchiato?
    JE process_macchiato
    CMP AL, 'F'         ; Is it Fruit Tea?
    JE process_fruit_tea
    CMP AL, 'L'         ; Is it Tea Series?
    JE process_tea_series

    JMP finish_order    ; If invalid tea type, skip

process_milk_tea:
    LEA SI, milk_tea_regular
    LEA DI, milk_tea_large
    CALL fetch_price
    JMP finish_order

process_brew_tea:
    LEA SI, brew_tea_regular
    LEA DI, brew_tea_large
    CALL fetch_price
    JMP finish_order

process_macchiato:
    LEA SI, macchiato_regular
    LEA DI, macchiato_large
    CALL fetch_price
    JMP finish_order

process_fruit_tea:
    LEA SI, fruit_tea_regular
    LEA DI, fruit_tea_large
    CALL fetch_price
    JMP finish_order

process_tea_series:
    LEA SI, tea_regular
    LEA DI, tea_large
    CALL fetch_price
    JMP finish_order

finish_order:
    POP BX
    RET
calculate_individual_order ENDP




; ----------------- CALCULATE PAYMENT ----------------------
calculate_payment PROC
	mov ax,0

    ; Calculate price for each order
    MOV AL, num_orders
    CMP AL, 1
    JL skip_order1

    MOV BX, OFFSET order1TeaStore
    CALL calculate_individual_order

skip_order1:
	MOV AL, num_orders
    CMP AL, 2
    JL skip_order2

    MOV BX, OFFSET order2TeaStore
    CALL calculate_individual_order

skip_order2:
	MOV AL, num_orders
    CMP AL, 3
    JL finish_payment

    MOV BX, OFFSET order3TeaStore
    CALL calculate_individual_order

finish_payment:
    CALL calculate_sst_and_discount
    RET
calculate_payment ENDP



; ----------------- CALCULATE SST AND DISCOUNT ----------------------

calculate_sst_and_discount PROC
    ; Calculate SST (6%)
    MOV AX, total_before_tax_res   ; Load total before tax
    MOV CX, 6                      ; CX = 6 for 6%
    MUL CX                         ; Multiply by 6 (AX * 6)
    MOV BX, 100                    ; BX = 100 to divide by 100
    DIV BX                         ; Divide to get 6% (AX / 100)
    MOV sst_amount_res, AX         ; Store the SST amount

    ; Check if eligible for discount (> RM30.00, or 3000 cents)
    CMP total_before_tax_res, 3000 ; Compare with 3000 cents (RM 30.00)
    JLE no_discount                ; If less, skip discount

    ; Calculate discount (15%)
    MOV AX, total_before_tax_res   ; Load total before tax
    MOV CX, 15                     ; CX = 15 for 15%
    MUL CX                         ; Multiply by 15 (AX * 15)
    DIV BX                         ; Divide to get 15% (AX / 100)
    MOV discount_amount_res, AX    ; Store the discount amount

    ; Calculate final amount after SST and discount
    MOV AX, total_before_tax_res   ; Load total before tax
    ADD AX, sst_amount_res         ; Add SST
    SUB AX, discount_amount_res    ; Subtract discount
    MOV final_amount_res, AX       ; Store final amount
    JMP end_calculation            ; Skip the no-discount part

no_discount:
    ; If no discount, just add SST to total
    MOV AX, total_before_tax_res   ; Load total before tax
    ADD AX, sst_amount_res         ; Add SST
    MOV final_amount_res, AX       ; Store final amount

end_calculation:
    RET
calculate_sst_and_discount ENDP



; ----------------- DISPLAY RECEIPT ----------------------
display_receipt PROC
    CALL new_line
    LEA DX, receipt_header
    MOV AH, 09H
    INT 21H
    CALL new_line

    CMP num_orders, 1
    JL skip_order_display1

    MOV BX, OFFSET order1TeaStore
    CALL display_single_order

skip_order_display1:
    CMP num_orders, 2
    JL skip_order_display2
	CALL new_line
    MOV BX, OFFSET order2TeaStore
    CALL display_single_order

skip_order_display2:
    CMP num_orders, 3
    JL skip_order_display3
	CALL new_line
    MOV BX, OFFSET order3TeaStore
    CALL display_single_order

skip_order_display3:
    CALL display_total_before_tax
    CALL display_sst
    CALL display_discount
    CALL display_final_amount
	lea dx,payment_type
	mov ah,09H
	int 21h 

	cmp payment_choice,'1'
	je printCard 
	cmp payment_choice,'2'
	je printCash
	cmp payment_choice,'3'
	je printMobile
	printCard:
	lea dx,payment_method1
	mov ah,09H
	int 21h
	jmp donePrintPayment
	printCash:
	lea dx,payment_method2
	mov ah,09H
	int 21h
	jmp donePrintPayment
	printMobile:
	lea dx,payment_method3
	mov ah,09H
	int 21h
	jmp donePrintPayment
	donePrintPayment:
    CALL new_line
	call new_line
	mov total_before_tax_res,0       
	mov sst_amount_res,0
	mov discount_amount_res,0
	mov final_amount_res,0 
	mov payment_choice,0
	mov num_orders,0
	lea dx,thankyou
	mov ah,09H
	int 21h
	mov ah,01H
	int 21h
    RET
display_receipt ENDP



; ----------------- DISPLAY SINGLE ORDER ----------------------
display_single_order PROC
    ; Assumes BX contains the address of the tea order
    LEA DX, tea_msg
    MOV AH, 09H
    INT 21H


    ; Display tea type
    CMP BYTE PTR [BX], 'M'
    JE print_milk_tea
    CMP BYTE PTR [BX], 'B'
    JE call_print_brew_tea
    CMP BYTE PTR [BX], 'T'
    JE call_print_macchiato
    CMP BYTE PTR [BX], 'F'
    JE call_print_fruit_tea
    CMP BYTE PTR [BX], 'L'
    JE call_print_tea_series

    JMP done_order

	call_print_brew_tea:
	jmp print_brew_tea

	call_print_macchiato:
	jmp print_macchiato

	call_print_fruit_tea:
	jmp print_fruit_tea

	call_print_tea_series:
	jmp print_tea_series

print_milk_tea:
    LEA SI, milk_tea_regular
    LEA DI, milk_tea_large
	xor ch,ch
	mov cl, [bx+1]
	cmp cx, '1'
	je printMilk1
	cmp cx, '2'
	je printMilk2
	cmp cx, '3'
	je printMilk3
	cmp cx, '4'
	je printMilk4
	cmp cx, '5'
	je printMilk5
	cmp cx, '6'
	je printMilk6
	cmp cx, '7'
	je printMilk7
	cmp cx, '8'
	je printMilk8
	cmp cx, '9'
	je printMilk9
    
	printMilk1:
	lea dx,milkTea1
	mov ah,09H
	int 21h
    JMP size_selection
	printMilk2:
	lea dx,milkTea2
	mov ah,09H
	int 21h
    JMP size_selection
	printMilk3:
	lea dx,milkTea3
	mov ah,09H
	int 21h
    JMP size_selection
	printMilk4:
	lea dx,milkTea4
	mov ah,09H
	int 21h
    JMP size_selection
	printMilk5:
	lea dx,milkTea5
	mov ah,09H
	int 21h
    JMP size_selection
	printMilk6:
	lea dx,milkTea6
	mov ah,09H
	int 21h
    JMP size_selection
	printMilk7:
	lea dx,milkTea7
	mov ah,09H
	int 21h
    JMP size_selection
	printMilk8:
	lea dx,milkTea8
	mov ah,09H
	int 21h
    JMP size_selection
	printMilk9:
	lea dx,milkTea9
	mov ah,09H
	int 21h
    JMP size_selection
	
print_brew_tea:
    LEA SI, brew_tea_regular
    LEA DI, brew_tea_large
	xor ch,ch
	mov cl, [bx+1]
    cmp cx, '1'
	je printBrew1
	cmp cx, '2'
	je printBrew2
	cmp cx, '3'
	je printBrew3
	cmp cx, '4'
	je printBrew4
	cmp cx, '5'
	je printBrew5
	cmp cx, '6'
	je printBrew6
	cmp cx, '7'
	je printBrew7
	cmp cx, '8'
	je printBrew8
	cmp cx, '9'
	je printBrew9

	printBrew1:
	lea dx,brewTea1
	mov ah,09H
	int 21h
    JMP size_selection
	printBrew2:
	lea dx,brewTea2
	mov ah,09H
	int 21h
    JMP size_selection
	printBrew3:
	lea dx,brewTea3
	mov ah,09H
	int 21h
    JMP size_selection
	printBrew4:
	lea dx,brewTea4
	mov ah,09H
	int 21h
    JMP size_selection
	printBrew5:
	lea dx,brewTea5
	mov ah,09H
	int 21h
    JMP size_selection
	printBrew6:
	lea dx,brewTea6
	mov ah,09H
	int 21h
    JMP size_selection
	printBrew7:
	lea dx,brewTea7
	mov ah,09H
	int 21h
    JMP size_selection
	printBrew8:
	lea dx,brewTea8
	mov ah,09H
	int 21h
    JMP size_selection
	printBrew9:
	lea dx,brewTea9
	mov ah,09H
	int 21h
    JMP size_selection

print_macchiato:
    LEA SI, macchiato_regular
    LEA DI, macchiato_large
	xor ch,ch
	mov cl, [bx+1]
    cmp cx, '1'
	je printMacchiato1
	cmp cx, '2'
	je printMacchiato2
	cmp cx, '3'
	je printMacchiato3
	cmp cx, '4'
	je printMacchiato4
	cmp cx, '5'
	je printMacchiato5
	cmp cx, '6'
	je printMacchiato6

	printMacchiato1:
	lea dx,teaMacc1
	mov ah,09H
	int 21h
    JMP size_selection
	printMacchiato2:
	lea dx,teaMacc2
	mov ah,09H
	int 21h
    JMP size_selection
	printMacchiato3:
	lea dx,teaMacc3
	mov ah,09H
	int 21h
    JMP size_selection
	printMacchiato4:
	lea dx,teaMacc4
	mov ah,09H
	int 21h
    JMP size_selection
	printMacchiato5:
	lea dx,teaMacc5
	mov ah,09H
	int 21h
    JMP size_selection
	printMacchiato6:
	lea dx,teaMacc6
	mov ah,09H
	int 21h
    JMP size_selection

print_fruit_tea:
    LEA SI, fruit_tea_regular
    LEA DI, fruit_tea_large
	xor ch,ch
	mov cl, [bx+1]
    cmp cx, '1'
	je printFruit1
	cmp cx, '2'
	je printFruit2
	cmp cx, '3'
	je printFruit3
	cmp cx, '4'
	je printFruit4
	cmp cx, '5'
	je printFruit5
	cmp cx, '6'
	je printFruit6

	printFruit1:
	lea dx,fruitTea1
	mov ah,09H
	int 21h
    JMP size_selection
	printFruit2:
	lea dx,fruitTea2
	mov ah,09H
	int 21h
    JMP size_selection
	printFruit3:
	lea dx,fruitTea3
	mov ah,09H
	int 21h
    JMP size_selection
	printFruit4:
	lea dx,fruitTea4
	mov ah,09H
	int 21h
    JMP size_selection
	printFruit5:
	lea dx,fruitTea5
	mov ah,09H
	int 21h
    JMP size_selection
	printFruit6:
	lea dx,fruitTea6
	mov ah,09H
	int 21h
    JMP size_selection

print_tea_series:
    LEA SI, tea_regular
    LEA DI, tea_large
	xor ch,ch
	mov cl, [bx+1]
    cmp cx, '1'
	je printTea1
	cmp cx, '2'
	je printTea2
	cmp cx, '3'
	je printTea3
	cmp cx, '4'
	je printTea4
	cmp cx, '5'
	je printTea5
	cmp cx, '6'
	je printTea6

	printTea1:
	lea dx,tea1
	mov ah,09H
	int 21h
    JMP size_selection
	printTea2:
	lea dx,tea2
	mov ah,09H
	int 21h
    JMP size_selection
	printTea3:
	lea dx,tea3
	mov ah,09H
	int 21h
    JMP size_selection
	printTea4:
	lea dx,tea4
	mov ah,09H
	int 21h
    JMP size_selection
	printTea5:
	lea dx,tea5
	mov ah,09H
	int 21h
    JMP size_selection
	printTea6:
	lea dx,tea6
	mov ah,09H
	int 21h
    JMP size_selection

size_selection:
    CALL display_size_sugar_ice
    CALL display_price
    RET

done_order:
    RET
display_single_order ENDP

; ----------------- DISPLAY SIZE, SUGAR, ICE LEVEL ----------------------

display_size_sugar_ice PROC
    ; Assumes BX contains the address of the tea order details (size, sugar, and ice)
    ; Display cup size
	call new_line
    LEA DX, size_msg
    MOV AH, 09H
    INT 21H

	MOV CL,[BX+2]
    CMP CL, '1'      ; Check if regular size
    JE display_regular_size
    CMP CL, '2'      ; Check if large size
    JE display_large_size
    JMP done_display_size

display_regular_size:
    LEA DX, size_1               ; Assuming 'price_1' or other similar labels represent size names (Regular/Large)
    MOV AH, 09H
    INT 21H
    JMP done_display_size

display_large_size:
    LEA DX, size_2               ; Display large size
    MOV AH, 09H
    INT 21H

done_display_size:

    ; Display sugar level
	call new_line
    LEA DX, sugar_msg
    MOV AH, 09H
    INT 21H
    MOV AL, [BX+3]                ; Sugar level stored at BX+2
    CALL display_level            ; Custom procedure to display a level (e.g., sugar, ice)

    ; Display ice level
	call new_line
    LEA DX, ice_msg
    MOV AH, 09H
    INT 21H
    MOV AL, [BX+4]                ; Ice level stored at BX+3
    CALL display_level            ; Display ice level

    RET
display_size_sugar_ice ENDP


; ----------------- DISPLAY LEVEL ----------------------
display_level PROC
    ; Assumes AL contains the value to display (e.g., sugar/ice level)
    MOV DL, AL           ; DL holds the character to be printed
    MOV AH, 02H          ; DOS function to print a character (function 2 of INT 21h)
    INT 21H              ; Print the character in DL
    RET
display_level ENDP





; ----------------- DISPLAY PRICE ----------------------
display_price PROC
	call new_line
    LEA DX, price_msg
    MOV AH, 09H
    INT 21H

    ; Fetch and display the price using fetch_price procedure
    MOV AL, [BX]                   ; Get tea type from order
    MOV DL, [BX+2]                 ; Get size from order
	XOR CX,CX
	MOV CL, [BX+1]
	SUB CL,'1'
    CALL fetch_price               ; Fetch the price for this tea and size
	SUB total_before_tax_res, AX

    ; Display the price in RM.xx format
    MOV AX, current_price
    CALL display_amount
    CALL new_line
    RET
display_price ENDP



; ----------------- DISPLAY TOTAL BEFORE TAX ----------------------
display_total_before_tax PROC
    LEA DX, total_before_tax_msg   ; "Total before tax: RM"
    MOV AH, 09H
    INT 21H

    MOV AX, total_before_tax_res
    CALL display_amount
    CALL new_line
    RET
display_total_before_tax ENDP



; ----------------- DISPLAY SST ----------------------
display_sst PROC
    LEA DX, sst_msg                ; "SST (6%): RM"
    MOV AH, 09H
    INT 21H

    MOV AX, sst_amount_res
    CALL display_amount
    CALL new_line
    RET
display_sst ENDP



; ----------------- DISPLAY DISCOUNT ----------------------
display_discount PROC
    CMP discount_amount_res, 0
    JE no_discount_to_display

    LEA DX, discount_msg           ; "Applying 15% discount: RM"
    MOV AH, 09H
    INT 21H

    MOV AX, discount_amount_res
    CALL display_amount
    CALL new_line
    RET

no_discount_to_display:
    LEA DX, no_discount_msg        ; "No discount applied."
    MOV AH, 09H
    INT 21H
    CALL new_line
    RET
display_discount ENDP



; ----------------- DISPLAY FINAL AMOUNT ----------------------
display_final_amount PROC
    LEA DX, total_after_discount_msg ; "Total after discount: RM"
    MOV AH, 09H
    INT 21H

    MOV AX, final_amount_res
    CALL display_amount
    CALL new_line
    RET
display_final_amount ENDP


; ----------------- DISPLAY AMOUNT IN RM.xx FORMAT ----------------------
display_amount PROC
    ; Assumes AX contains the amount in cents
    PUSH AX              ; Save AX on the stack

    ; Divide the amount by 100 to get RM (Ringgit part) in AX
    MOV CX, 100          ; Divisor for converting cents to RM.xx format
    XOR DX, DX           ; Clear DX before dividing
    DIV CX               ; AX = RM, DX = cents (remainder)

	PUSH DX
    ; Convert RM (AX) to ASCII and display it
    CALL print_number     ; AX contains the Ringgit part
    MOV DL, '.'          ; Print decimal point
    MOV AH, 02H
    INT 21H

	POP DX
    ; Convert and display the cents (stored in DX)
    MOV AX, DX           ; Move the remainder (cents) into AX
    CALL print_number     ; AX contains the cents part

    POP AX               ; Restore AX
    RET
display_amount ENDP


; ----------------- PRINT NUMBER ----------------------

print_number PROC
    ; Assumes AX contains the number to be printed in decimal format
    ; This procedure will convert the number to ASCII and print it.

    PUSH AX              ; Save AX
    PUSH DX              ; Save DX (it may be needed)

    ; Convert number in AX to ASCII and print
    XOR CX, CX           ; Clear CX, will be used to count digits
    MOV BX, 10           ; Base 10 divisor

convert_loop:
    XOR DX, DX           ; Clear DX for division
    DIV BX               ; Divide AX by 10, quotient in AX, remainder in DX
    ADD DL, '0'          ; Convert remainder to ASCII
    PUSH DX              ; Save the remainder (digit) on the stack
    INC CX               ; Increment digit counter
    TEST AX, AX          ; Check if quotient is zero
    JNZ convert_loop     ; If not zero, continue converting

print_digits:
    POP DX               ; Pop digit from the stack
    MOV AH, 02H          ; DOS function to print a character
    INT 21H              ; Print the digit
    LOOP print_digits    ; Loop until all digits are printed

    POP DX               ; Restore DX
    POP AX               ; Restore AX
    RET
print_number ENDP



; ----------------- DISPLAY PAYMENT METHOD ----------------------

display_payment_method PROC
    LEA DX, payment_prompt
    MOV AH, 09H
    INT 21H

    MOV AH, 01H
    INT 21H
    MOV payment_choice, AL
	push ax
CALL new_line

	pop ax
    CMP AL, '1'
    JE select_card
    CMP AL, '2'
    JE select_cash
    CMP AL, '3'
    JE select_mobile

    ; Invalid choice handling
    LEA DX, invalid_choice
    MOV AH, 09H
    INT 21H
    JMP display_payment_method

select_card:
	call new_line
	lea dx,payment_method
	mov ah,09H
	int 21h
    LEA DX, payment_method1        ; "Credit/Debit Card"
    MOV AH, 09H
    INT 21H
    RET

select_cash:
	call new_line
	lea dx,payment_method
	mov ah,09H
	int 21h
    LEA DX, payment_method2        ; "Cash"
    MOV AH, 09H
    INT 21H
    RET

select_mobile:
	call new_line
	lea dx,payment_method
	mov ah,09H
	int 21h
    LEA DX, payment_method3        ; "Mobile Payment"
    MOV AH, 09H
    INT 21H
    RET


display_payment_method ENDP
END main