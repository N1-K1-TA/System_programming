format ELF64
public main
extrn initscr
extrn start_color
extrn init_pair
extrn attrset
extrn addch
extrn refresh
extrn getch
extrn endwin
section '.text' executable
main:
    push rbp
    mov rbp,rsp
    cmp edi,2
    jl error
    mov rdi,[rsi+8]
    xor esi,esi
    xor edx,edx
    mov eax,2                 ; open
    syscall
    test rax,rax
    js error
    mov [fd],rax
    mov rdi,rax
    xor esi,esi
    mov edx,2
    mov eax,8                 ; lseek: размер файла
    syscall
    test rax,rax
    jle error
    mov [len],rax
    mov rdi,[fd]
    xor esi,esi
    xor edx,edx
    mov eax,8
    syscall
    xor edi,edi
    mov rsi,[len]
    mov edx,3
    mov r10d,22h              ; MAP_PRIVATE | MAP_ANONYMOUS
    mov r8,-1
    xor r9d,r9d
    mov eax,9                 ; mmap
    syscall
    test rax,rax
    js error
    mov [buf],rax
    mov [pos],0
read_more:
    mov rdi,[fd]
    mov rsi,[buf]
    add rsi,[pos]
    mov rdx,[len]
    sub rdx,[pos]
    jz read_done
    xor eax,eax               ; read
    syscall
    test rax,rax
    js error
    jz read_done
    add [pos],rax
    jmp read_more
read_done:
    mov rax,[pos]
    mov [len],rax
    mov rdi,[fd]
    mov eax,3
    syscall
    call initscr
    call start_color
    mov [color],1
pairs:
    mov edi,[color]
    mov esi,edi               ; красный, зеленый, желтый, синий
    xor edx,edx
    call init_pair
    inc [color]
    cmp [color],5
    jl pairs
    mov [color],1
    mov [pos],0
next_char:
    mov rax,[pos]
    cmp rax,[len]
    jae done
    mov rdx,[buf]
    movzx eax,byte [rdx+rax]
    mov [char_code],eax
    cmp eax,32
    je space
    cmp eax,10
    je space
    cmp eax,9
    je space
    cmp eax,13
    je space
    mov [word_flag],1
    mov edi,[color]
    shl edi,8                 ; COLOR_PAIR(color)
    call attrset
    jmp print_char
space:
    cmp [word_flag],0
    je plain
    mov [word_flag],0
    inc [color]
    cmp [color],5
    jne plain
    mov [color],1
plain:
    xor edi,edi
    call attrset
print_char:
    mov edi,[char_code]
    call addch
    inc [pos]
    jmp next_char
done:
    call refresh
    call getch
    call endwin
    xor eax,eax
    leave
    ret
error:
    mov eax,1
    leave
    ret
section '.data' writeable
fd dq 0
len dq 0
buf dq 0
pos dq 0
color dd 1
char_code dd 0
word_flag dd 0
section '.note.GNU-stack'
