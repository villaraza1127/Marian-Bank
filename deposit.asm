; ============================================================================
; deposit.asm - Deposit Feature Module
; Branch: feature/deposit
; ============================================================================

; ----------------------------------------------------------------------------
; DO_DEPOSIT - Prompts for deposit amount, validates it, updates balance,
;              and logs the transaction.
; ----------------------------------------------------------------------------
DO_DEPOSIT PROC
    PRINT_STR deposit_hdr
    PRINT_STR deposit_prompt
    CALL READ_AMOUNT            ; Returns amount in AX

    ; TODO (Teammate): Add full validation (e.g., max deposit / overflow check)
    CMP AX, 0
    JLE DEP_INVALID

    ADD balance, AX             ; Add amount to balance
    MOV temp_amount, AX

    ; Log transaction (Type 1 = Deposit)
    MOV BL, 1
    CALL LOG_TRANSACTION

    PRINT_STR deposit_ok
    RET

DEP_INVALID:
    PRINT_STR deposit_err
    RET
DO_DEPOSIT ENDP
