default rel
global getword
section .bss
stringBuffer resb 64
section .text

skip:; skip(string buffer, cursor)
push rax
xor rax, rax
skiploop:
mov al, byte [rdi+rsi]
cmp al, 0x21
jns return
add rsi, 1
jmp skiploop
return:
pop rax
ret

getword: ; getword(string buffer, cursor) returns stringbuffer pointer
call skip
call movestring
ret

movestring: ; movestringtobuffer(string buffer, cursor)
push rcx
xor rax, rax
xor rcx, rcx ; rcx is the buffer's counter

movestrloop:
mov al, byte [rdi,rsi]
cmp al, 0x21
js endstrloop

mov byte [ecx+stringBuffer], al
add rsi, 1
add ecx,1
jmp movestrloop
endstrloop:

mov byte [ecx+stringBuffer], 0

pop rcx
lea rax, [stringBuffer]
ret
