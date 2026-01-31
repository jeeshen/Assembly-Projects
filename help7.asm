.MODEL SMALL
.STACK

twoDigitDisplay macro value
    local ending,twoDigit
    xor ax,ax
    cmp value,9
    ja twoDigit
    mov dl,'0'
    mov ah,02h
    int 21h
    mov dl,value
    add dl,'0'
    mov ah,02h
    int 21h
    jmp ending
    twoDigit:
    mov al,value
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
    ending:
endm

.DATA
	newline db 0dh, 0ah, "$"
	
	d_PromptFoodCost 			db 0dh, 0ah, 0dh, 0ah
								db " ===================================================", 0dh, 0ah
								db "                   ADD NEW ORDER ", 0dh, 0ah
								db " ===================================================", 0dh, 0ah
								db "  Enter the price of food selected (RM)   > $"
	d_PromptCustLocation  		db "	 ----------------------------", 0dh, 0ah
								db "	 |      YOUR LOCATION       | ", 0dh, 0ah
								db "	 ----------------------------", 0dh, 0ah
								db "	 | 1. Taman Bunga Raya area | ", 0dh, 0ah
								db "	 | 2. Taman Melati area     | ", 0dh, 0ah
								db "	 | 3. Wangsa Maju LRT area  | ", 0dh, 0ah
								db "	 | 4. Danau Kota area       | ", 0dh, 0ah
								db "	 | 5. Gombak area           | ", 0dh, 0ah
								db "	 ----------------------------", 0dh, 0ah
								db "  Please choose your current location      > $"
							
	d_PromptRestaurantLocation 	db "	 ----------------------------", 0dh, 0ah
								db "	 |    RESTAURANT LOCATION   | ", 0dh, 0ah
								db "	 ----------------------------", 0dh, 0ah
								db "	 | 1. Taman Bunga Raya area | ", 0dh, 0ah
								db "	 | 2. Taman Melati area     | ", 0dh, 0ah
								db "	 | 3. Wangsa Maju LRT area  | ", 0dh, 0ah
								db "	 | 4. Danau Kota area       | ", 0dh, 0ah
								db "	 | 5. Gombak area           | ", 0dh, 0ah
								db "	 ----------------------------", 0dh, 0ah
								db "  Please choose the restaurant location    > $"
								
	d_PromptUrgent 	  db 0dh, 0ah, "  Urgent delivery ? [+ RM 2] (Y/N)         > $"
	d_ConfirmOrder 	  db 0dh, 0ah, "  Confirm Order ? (Y/N)                    > $"
	d_CancelOrder	  db 0dh, 0ah, 0dh, 0ah, "  Order Cancelled.", 0dh, 0ah,"$"
	d_OrderConfirmation db 0dh, 0ah, 0dh, 0ah, "  Order Placed Successfully ! Proceeding to Payment...", 0dh, 0ah, 0dh, 0ah, "$"
	
	d_PrintDeliveryCost db 0dh, 0ah, "  Delivery Cost : RM $"
	d_FoodCost db ?
	d_CustLocation db ?
	d_RestaurantLocation db ?
	d_UrgentChoice db ?
	d_NewHours dw ?
	d_NewMinutes dw ?
	d_Hours dw ?
	d_Minutes dw ?
	d_StatusIP db "In Progress $"
	d_StatusDL db "Delivered $"
	d_StatusCC db "Cancel $"
	d_HistoryTitle1  	db 0dh, 0ah, 0dh, 0ah
						db "     =================================================================", 0dh, 0ah,"$"
	d_HistoryTitle2		db "                         ORDER HISTORY - $"
	d_HistoryTitle3		db 10,13,"     =================================================================", 0dh, 0ah, "$"
	d_PrintNoRecord 	db "                            No Record Found !              ", 0dh, 0ah
						db "     -----------------------------------------------------------------", 0dh, 0ah, "$"
	d_PrintOrderIDp1  	db "                              [Order ID : $"
	d_PrintOrderIDp2  	db "]$"
	d_PrintOrderDate	db 0dh, 0ah
						db "       Order Date      : $"
	d_PrintOrderTime	db 0dh, 0ah
						db "       Order Time      : $"
	d_PrintLocation		db 0dh, 0ah
						db "       Location        : $"
	d_PrintArrow		db " <- $"
	d_PrintDelCost		db 0dh, 0ah
						db "       Delivery Cost   : RM $"
	d_PrintEstimateTime	db 0dh, 0ah
						db "       Estimated Time  : $"
	d_PrintOrderStatus	db 0dh, 0ah
						db "       Order Status    : $"
	d_PrintLine			db 0dh, 0ah
						db "     ----------------------------------------------------------------- ", 0dh, 0ah, "$"
	d_PromtContinue		db 0dh, 0ah
						db "     [Press any key to continue] $"
	
	; Delivery Cost Calculation
	d_BaseFee db 4
	d_UrgentFee db 2
	d_AdditionalDistanceFee db 0
	d_DeliveryCost db ?
	
	; Error Message
	d_ErrorMsg db 0dh, 0ah, "  Invalid Input. Please enter again.", 0dh, 0ah, "$"
	
	para_list label byte
	max_len db 20
	act_len db ?
	input_data db 20 dup ("$")
	
	;arrays
	index db 0
	indexArr db 30 dup ('$')
	locationArr db 30 dup('$')
	restaurantArr db 30 dup('$')
	delivery db 30 dup(0)
	deliveryCent db 30 dup(30)
	estimateTime db 30 dup(0)
	status db 30 dup('$')
    hourArr db 30 dup(0)
	minuteArr db 30 dup(0)
	secondArr db 30 dup(0)
	yearArr db 30 dup(0)
	monthArr db 30 dup(0)
	dayArr db 30 dup(0)
	year db "2024$"
    place1 db 'Taman Bunga Raya Area$'
	place2 db 'Taman Melati Area$'
	place3 db 'Wangsa Maju LRT Area$'
	place4 db 'Danau Kota Area$'
	place5 db 'Gombak Area$'

	estHourArr db 30 dup(0)
	estMinuteArr db 30 dup(2)
	estSecondArr db 30 dup(0)
	
	; delete these ====
	menu db 0dh, 0ah
		 db "1. Add Order", 0dh, 0ah
		 db "2. Display Order", 0dh, 0ah 
		 db "Enter your choice > $"
	
