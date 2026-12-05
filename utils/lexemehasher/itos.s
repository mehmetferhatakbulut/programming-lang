default rel
global itos
section .bss
string resb 64

section .text

itos: ; int to string(integertoconvert ) returns string

push rdx
push rcx
mov rax, rdi
lea rdi, [string]
test rax, rax
jns nonnegative

neg rax ; negate and get the absolute value
mov byte [rdi], '-'
add rdi, 1

nonnegative:
mov rcx, 10
loop:
xor rdx, rdx
cmp rax, 10
js end

idiv ecx
add edx, '0'

mov byte [rdi], dl
add rdi, 1

jmp loop
end:
add eax, '0'
mov byte [rdi], al
add rdi, 1


mov byte [rdi], 0
sub rdi, 1 ; insert a 0 at the end

mov rdx, rdi ; last point of string

sub rdi, string
add rdi, 1 ; actual length of string

lea rcx, [string]

cmp byte [string], '-'
jnz nonnegativeskip

sub rdi, 1 ; actual length of string
add rcx, 1

nonnegativeskip:


sar rdi, 1 ; get half the length of the string to reverse
xchg rcx, rdi

revert:
mov al, byte [rdi]
xchg al, byte [rdx]
mov byte [rdi], al

add rdi, 1
sub rdx, 1
sub rcx, 1
jnz revert

lea rax, [string]
pop rcx
pop rdx
ret
