; ============================================================================
; history.asm - Transaction History Feature Module
; Branch: feature/history
; ============================================================================

; ----------------------------------------------------------------------------
; LOG_TRANSACTION - Records a transaction into history_type & history_amt
; Input : BL = transaction type (1 = Deposit, 2 = Withdraw)
;         AX = transaction amount
; ----------------------------------------------------------------------------
LOG_TRANSACTION PROC
    PUSH SI
    PUSH CX

    MOV CX, history_count
    CMP CX, MAX_HISTORY
    JAE LOG_FULL                ; TODO (Teammate): Handle circular buffer / full history

    MOV SI, CX
    MOV history_type[SI], BL

    SHL SI, 1                   ; Word offset = index * 2
    MOV history_amt[SI], AX

    INC history_count

LOG_FULL:
    POP CX
    POP SI
    RET
LOG_TRANSACTION ENDP

; ----------------------------------------------------------------------------
; DO_CHECK_HISTORY - Displays all recorded transactions.
; ----------------------------------------------------------------------------
DO_CHECK_HISTORY PROC
    PRINT_STR history_hdr

    MOV CX, history_count
    CMP CX, 0
    JE  HIST_EMPTY

    XOR SI, SI                  ; Index = 0

HIST_LOOP:
    MOV AL, history_type[SI]
    CMP AL, 1
    JE  HIST_IS_DEP

    PRINT_STR hist_wdr_lbl
    JMP HIST_PRINT_AMT

HIST_IS_DEP:
    PRINT_STR hist_dep_lbl

HIST_PRINT_AMT:
    PUSH SI
    SHL SI, 1                   ; Word offset = index * 2
    MOV AX, history_amt[SI]
    CALL PRINT_NUMBER
    NEWLINE
    POP SI

    INC SI
    LOOP HIST_LOOP
    RET

HIST_EMPTY:
    PRINT_STR history_empty
    RET
DO_CHECK_HISTORY ENDP
