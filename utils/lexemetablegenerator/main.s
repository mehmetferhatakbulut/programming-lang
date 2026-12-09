default rel
extern getword
extern itos
extern fnv
extern print

extern allocate
extern free
extern heapstart
extern heapend

extern saveword

extern println
global _start
section .data
lexemetable:
db '( ) { } . , / * + - array [ ] asm int64 int32 int16 unsigned char ptr = == < <= >= > & | ^ deref while if else and or << >> " \ ', 0x27, 0
; there are hash collisions
definedword db ' dd ', 0
zero db '0',0
t_times db 'times ',0
space db ' ', 0

section .bss
hashmap resd 512 
section .text

_start:
mov rsi, 0
call allocate
mainloop:
lea rdi, [lexemetable]

mov r8d, dword [heapend] ; to be used later as the starting address of the string


call getword
mov rdi, rax
mov r9, rax ; address of the resulting word buffer
mov r10, rsi

movzx rsi, dword [heapend]

call saveword

mov dword [heapend], eax

mov rsi, r10

mov rdi, r9
call fnv
and rax, 511 ; hash % 512
sub rax,1
fixcollision:
add rax, 1
test dword [rax*4+hashmap], 0xffffffff
jnz fixcollision

mov dword [rax*4+hashmap], r8d ;starting address of the lexeme string


cmp byte [rsi+lexemetable], 0
jnz mainloop

lea rdi, [definedword+1]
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
lea rdi, [definedword]
call print
lea rdi, [zero]
call println

collision:
xchg rbx, rdi
jmp continue
donotcallzero:

xchg rbx, rdi

lea rdi, [definedword]
call print
xchg rdi, rax
call println
xchg rdi, rax
xchg rbx,rdi

continue:

add rcx, 1
cmp rcx, 512
jnz jumptableloop


endofprogram:
call free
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

