
INCLUDE Irvine32.inc

.data
    num1 DWORD ?
    num2 DWORD ?
    result DWORD ?

    msg1 BYTE "Enter first number: ", 0
    msg2 BYTE "Enter second number: ", 0
    msg3 BYTE "Greater number is: ", 0

.code
main PROC

    ; Get first number
    mov edx, OFFSET msg1
    call WriteString
    call ReadInt
    mov num1, eax

    ; Get second number
    mov edx, OFFSET msg2
    call WriteString
    call ReadInt
    mov num2, eax

    ; Pass numbers to GREATER procedure
    push num2
    push num1
    call GREATER

    ; Display returned greater number
    mov result, eax
    mov edx, OFFSET msg3
    call WriteString

    mov eax, result
    call WriteInt

    call Crlf

    exit
main ENDP


GREATER PROC

    ; Get both numbers from stack
    mov eax, [esp+4]
    mov ebx, [esp+8]

    ; Compare both numbers
    cmp eax, ebx
    jge firstGreater

    mov eax, ebx
    jmp finish

firstGreater:
    ; EAX already contains first number

finish:
    ret 8

GREATER ENDP

END main
