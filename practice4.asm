;y=(a+b)/c1+d

INCLUDE Irvine32.inc
.data
a dd ?
b dd ?
c1 dd ?
d dd ?
y dd ?

str1 byte "enter a,b,c1,d :",0
str2 byte "y =",0

.code
main PROC
mov edx,offset str1
call WriteString

call ReadInt
mov a,EAX

call ReadInt
mov b,EAX

call ReadInt
mov c1,EAX

call ReadInt
mov d,EAX

mov eax,a
add eax,b
mov esi,EAX

mov eax,c1
add eax,d
mov ebx,EAX

mov eax,ESI
mov ecx,EBX
mov edx,0
div ecx
mov y,EAX

mov edx,offset str2
call WriteString
call crlf
mov eax,y
call WriteInt


    exit
main ENDP
END main