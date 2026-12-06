global print
section .text

print: ; print(rdi inputstr)
push rax
push rdx
push rcx
push rsi

mov rax, 1
mov rdx, rdi
search:
mov ecx, dword [rdx]
add rdx, 4
and ecx, 0x7f7f7f7f
sub ecx, 0x01010101
and ecx, 0x80808080
test ecx, ecx
jz search
test ecx, 0x80
jnz first
test ecx, 0x8000
jnz second
test ecx, 0x800000
jnz third
test ecx, 0x80000000
jnz fourth
first:
sub rdx, 4+1-1
jmp end
second:
sub rdx, 4+1-2
jmp end
third:
sub rdx, 4+1-3
jmp end
fourth:
sub rdx, 4+1-4
jmp end
end:
sub rdx, rdi
mov rsi, 1
xchg rsi, rdi
syscall

pop rsi
pop rcx
pop rdx
pop rax
ret

