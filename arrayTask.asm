
INCLUDE Irvine32.inc

.data
arr1 DWORD 5 DUP(?)
arr2 DWORD 5 DUP(?)
arr3 DWORD 10 DUP(?)

count DWORD 0

msg1 BYTE "Enter 5 integers for first array: ",0
msg2 BYTE "Enter 5 integers for second array: ",0
msg3 BYTE "Merged array without duplicates: ",0

.code
main PROC

    ; Input first array
    mov edx, OFFSET msg1
    call WriteString

    mov esi, 0
    mov ecx, 5

L0:
    call ReadInt
    mov arr1[esi], eax
    add esi, 4
    loop L0

    ; Input second array
    mov edx, OFFSET msg2
    call WriteString

    mov esi, 0
    mov ecx, 5

L00:
    call ReadInt
    mov arr2[esi], eax
    add esi, 4
    loop L00

    ; Copy first array into arr3
    mov esi, 0
    mov ecx, 5

L1:
    mov eax, arr1[esi]
    mov ebx, count
    mov arr3[ebx], eax

    add esi, 4
    add count, 4
    loop L1

    ; Check second array
    mov esi, 0
    mov ecx, 5

L2:
    mov eax, arr2[esi]
    mov ebx, 0

L3:
    cmp ebx, count
    je L4

    cmp eax, arr3[ebx]
    je L5

    add ebx, 4
    jmp L3

L4:
    mov ebx, count
    mov arr3[ebx], eax
    add count, 4

L5:
    add esi, 4
    loop L2

    ; Display merged array
    mov edx, OFFSET msg3
    call WriteString

    mov esi, 0
    mov ecx, count
    mov ebx, 0

L6:
    cmp ebx, ecx
    je L7

    mov eax, arr3[esi]
    call WriteInt
    call Crlf

    add esi, 4
    add ebx, 4
    jmp L6

L7:
    exit

main ENDP
END main
