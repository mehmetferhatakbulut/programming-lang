default rel

extern println

global openread
global openwrite

global writefile
global readfile

global closeread
global closewrite

global readfileDescriptor ; file handle for the file to read 
global writefileDescriptor ; file handle for the resulting asm output

global fileBuffer

section .data align=16

error db 'File not found',10,0 ; there are probably errors about file ownership aswell, but for the first bootstrap I am not going to worry about those.

section .bss align=16

readfileDescriptor resd 1

writefileDescriptor resd 1

fileBuffer resb 1024

resb 1 ; end of file 

section .text

txtsearch: ; opposite of the logic used in print and println.s - txtsearch() - changed registers: rcx
push rcx
mov rdx, fileBuffer+1024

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
; jz firstone
firstone:
; add rdx, 0
jmp endc
secondone:
add rdx, 1
jmp endc
thirdone:
add rdx, 2
jmp endc
fourthone:
add rdx, 3
; jmp endc

endc:
sub rdx, fileBuffer

pop rcx
ret

openwrite: ; edited registers: rax, rdx, rsi
push rax
push rdx
push rsi

mov rax, 2
mov rsi, 1101 ; truncate (1000), create if doesn't exist (100), write (1)
mov rdx, 666 ; read and write permissions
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


closeread:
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
