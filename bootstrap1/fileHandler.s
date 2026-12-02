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

openread: ; edited registers: rax, rdx, rsi
push rax
push rdx
push rsi

mov rax, 2
xor rsi,rsi
mov rdx, 644
syscall

test rax, rax
js badfile
mov dword [readfileDescriptor], eax

pop rsi
pop rdx
pop rax
ret


closeread: ; edited registers: rax, rdi
push rax
push rdi

xor rdi, rdi

mov rax, 3
mov edi, dword [readfileDescriptor]
syscall

pop rdi
pop rax
ret

closewrite: ; edited registers: rax, rdi
push rax
push rdi

xor rdi, rdi

mov rax, 3
mov edi, dword [writefileDescriptor]
syscall

pop rdi
pop rax
ret

readfile: ; rax is caller saved as the return value is bytes read
push rdi
push rsi
push rdx

; read(int filehandle, char* buffer, 1024)
xor rax, rax 
xor rdi, rdi
mov edi, dword [readfileDescriptor]
mov rsi, fileBuffer
mov rdx, 1024
syscall

pop rdx
pop rsi
pop rdi
ret

writefile: ; rsi and rdx are to be edited by the caller.
; rsi : texttowrite
; rdx : length of texttowrite

push rdi

; write(int filehandle, char* writingbuffer, amountofbytestowrite)
xor rdi, rdi
mov edi, dword [writefileDescriptor]
mov rax, 1
syscall

pop rdi
ret

badfile:
mov rsi, error
call println

mov rdi, rax
mov rax, 60
neg rdi
syscall

