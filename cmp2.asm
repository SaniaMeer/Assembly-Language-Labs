;Take three numbers and print the greatest
INCLUDE Irvine32.inc

.data
    a dd ?
    b dd ?
    c1 dd ?

    str1 byte "Enter a value for a, b, c1: ", 0
    str2 byte "greatest: ", 0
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

        l1:
        cmp eax,c1
        jg print
        mov eax,c1

        print:
        mov edx,offset str2
        call WriteString
        call WriteInt
        next:
        exit
    main endp
    end main
