; fnv offset basis : 0x811c9dc5
; fnv prime : 16777619

global fnv

section .data
FNV_obasis equ 0x811c9dc5
FNV_prime equ 0x01000193

section .text

fnv:; fnv(string input) 
; rax is the hash
push rbx
mov rax, FNV_obasis
xor rbx, rbx

loop:
mov bl, byte [rdi]
xor rax, rbx
imul rax, rax, FNV_prime
add rdi, 1
cmp byte [rdi], 21

jns loop
pop rbx
ret
