;Implement linear queue data structure in assembly

INCLUDE Irvine32.inc

.data
    queue DWORD 5 DUP(?)
    front DWORD -1
    rear DWORD -1

    msg1 BYTE "1. Enqueue",0
    msg2 BYTE "2. Dequeue",0
    msg3 BYTE "3. Display",0
    msg4 BYTE "4. Exit",0
    msg5 BYTE "Enter your choice: ",0
    msg6 BYTE "Enter value: ",0
    msg7 BYTE "Queue is Full!",0
    msg8 BYTE "Queue is Empty!",0
    msg9 BYTE "Queue elements: ",0
    msg10 BYTE "Invalid choice!",0

.code
main PROC

menu:
    call Crlf
    mov edx, OFFSET msg1
    call WriteString
    call Crlf

    mov edx, OFFSET msg2
    call WriteString
    call Crlf

    mov edx, OFFSET msg3
    call WriteString
    call Crlf

    mov edx, OFFSET msg4
    call WriteString
    call Crlf

    mov edx, OFFSET msg5
    call WriteString
    call ReadInt

    cmp eax, 1
    je enqueue

    cmp eax, 2
    je dequeue

    cmp eax, 3
    je display

    cmp eax, 4
    je exitProgram

    mov edx, OFFSET msg10
    call WriteString
    jmp menu

enqueue:
    cmp rear, 4
    je fullQueue

    call Crlf
    mov edx, OFFSET msg6
    call WriteString
    call ReadInt

    inc rear
    mov ebx, rear
    mov queue[ebx*4], eax

    cmp front, -1
    jne menu

    mov front, 0
    jmp menu

fullQueue:
    mov edx, OFFSET msg7
    call WriteString
    jmp menu

dequeue:
    cmp front, -1
    je emptyQueue

    mov ebx, front
    mov eax, queue[ebx*4]
    call WriteInt
    call Crlf

    mov eax, front
    cmp eax, rear
    je resetQueue

    inc front
    jmp menu

resetQueue:
    mov front, -1
    mov rear, -1
    jmp menu

emptyQueue:
    mov edx, OFFSET msg8
    call WriteString
    jmp menu

display:
    cmp front, -1
    je emptyQueue

    mov edx, OFFSET msg9
    call WriteString

    mov ecx, front

displayLoop:
    mov eax, rear
    cmp ecx, eax
    jg menu

    mov ebx, ecx
    mov eax, queue[ebx*4]
    call WriteInt
    call Crlf

    inc ecx
    jmp displayLoop

exitProgram:
    exit

main ENDP
END main
