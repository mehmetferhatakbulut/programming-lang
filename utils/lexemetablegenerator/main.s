default rel
extern getword
extern itos
extern fnv
extern print
extern println
global _start
section .data
lexemetable:
db '( ) { } . , / * + - array [ ] asm int64 int32 int16 unsigned char ptr = == < <= >= > & | ^ deref while if else and or << >> " \ ', 0x27, ' \', 0
; there are hash collisions
definebyte db ' db ', 0
zero db '0',0
t_times db 'times ',0
space db ' ', 0

section .bss
hashmap resd 512 
section .text

_start:
mov rsi, 0
mainloop:
lea rdi, [lexemetable]
call getword
mov rdi, rax
call fnv
and rax, 511 ; hash % 512
sub rax,1
fixcollision:
add rax, 1
test dword [rax*4+hashmap], 0xffffffff
jnz fixcollision

mov dword [rax*4+hashmap],32



cmp byte [rsi+lexemetable], 0
jnz mainloop

lea rdi, [definebyte+1]
call print
lea rdi, [zero]
call println

lea rdi, [hashmap]
xor rcx, rcx


jumptableloop:
mov eax, dword [rdi+rcx*4]
test eax, eax

jnz donotcallzero
xor rbx, rbx
call zerocounter
xchg rdi, rbx
sub rdi, 1
jz collision
call itos
lea rdi, [t_times]
call print
mov rdi, rax
call print
lea rdi, [space]
call print
lea rdi, [definebyte]
call print
lea rdi, [zero]
call println

collision:

xchg rbx, rdi
donotcallzero:

add rcx, 1
cmp rcx, 512
jnz jumptableloop

mov rax, 60
mov rdi, 0
syscall

zerocounter: 
add rbx, 1
add rcx, 1
cmp rcx, 512
jge endcounter
test dword [rdi+rcx*4], 0xffffffff
jnz endcounter

jmp zerocounter
endcounter:
sub rcx, 1
ret

cheese:
xchg rbx, rbx
ret
