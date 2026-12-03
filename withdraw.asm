; ============================================================================
; withdraw.asm - Withdraw Feature Module
; Branch: feature/withdraw
; ============================================================================

; ----------------------------------------------------------------------------
; DO_WITHDRAW - Prompts for withdrawal amount, validates against balance,
;               updates balance, and logs the transaction.
; ----------------------------------------------------------------------------
DO_WITHDRAW PROC
    PRINT_STR withdraw_hdr
    PRINT_STR withdraw_prompt
    CALL READ_AMOUNT            ; Returns amount in AX

    ; TODO (Teammate): Add full validation (e.g., max limit, zero check)
    CMP AX, 0
    JLE WDR_INVALID

    CMP AX, balance
    JA  WDR_INVALID             ; Insufficient funds

    SUB balance, AX             ; Deduct amount from balance
    MOV temp_amount, AX

    ; Log transaction (Type 2 = Withdraw)
    MOV BL, 2
    CALL LOG_TRANSACTION

    PRINT_STR withdraw_ok
    RET

WDR_INVALID:
    PRINT_STR withdraw_err
    RET
DO_WITHDRAW ENDP
