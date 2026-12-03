; ============================================================================
; input.asm - User Input Procedures
; Owner: Input / Validation Teammate
; ============================================================================

; ----------------------------------------------------------------------------
; GET_MENU_CHOICE - Reads a single character choice from keyboard
; Output: AL = ASCII character pressed
; ----------------------------------------------------------------------------
GET_MENU_CHOICE PROC
    MOV AH, 01h             ; DOS read character with echo
    INT 21h
    RET
GET_MENU_CHOICE ENDP

; ----------------------------------------------------------------------------
; READ_AMOUNT - Reads a multi-digit positive integer from keyboard (until Enter)
; Output: AX = parsed 16-bit unsigned integer
; ----------------------------------------------------------------------------
READ_AMOUNT PROC
    PUSH BX
    PUSH CX
    PUSH DX

    XOR BX, BX              ; BX will hold the accumulated result
    MOV CX, 10

RA_LOOP:
    MOV AH, 01h             ; Read char with echo
    INT 21h

    CMP AL, 0Dh             ; Check for Enter key (CR)
    JE  RA_DONE

    CMP AL, '0'             ; Ignore non-digit characters
    JB  RA_LOOP
    CMP AL, '9'
    JA  RA_LOOP

    SUB AL, '0'             ; Convert ASCII to digit (0..9)
    XOR AH, AH
    PUSH AX                 ; Save current digit

    MOV AX, BX
    MUL CX                  ; AX = BX * 10
    POP DX                  ; Restore digit into DX
    ADD AX, DX              ; AX = BX * 10 + digit
    MOV BX, AX
    JMP RA_LOOP

RA_DONE:
    MOV AX, BX
    POP DX
    POP CX
    POP BX
    RET
READ_AMOUNT ENDP

; ----------------------------------------------------------------------------
; PAUSE_SCREEN - Waits for any key press before returning to menu
; ----------------------------------------------------------------------------
PAUSE_SCREEN PROC
    PRINT_STR pause_msg
    MOV AH, 08h             ; Read char without echo
    INT 21h
    RET
PAUSE_SCREEN ENDP
