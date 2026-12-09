default rel ; the stack is probably going to be cluttered. a One-time heap allocation for the variables' names

global heapstart
global heapend
global allocate
global free

section .data
heapstart dd 0
heapend dd 0 ; pretty much like a vector, keeps track of the memory space available after a write

section .text

allocate: ; heapstart and heapend get set up
push rax
push rdi

mov eax,  12 
xor rdi, rdi ; get current program break
syscall ; brk(0)

lea rdi, [rax+0x5000] 

mov dword [heapend], eax

mov dword [heapstart], eax ; start of the address
mov rax, 12
syscall ; brk(address+0x5000)

pop rdi
pop rax
ret

free:
push rdi

xor rdi, rdi ; clear the upper 32 bits just in case
mov edi, dword [heapstart] 
mov rax, 12
syscall ; brk(address)

pop rdi
ret

