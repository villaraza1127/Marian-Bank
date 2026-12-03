; ============================================================================
; display.asm - Screen & Number Formatting Procedures
; Owner: UI / Display Teammate
; ============================================================================

; Clears screen and displays the Marian Bank banner
SHOW_BANNER PROC
    CLEAR_SCREEN
    PRINT_STR banner_msg
    RET
SHOW_BANNER ENDP

; Displays the main menu options
SHOW_MENU PROC
    PRINT_STR menu_msg
    RET
SHOW_MENU ENDP

; Displays the goodbye message before exit
SHOW_GOODBYE PROC
    PRINT_STR goodbye_msg
    RET
SHOW_GOODBYE ENDP

; ----------------------------------------------------------------------------
; PRINT_NUMBER - Prints an unsigned 16-bit integer in AX to the screen
; Input : AX = number to print (0..65535)
; Output: None (registers preserved)
; ----------------------------------------------------------------------------
PRINT_NUMBER PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0               ; Digit counter
    MOV BX, 10              ; Divisor

    CMP AX, 0
    JNE PN_CONVERT
    PRINT_CHAR '0'
    JMP PN_DONE

PN_CONVERT:
    XOR DX, DX              ; Clear DX before DIV
    DIV BX                  ; AX = AX / 10, DX = remainder
    PUSH DX                 ; Save digit on stack
    INC CX
    CMP AX, 0
    JNE PN_CONVERT

PN_PRINT_LOOP:
    POP DX
    ADD DL, '0'             ; Convert digit to ASCII
    MOV AH, 02h
    INT 21h
    LOOP PN_PRINT_LOOP

PN_DONE:
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUMBER ENDP
