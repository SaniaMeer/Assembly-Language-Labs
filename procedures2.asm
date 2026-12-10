
INCLUDE Irvine32.inc

.data
    num DWORD ?
    msg BYTE "Enter a number: ", 0

.code
main PROC

    ; Get number from user
    mov edx, OFFSET msg
    call WriteString
    call ReadInt
    mov num, eax

    ; Pass number to TABLE procedure
    push num
    call TABLE

    exit
main ENDP


TABLE PROC

    ; Get number from stack
    mov eax, [esp+4]

    mov ecx, 10
    mov ebx, 1

L1:
    ; Multiply number by counter
    push eax
    mul ebx

    call WriteDec
    call Crlf

    pop eax
    inc ebx
    loop L1

    ret 4

TABLE ENDP

END main
