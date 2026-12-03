; ============================================================================
; macros.inc - Reusable 8086 Assembly Macros for Marian Bank
; Assembler: EMU8086 / TASM / MASM compatible (16-bit DOS)
; ============================================================================

; Print a '$'-terminated string from .DATA
PRINT_STR MACRO msg
    LEA DX, msg
    MOV AH, 09h
    INT 21h
ENDM

; Print a single character
PRINT_CHAR MACRO char
    MOV DL, char
    MOV AH, 02h
    INT 21h
ENDM

; Print carriage return + line feed (newline)
NEWLINE MACRO
    MOV DL, 0Dh
    MOV AH, 02h
    INT 21h
    MOV DL, 0Ah
    MOV AH, 02h
    INT 21h
ENDM

; Clear the screen using BIOS video interrupt 10h
CLEAR_SCREEN MACRO
    MOV AX, 0003h
    INT 10h
ENDM

; Terminate program and return to DOS
EXIT_PROGRAM MACRO
    MOV AH, 4Ch
    INT 21h
ENDM
