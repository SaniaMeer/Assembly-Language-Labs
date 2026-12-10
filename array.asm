;Q: Write an assembly language program that initializes two arrays of size 5, takes input values from the user, and displays both arrays.
;Using any two sorting techniques, the program should:
;1.	Sort both arrays using the selected sorting techniques.
;2.	Display the sorted arrays.
;3.	Take an index from the user and delete the value at that index from both arrays.
;4.	Display the updated arrays after deletion.

INCLUDE Irvine32.inc

.data
arr1 DWORD 5 DUP(?)
arr2 DWORD 5 DUP(?)

msg1 BYTE "Enter 5 values for Array 1: ",0
msg2 BYTE "Enter 5 values for Array 2: ",0
msg3 BYTE "Original Arrays:",0
msg4 BYTE "Array 1 after Bubble Sort: ",0
msg5 BYTE "Array 2 after Selection Sort: ",0
msg6 BYTE "Enter index to delete (0-4): ",0
msg7 BYTE "Array 1 after deletion: ",0
msg8 BYTE "Array 2 after deletion: ",0
space BYTE " ",0

index DWORD ?

.code
main PROC

; Input Array 1
mov edx, OFFSET msg1
call WriteString

mov esi, OFFSET arr1
mov ecx, 5

L1:
    call ReadInt
    mov [esi], eax
    add esi, 4
    loop L1

; Input Array 2
mov edx, OFFSET msg2
call WriteString

mov esi, OFFSET arr2
mov ecx, 5

L2:
    call ReadInt
    mov [esi], eax
    add esi, 4
    loop L2

; Display Original Arrays
mov edx, OFFSET msg3
call Crlf
call WriteString
call Crlf

mov esi, OFFSET arr1
mov ecx, 5
L3:
    mov eax, [esi]
    call WriteInt
    add esi, 4
    loop L3

call Crlf

mov esi, OFFSET arr2
mov ecx, 5
L4:
    mov eax, [esi]
    call WriteInt
    add esi, 4
    loop L4

call Crlf

; Bubble Sort Array 1
mov ecx, 4

Outer1:
    mov esi, OFFSET arr1
    mov ebx, ecx

Inner1:
    mov eax, [esi]
    mov edx, [esi+4]

    cmp eax, edx
    jle Skip1

    mov [esi], edx
    mov [esi+4], eax

Skip1:
    add esi, 4
    dec ebx
    jnz Inner1

    loop Outer1

; Selection Sort Array 2
mov ecx, 4
mov edi, 0

Outer2:
    mov esi, OFFSET arr2
    mov eax, edi
    imul eax, 4
    add esi, eax

    mov ebx, edi
    mov edx, [esi]
    mov index, edi

    mov eax, edi
    inc eax

Inner2:
    cmp eax, 5
    jge Swap2

    mov esi, OFFSET arr2
    mov ebp, eax
    imul ebp, 4
    add esi, ebp

    mov ebp, [esi]
    cmp ebp, edx
    jge Next2

    mov edx, ebp
    mov index, eax

Next2:
    inc eax
    jmp Inner2

Swap2:
    mov esi, OFFSET arr2
    mov eax, edi
    imul eax, 4
    add esi, eax

    mov ebx, [esi]

    mov eax, index
    imul eax, 4
    mov esi, OFFSET arr2
    add esi, eax

    mov eax, [esi]
    mov [esi], ebx

    mov esi, OFFSET arr2
    mov ebx, edi
    imul ebx, 4
    add esi, ebx
    mov [esi], eax

    inc edi
    cmp edi, 4
    jl Outer2

; Display Sorted Arrays
mov edx, OFFSET msg4
call WriteString

mov esi, OFFSET arr1
mov ecx, 5

L5:
    mov eax, [esi]
    call WriteInt
    add esi, 4
    loop L5

call Crlf

mov edx, OFFSET msg5
call WriteString

mov esi, OFFSET arr2
mov ecx, 5

L6:
    mov eax, [esi]
    call WriteInt
    add esi, 4
    loop L6

call Crlf

; Take Index
mov edx, OFFSET msg6
call WriteString
call ReadInt
mov index, eax

cmp eax, 0
jl ExitProgram
cmp eax, 4
jg ExitProgram

; Delete from Array 1
mov ecx, 4
sub ecx, index
mov esi, index
imul esi, 4

L7:
    cmp ecx, 0
    je Done1

    mov eax, [arr1+esi+4]
    mov [arr1+esi], eax

    add esi, 4
    dec ecx
    jmp L7

Done1:

; Delete from Array 2
mov ecx, 4
sub ecx, index
mov esi, index
imul esi, 4

L8:
    cmp ecx, 0
    je Done2

    mov eax, [arr2+esi+4]
    mov [arr2+esi], eax

    add esi, 4
    dec ecx
    jmp L8

Done2:

; Display Array 1 after deletion
mov edx, OFFSET msg7
call WriteString

mov esi, OFFSET arr1
mov ecx, 4

L9:
    mov eax, [esi]
    call WriteInt
    add esi, 4
    loop L9

call Crlf

; Display Array 2 after deletion
mov edx, OFFSET msg8
call WriteString

mov esi, OFFSET arr2
mov ecx, 4

L10:
    mov eax, [esi]
    call WriteInt
    add esi, 4
    loop L10

ExitProgram:
exit

main ENDP
END main
