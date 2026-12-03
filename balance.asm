; ============================================================================
; balance.asm - Check Balance Feature Module
; Branch: feature/balance
; ============================================================================

; ----------------------------------------------------------------------------
; DO_CHECK_BALANCE - Displays the user's current account balance.
; ----------------------------------------------------------------------------
DO_CHECK_BALANCE PROC
    PRINT_STR balance_hdr
    PRINT_STR balance_lbl

    MOV AX, balance
    CALL PRINT_NUMBER           ; Prints AX in decimal
    NEWLINE

    ; TODO (Teammate): Add account summary or formatting enhancements if needed
    RET
DO_CHECK_BALANCE ENDP
