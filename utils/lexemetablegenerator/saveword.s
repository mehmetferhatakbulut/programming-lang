
global saveword
section .text

saveword: ;saves a word until a  space appears inside of the memory address specified 

; byte* finaladdress saveword(byte* wordstring, byte* saveaddress)

push rdi
push rsi
savewordloop: 
cmp byte [rdi], 0x21
js end
mov al, byte [rdi]
mov byte [rsi], al


add rdi, 1
add rsi, 1
jmp savewordloop

end:

mov byte [rsi], 0 ; null terminator

lea rax, [rsi+1] 
pop rsi
pop rdi
ret
