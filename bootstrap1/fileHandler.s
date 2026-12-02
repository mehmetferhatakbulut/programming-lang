default rel
extern print
global openread
global openwrite
global closeWrite
global writefile
global fileBuffer
global readfile
global close
global closeWrite
global writefileDescriptor
extern println
section .data align=16
error db 'File not found',10,0

section .bss align=16
fileDescriptor resd 1
writefileDescriptor resd 1
fileBuffer resb 512
zero resb 1

section .text

txtsearch:
push rcx
mov rdx, fileBuffer+512
search:
sub rdx, 4
mov ecx, dword [rdx]
and ecx, 0x7f7f7f7f
sub ecx, 0x01010101
test ecx, 0x80808080
jnz search
test ecx, 0x80
jz fourthone
test ecx, 0x8000
jz thirdone
test ecx, 0x800000
jz secondone
; test ecx, 0x80000000
firstone:
add rdx, 1
jmp endc
secondone:
add rdx, 2
jmp endc
thirdone:
add rdx, 3
jmp endc
fourthone:
add rdx, 4
endc:
sub rdx, fileBuffer

pop rcx
ret

openwrite:
push rax
push rdx
push rsi
mov rax, 2
mov rsi, 1101
mov rdx, 666
syscall
test rax, rax
js badfile
mov dword [writefileDescriptor], eax
pop rsi
pop rdx
pop rax
ret

openread:
push rax
push rdx
push rsi
mov rax, 2
xor rsi,rsi
mov rdx, 644
syscall
test rax, rax
js badfile
mov dword [fileDescriptor], eax
pop rsi
pop rdx
pop rax
ret


close:
push rax
push rdi
xor rdi, rdi

mov rax, 3
mov edi, dword [fileDescriptor]
syscall
pop rdi
pop rax
ret
closeWrite:
push rax
push rdi
xor rdi, rdi
mov rax, 3
mov edi, dword [writefileDescriptor]
syscall
pop rdi
pop rax
ret

badfile:
mov rsi, error
call println

mov rax, 60
pop rdi
neg rdi
syscall

readfile: ; rax is caller saved
push rdi
push rsi
push rdx
xor rax, rax
xor rdi, rdi
mov edi, dword [fileDescriptor]
mov rsi, fileBuffer
mov rdx, 512
syscall

pop rdx
pop rsi
pop rdi
ret

writefile:
push rdi
push rsi
push rdx
mov rsi, fileBuffer
mov edi, dword [writefileDescriptor]
call txtsearch
mov rax, 1
syscall
pop rdx
pop rsi
pop rdi
ret
