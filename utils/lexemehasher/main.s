default rel
extern itos
global _start
section .data
lexemetable:
db '( ) { } . , / * + - asm int64 int32 int16 char ptr = == < <= >= > & | ^ deref while if else and or << >> " \ ', 0x27, ' \', 0

definebyte db ' db ', 0
zero db '0',0
t_times db 'times ',0

section .bss
hashmap resd 512 
section .text

_start:
lea rdi, [lexemetable]
mov rdi, -432798
call itos
loop:



