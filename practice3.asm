; A=((B x C)+(D-E)) mod F

INCLUDE Irvine32.inc
.data
a dd ?
b dd ?
c1 dd ?
d dd ?
e dd ?
f dd ?

str1 byte "enter b,c1,d,e,f :",0
str2 byte "a =",0

.code
main PROC
mov edx,offset str1
call WriteString

call ReadInt
mov b,EAX

call ReadInt
mov c1,EAX

call ReadInt
mov d,EAX

call ReadInt
mov e,EAX

call ReadInt
mov f,EAX

mov eax,b
mul c1
mov esi,EAX

mov eax,d
sub eax,e
mov ebx,EAX

add esi,EBX
mov eax,esi

mov edx,0
mov ecx,f
div ECX

mov a,EDX

mov edx,offset str2
call WriteString
call crlf
mov eax,a
call WriteInt


    exit
main ENDP
END main