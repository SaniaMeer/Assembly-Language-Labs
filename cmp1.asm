;Take three numbers A, B, and C as input.
; - If A > B, store 1 in X.
; - Otherwise, if B < C, store 2 in X.
; - Otherwise, store 3 in X.
INCLUDE Irvine32.inc

.data
    a dd ?
    b dd ?
    c1 dd ?
    x dd ?

    str1 byte "Enter a value for a, b, c1: ", 0

.code
    main PROC
        ;input from user
        mov  edx, offset str1
        call WriteString
        call ReadInt
        mov  a, eax

        call ReadInt
        mov  b, eax

        call ReadInt
        mov  c1, EAX

        mov eax,a
        cmp eax,b
        ja l1

        mov eax,b
        cmp eax,c1
        jb l2
        mov x,3
        jmp next

        l1:
        mov x,1
        jmp next

        l2:
        mov x,2
        jmp next
        

        next:
        exit
    main endp
    end main
