global println

section .text

println: ; void println(rsi inputstring)
push rax
push rdi
push rdx
push rcx

mov rax, 1
mov rdi, 1
mov rdx, rsi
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
mov byte [rdx], 10
sub rdx, rsi
syscall
add rdx, rsi
mov byte [rdx], 0

pop rcx
pop rdx
pop rdi
pop rax
ret