.CODE
MAIN PROC
	MOV AX, @DATA
	MOV DS, AX
	
	MENU_CALL:
		MOV AH, 09H
		LEA DX, menu
		INT 21H
		MOV AH, 01H
		INT 21H
		CMP AL, '1'
		JE CALL_ADD_ORDER
		CMP AL, '2'
		JE CALL_DISPLAY_ORDER
		JMP EXIT 
	
	CALL_ADD_ORDER:
		CALL ADD_ORDER
		JMP MENU_CALL
		
	CALL_DISPLAY_ORDER:
		CALL DISPLAY_ORDER
		JMP MENU_CALL
	
	EXIT:
		MOV AX, 4C00H
		INT 21H
MAIN ENDP

ADD_ORDER PROC
	; Prompt Order ===========================
	; Food Cost ------------------------
	MOV AH, 09H
	LEA DX, d_PromptFoodCost
	INT 21H
	; Read Input
	MOV AH, 0ah
	LEA DX, para_list
	INT 21H
	MOV d_FoodCost, AL

	xor dx,dx
	mov dl,index 
	mov si,dx
	mov indexArr[si],dl
	; Current Location ------------------
	CURRENT_LOCATION:
		MOV AH, 09H
		LEA DX, newline
		INT 21H
		MOV AH, 09H
		LEA DX, newline
		INT 21H
		MOV AH, 09H
		LEA DX, d_PromptCustLocation
		INT 21H
		; Read Input
		MOV AH, 01H
		INT 21H
		; Validation
		CMP AL, '1'
		JE STORE_LOCATION_C
		CMP AL, '2'
		JE STORE_LOCATION_C
		CMP AL, '3'
		JE STORE_LOCATION_C
		CMP AL, '4'
		JE STORE_LOCATION_C
		CMP AL, '5'
		JE STORE_LOCATION_C
		; If input is not between 0-5, jump back
		MOV AH, 09H
		LEA DX, d_ErrorMsg
		INT 21H
		JMP CURRENT_LOCATION
		
	STORE_LOCATION_C:
		MOV locationArr[si], al
	; Restaurant Location ---------------
	RESTAURANT_LOCATION: 
		MOV AH, 09H
		LEA DX, newline
		INT 21H
		MOV AH, 09H
		LEA DX, newline
		INT 21H
		MOV AH, 09H
		LEA DX, d_PromptRestaurantLocation
		INT 21H
		; Read Input
		MOV AH, 01H
		INT 21H
		; Validation
		CMP AL, '1'
		JE STORE_LOCATION_R
		CMP AL, '2'
		JE STORE_LOCATION_R
		CMP AL, '3'
		JE STORE_LOCATION_R
		CMP AL, '4'
		JE STORE_LOCATION_R
		CMP AL, '5'
		JE STORE_LOCATION_R
		; If input is not between 0-5, jump back
		MOV AH, 09H
		LEA DX, d_ErrorMsg
		INT 21H
		JMP RESTAURANT_LOCATION
		
	STORE_LOCATION_R:
		MOV restaurantArr[si], AL         ; Only store if valid input
	
	; Urgent Prompt
	URGENT_INPUT:
		MOV AH, 09H
		LEA DX, d_PromptUrgent
		INT 21H
		; Input
		MOV AH, 01H
		INT 21H
		; Validation
		CMP AL, 'Y'
		JE STORE_URGENT
		CMP AL, 'y'
		JE STORE_URGENT
		CMP AL, 'N'
		JE STORE_URGENT
		CMP AL, 'n'
		JE STORE_URGENT
		MOV AH, 09H
		LEA DX, d_ErrorMsg
		INT 21H
		JMP URGENT_INPUT
		; Store 
		STORE_URGENT:
			MOV d_UrgentChoice, AL
	
	; Confirm order 
	CONFIRM_ORDER:
		MOV AH, 09H
		LEA DX, d_ConfirmOrder
		INT 21H
		; Read input 
		MOV AH, 01H
		INT 21H
		; Validation
		CMP AL, 'Y'
		CMP AL, 'y'
		JE CALL_CAL_DELIVERY_COST
		CMP AL, 'N'
		CMP Al, 'n'
		JE CANCEL_ORDER
		
		MOV AH, 09H
		LEA DX, d_ErrorMsg
		INT 21H
		JMP CONFIRM_ORDER
		
	CALL_CAL_DELIVERY_COST:
		CALL CAL_DELIVERY_COST
		CALL STORE_DELIVERY_DATA ; after payment made, cannot call in main
		inc index 
		JMP EXIT_ADD_ORDER
		
	CANCEL_ORDER:
		; Print order cancel
		MOV AH, 09H
		LEA DX, d_CancelOrder
		INT 21H
		
	EXIT_ADD_ORDER:
		RET
