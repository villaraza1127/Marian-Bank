; ============================================================================
; main.asm - Entry Point & Shared State for Marian Bank
; Application: Marianbank (Simple Banking System in 8086 Assembly)
; Features   : Withdraw, Deposit, Check Balance, Check History, Exit
; ============================================================================

.MODEL SMALL
.STACK 100h

INCLUDE macros.inc

.DATA
    ; --- Shared Account State ---
    balance         DW 1000         ; Initial balance (e.g., 1000)
    temp_amount     DW 0            ; Temporary storage for user input amount

    ; --- Transaction History Buffers (up to 10 entries) ---
    MAX_HISTORY     EQU 10
    history_count   DW 0
    ; Type: 1 = Deposit, 2 = Withdraw
    history_type    DB MAX_HISTORY DUP(0)
    history_amt     DW MAX_HISTORY DUP(0)

    ; --- UI / Menu Messages ---
    banner_msg      DB '========================================', 0Dh, 0Ah
                    DB '           MARIAN BANK SYSTEM           ', 0Dh, 0Ah
                    DB '========================================', 0Dh, 0Ah, '$'

    menu_msg        DB 0Dh, 0Ah
                    DB '  [1] Withdraw', 0Dh, 0Ah
                    DB '  [2] Deposit', 0Dh, 0Ah
                    DB '  [3] Check Balance', 0Dh, 0Ah
                    DB '  [4] Check History', 0Dh, 0Ah
                    DB '  [5] Exit', 0Dh, 0Ah
                    DB '----------------------------------------', 0Dh, 0Ah
                    DB 'Enter your choice (1-5): $'

    invalid_msg     DB 0Dh, 0Ah, 'Invalid choice! Please select 1-5.', 0Dh, 0Ah, '$'
    pause_msg       DB 0Dh, 0Ah, 'Press any key to continue...$'
    goodbye_msg     DB 0Dh, 0Ah, 'Thank you for banking with Marian Bank! Goodbye.', 0Dh, 0Ah, '$'

    ; --- Withdraw Messages ---
    withdraw_hdr    DB 0Dh, 0Ah, '--- WITHDRAW ---', 0Dh, 0Ah, '$'
    withdraw_prompt DB 'Enter amount to withdraw: $'
    withdraw_ok     DB 0Dh, 0Ah, 'Withdrawal successful! (TODO: implement full logic)', 0Dh, 0Ah, '$'
    withdraw_err    DB 0Dh, 0Ah, 'Insufficient balance or invalid amount!', 0Dh, 0Ah, '$'

    ; --- Deposit Messages ---
    deposit_hdr     DB 0Dh, 0Ah, '--- DEPOSIT ---', 0Dh, 0Ah, '$'
    deposit_prompt  DB 'Enter amount to deposit: $'
    deposit_ok      DB 0Dh, 0Ah, 'Deposit successful! (TODO: implement full logic)', 0Dh, 0Ah, '$'
    deposit_err     DB 0Dh, 0Ah, 'Invalid deposit amount!', 0Dh, 0Ah, '$'

    ; --- Check Balance Messages ---
    balance_hdr     DB 0Dh, 0Ah, '--- CHECK BALANCE ---', 0Dh, 0Ah, '$'
    balance_lbl     DB 'Current Balance: PHP $'

    ; --- Check History Messages ---
    history_hdr     DB 0Dh, 0Ah, '--- TRANSACTION HISTORY ---', 0Dh, 0Ah, '$'
    history_empty   DB 'No transactions recorded yet.', 0Dh, 0Ah, '$'
    hist_dep_lbl    DB '  [+] Deposit : PHP $'
    hist_wdr_lbl    DB '  [-] Withdraw: PHP $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

MENU_LOOP:
    CALL SHOW_BANNER
    CALL SHOW_MENU
    CALL GET_MENU_CHOICE        ; Returns ASCII choice in AL

    CMP AL, '1'
    JE  OPT_WITHDRAW
    CMP AL, '2'
    JE  OPT_DEPOSIT
    CMP AL, '3'
    JE  OPT_BALANCE
    CMP AL, '4'
    JE  OPT_HISTORY
    CMP AL, '5'
    JE  OPT_EXIT

    ; Invalid input
    PRINT_STR invalid_msg
    CALL PAUSE_SCREEN
    JMP MENU_LOOP

OPT_WITHDRAW:
    CALL DO_WITHDRAW
    CALL PAUSE_SCREEN
    JMP MENU_LOOP

OPT_DEPOSIT:
    CALL DO_DEPOSIT
    CALL PAUSE_SCREEN
    JMP MENU_LOOP

OPT_BALANCE:
    CALL DO_CHECK_BALANCE
    CALL PAUSE_SCREEN
    JMP MENU_LOOP

OPT_HISTORY:
    CALL DO_CHECK_HISTORY
    CALL PAUSE_SCREEN
    JMP MENU_LOOP

OPT_EXIT:
    CALL SHOW_GOODBYE
    EXIT_PROGRAM
MAIN ENDP

; --- Include Feature & Helper Modules ---
INCLUDE display.asm
INCLUDE input.asm
INCLUDE withdraw.asm
INCLUDE deposit.asm
INCLUDE balance.asm
INCLUDE history.asm

END MAIN
