# Marian-Bank

A simple banking system in 8086 Assembly language where users can **Withdraw**, **Deposit**, **Check Balance**, **Check History**, and **Exit** the program.

## Project Structure

```text
Marian-Bank/
├── main.asm        # Entry point, shared .DATA, main menu loop
├── macros.inc      # Reusable macros (PRINT_STR, PRINT_CHAR, NEWLINE, CLEAR_SCREEN, EXIT_PROGRAM)
├── display.asm     # Banner, menu, goodbye screen, and PRINT_NUMBER helper
├── input.asm       # Keyboard menu input, READ_AMOUNT, and screen pause
├── withdraw.asm    # Withdraw feature (DO_WITHDRAW)
├── deposit.asm     # Deposit feature (DO_DEPOSIT)
├── balance.asm     # Check Balance feature (DO_CHECK_BALANCE)
└── history.asm     # Check History feature (LOG_TRANSACTION, DO_CHECK_HISTORY)
```

## Team Branches (5 Members)

1. `feature/withdraw` — `withdraw.asm`
2. `feature/deposit` — `deposit.asm`
3. `feature/balance` — `balance.asm`
4. `feature/history` — `history.asm`
5. `feature/ui-input` — `display.asm`, `input.asm`, `main.asm` (Menu & Exit flow)

## How to Run (EMU8086 / TASM / MASM)

1. Open `main.asm` in **EMU8086** (or assemble with **TASM** / **MASM**).
2. Ensure all `.asm` and `.inc` files are in the same directory so `INCLUDE` directives resolve.
3. Assemble and run `main.asm`.