ADD_ORDER ENDP

CAL_DELIVERY_COST PROC
	; Additional Distance Fee ======================
	CMP locationArr[si], '2'
	JE FROM_2_TO
	CMP locationArr[si], '3'
	JE FROM_3_TO
	CMP locationArr[si], '4'
	JE FROM_4_TO
	CMP locationArr[si], '5'
	JE FROM_5_TO
	JMP CAL_D_COST
	
	FROM_2_TO:
		CMP restaurantArr[si], '4'
		JE ADDITIONAL_1
		CMP restaurantArr[si], '5'
		JE ADDITIONAL_2
		JMP CAL_D_COST
		
	FROM_3_TO:
		CMP restaurantArr[si], '4'
		JE ADDITIONAL_1
		CMP restaurantArr[si], '5'
		JE ADDITIONAL_2
		JMP CAL_D_COST
		
	FROM_4_TO:
		CMP restaurantArr[si], '3'
		JE ADDITIONAL_1
		CMP restaurantArr[si], '5'
		JE ADDITIONAL_2
		JMP CAL_D_COST
		
	FROM_5_TO:
		CMP restaurantArr[si], '3'
		JE ADDITIONAL_1
		CMP restaurantArr[si], '4'
		JE ADDITIONAL_2
		JMP CAL_D_COST
		
	ADDITIONAL_1: 
		MOV d_AdditionalDistanceFee, 1
		JMP CAL_D_COST
		
	ADDITIONAL_2: 
		MOV d_AdditionalDistanceFee, 2
		JMP CAL_D_COST
	
	
	; Calculate Delivery Cost ========================
	CAL_D_COST: 
		MOV AL, d_BaseFee
		ADD AL, d_AdditionalDistanceFee
		MOV delivery[si], AL
	
	
	; Urgent Fee ==================================
	URGENT:
		MOV AL, d_UrgentChoice
		CMP AL, 'Y'
		CMP AL, 'y'
		JE ADD_URGENT
		CMP AL, 'N'
		CMP AL, 'n'
		JE ORDER_OUTPUT
		
	; Add urgent fee if Y
	ADD_URGENT: 
		MOV AL, d_UrgentFee
		ADD delivery[si], AL
	
	
	; Print Output/Double Confirm ===============
	ORDER_OUTPUT:
		MOV AH, 09H
		LEA DX, newline
		INT 21H
		MOV AH, 09H
		LEA DX, d_PrintDeliveryCost
		INT 21H
		MOV AH, 02H
		MOV DL, delivery[si]
		ADD DL, 30H
		INT 21H
		mov dl,'.'
		int 21H 
		twoDigitDisplay deliveryCent[si]
		MOV AH, 09H
		LEA DX, newline
		INT 21H
	
	RET
