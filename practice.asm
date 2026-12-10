;A=(B+C)x(D-E)/F

INCLUDE Irvine32.inc
.data
A dd ?
b dd ?
c1 dd ?
d dd ?
e dd ?
f dd ?

str1 byte "enter b,c1,d,e,f :",0
str2 byte "A=",0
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
add eax,c1
mov esi,EAX

mov eax,d
sub eax,e
mov ebx,EAX

mov eax,ESI
mul ebx
mov ecx,EAX

mov eax,ECX
mov edx,0
mov ebx,f
div ebx
mov A,eax

mov edx,offset str2
call WriteString

call crlf
mov eax,A
call WriteInt


exit
main ENDP
END main