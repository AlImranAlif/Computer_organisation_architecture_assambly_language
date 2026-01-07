
.MODEL SMALL
.STACK 100H
.DATA
    M1 DB 'USER INPUT: $'
    M2 DB 0DH, 0AH, 'NUMBER OF 1 BITS: $'
    M3 DB 0DH, 0AH, 'OUTPUT: $'
    O_MSG DB 'ODD$'
    E_MSG DB 'EVEN$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    LEA DX, M1
    MOV AH, 09H
    INT 21H

    MOV BL, 0
    MOV CX, 8
INP:
    MOV AH, 01H
    INT 21H
    SUB AL, 30H
    SHL BL, 1
    OR BL, AL
    LOOP INP

    MOV BH, 0        ; COUNTER
    MOV CX, 8
COUNT:
    SHR BL, 1
    JNC SKIP
    INC BH
SKIP:
    LOOP COUNT

    LEA DX, M2
    MOV AH, 09H
    INT 21H
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H

    LEA DX, M3
    MOV AH, 09H
    INT 21H
    TEST BH, 1
    JZ EVEN_P
    LEA DX, O_MSG
    JMP DISPLAY_ALL
EVEN_P:
    LEA DX, E_MSG
DISPLAY_ALL:
    MOV AH, 09H
    INT 21H

    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
