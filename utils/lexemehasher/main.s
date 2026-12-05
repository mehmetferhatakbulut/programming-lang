default rel
extern getword
extern itos
extern fnv
global _start
section .data
lexemetable:
db '( ) { } . , / * + - asm int64 int32 int16 unsigned char ptr = == < <= >= > & | ^ deref while if else and or << >> " \ ', 0x27, ' \', 0

definebyte db ' db ', 0
zero db '0',0
t_times db 'times ',0

section .bss
hashmap resd 512 
section .text

_start:
mov rsi, 0
loop:
lea rdi, [lexemetable]
call getword
mov rdi, rax
call fnv
and rax, 511 ; hash % 512

mov dword [hashmap+rax],32

cmp byte [rdi+rsi], 0
jnz loop

mov rax, 60
mov rdi, 0
syscall