CAL_DELIVERY_COST ENDP

STORE_DELIVERY_DATA PROC
	; Store data  ===================================================
	xor ah,ah
	MOV Al, index    ; Load 8-bit value into AL
	MOV SI, Ax           ; Move 16-bit value from AX to SI
	
    mov ah, 2Ch     
    int 21h          
      
    mov hourArr[si], ch   
    mov minuteArr[si], cl 
    mov secondArr[si], dh 
    
    mov ah,2ah
    int 21h
    mov monthArr[si], dh 
    mov dayArr[si], dl    
    
    mov al,hourArr[si]
    mov estHourArr[si],al
    mov al,minuteArr[si]
    add estMinuteArr[si],al
    mov al,secondArr[si] 
	mov estSecondArr[si],al
    cmp d_AdditionalDistanceFee,1
    je add8minute
    cmp d_AdditionalDistanceFee,2
    je add15minute
    cmp d_AdditionalDistanceFee,0
    je checkUrgent
    
    add8minute:
    add estMinuteArr[si],8
    jmp checkUrgent
    
    add15minute:
    add estMinuteArr[si],15
    checkUrgent:
	mov d_additionalDistanceFee,0
    cmp d_UrgentChoice,'Y'
    je minus1Minute
    cmp d_UrgentChoice,'y'
    je minus1Minute
    jmp checkNumber
    
    minus1Minute:
    dec estMinuteArr[si]
    checkNumber:
    cmp estMinuteArr, 59
    ja deduct60
    jmp doneCheck  
    deduct60:
    sub estMinuteArr[si],60
    inc estHourArr[si]
    doneCheck:
	RET
STORE_DELIVERY_DATA ENDP

DISPLAY_ORDER PROC
	MOV AH, 09H
	LEA DX, d_HistoryTitle1
	INT 21H
	MOV AH, 09H
	LEA DX, d_HistoryTitle2
	INT 21H
	mov ah, 2Ch     
    int 21h
    mov dl,'['
    mov ah,02h
    int 21h          
    twoDigitDisplay ch
    mov dl,':'
    mov ah,02h
    int 21h
    twoDigitDisplay cl
    mov dl,':'
    mov ah,02h
    int 21h
    twoDigitDisplay dh  
    mov dl,']'
    mov ah,02h
    int 21h
    MOV AH, 09H
	LEA DX, d_HistoryTitle3
	INT 21H
	xor ch,ch
	MOV Cl, index
	CMP cl, 0
	JE PRINT_NO_RECORD
	MOV SI, 0
	JMP DISPLAY_LOOP
	
	PRINT_NO_RECORD:
		MOV AH, 09H
		LEA DX, d_PrintNoRecord
		INT 21H
		RET
	
	DISPLAY_LOOP:
	    cmp cl,0
	    jne continuePrint
		MOV AH, 09H
		LEA DX, d_PromtContinue
		INT 21H
	    mov ah,01h
	    int 21h
	    ret
	    continuePrint:
		; Display Order Details
		; [Order ID : 1]
		MOV AH, 09H
		LEA DX, d_PrintOrderIDp1
		INT 21H
		MOV AH, 02H
		MOV DL, indexArr[SI]
		add dl,'1'
		INT 21H
		MOV AH, 09H
		LEA DX, d_PrintOrderIDp2
		INT 21H
		
		; Order Details
		; Order Date
		MOV AH, 09H
		LEA DX, d_PrintOrderDate
		INT 21H
		twoDigitDisplay dayArr[si]
		mov dl,'/'
		mov ah,02h
		int 21h
		twoDigitDisplay monthArr[si]
		mov dl,'/'
		mov ah,02h
		int 21h
		lea dx,year
		mov ah,09h
		int 21h
		
		; Order Time
		LEA DX, d_PrintOrderTime
		INT 21H
		twoDigitDisplay hourArr[si]
		mov dl,':'
		mov ah,02h
		int 21h
		twoDigitDisplay minuteArr[si]
		mov dl,':'
		mov ah,02h
		int 21h
		twoDigitDisplay secondArr[si]
		
		; Order Location 
		MOV AH, 09H
		LEA DX, d_PrintLocation
		INT 21H
		cmp locationArr[SI],'1'
		je printLocation1
		cmp locationArr[SI],'2'
		je printLocation2
		cmp locationArr[SI],'3'
		je printLocation3
		cmp locationArr[SI],'4'
		je printLocation4
		cmp locationArr[SI],'5'
		je printLocation5
		
		printLocation1:
		lea dx,place1
		jmp printLocation
		printLocation2:
		lea dx,place2
		jmp printLocation
		printLocation3:
		lea dx,place3
		jmp printLocation
		printLocation4:
		lea dx,place4
		jmp printLocation
		printLocation5:
		lea dx,place5
		printLocation:
		mov ah,09h
		int 21h
		
		LEA DX, d_PrintArrow
		INT 21H
		
		cmp restaurantArr[SI],'1'
		je printRestaurant1
		cmp restaurantArr[SI],'2'
		je printRestaurant2
		cmp restaurantArr[SI],'3'
		je printRestaurant3 
		cmp restaurantArr[SI],'4'
		je printRestaurant4
		cmp restaurantArr[SI],'5'
		je printRestaurant5
		
		printRestaurant1:
		lea dx,place1
		jmp printRestaurant
		printRestaurant2:
		lea dx,place2
		jmp printRestaurant
        printRestaurant3:
		lea dx,place3
		jmp printRestaurant
		printRestaurant4:
		lea dx,place4
		jmp printRestaurant
		printRestaurant5:
		lea dx,place5
		jmp printRestaurant
		printRestaurant:
		mov ah,09h
		int 21h
		
		; Order Cost 
		MOV AH, 09H
		LEA DX, d_PrintDelCost
		INT 21H
		MOV AH, 02H
		MOV DL, delivery[SI]
		add dl,'0'
		INT 21H
		mov dl,'.'
		int 21h
		twoDigitDisplay deliveryCent
		
		; Estimated Time =============================================
		MOV AH, 09H
		LEA DX, d_PrintEstimateTime
		INT 21H
		twoDigitDisplay estHourArr[si]
		mov dl,':'
		mov ah,02h
		int 21h
		twoDigitDisplay estMinuteArr[si]
		mov dl,':'
		mov ah,02h
		int 21h
		twoDigitDisplay estSecondArr[si]
		
		; Order Status ================================================
		push cx 
		lea dx,d_PrintOrderStatus
		mov ah,09h
		int 21h
		; Order Status
		mov ah, 2Ch
        int 21h
        
        
        cmp ch,estHourArr[si]
        jb PRINT_IP_STATUS    
        cmp cl,estMinuteArr[si]
        jb PRINT_IP_STATUS
		cmp dh,estSecondArr[si]
        jae PRINT_DL_STATUS 
		jmp PRINT_IP_STATUS
		
		PRINT_IP_STATUS:
			MOV AH, 09H
			LEA DX, d_StatusIP
			INT 21H
			MOV AH, 09H
			LEA DX, d_PrintLine
			INT 21H
			JMP endPrint
			
		PRINT_DL_STATUS:
			MOV AH, 09H
			LEA DX, d_StatusDL
			INT 21H
			MOV AH, 09H
			LEA DX, d_PrintLine
			INT 21H
			JMP endPrint
			
		endPrint:
		pop cx
		dec cl
		inc si
	CALL DISPLAY_LOOP
			
	END_DISPLAY:
		RET
DISPLAY_ORDER ENDP


END MAIN