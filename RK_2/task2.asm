format ELF64 executable 3
entry start
segment readable executable
start:
    cmp qword [rsp],2
    jl fail
    mov rsi,[rsp+16]
    xor eax,eax
parse:
    movzx ecx,byte [rsi]
    test ecx,ecx
    jz parsed
    sub ecx,'0'
    cmp ecx,9
    ja fail
    imul rax,10
    add rax,rcx
    cmp rax,10000
    ja fail
    inc rsi
    jmp parse
parsed:
    test rax,rax
    jz fail
    mov [n],rax
    xor ecx,ecx
fill:
    lea rax,[rcx+1]
    mov [arr+rcx*8],rax
    inc rcx
    cmp rcx,[n]
    jb fill
    mov eax,56                ; clone
    mov edi,111h              ; CLONE_VM | SIGCHLD
    mov rsi,stack1_end
    xor edx,edx
    xor r10d,r10d
    xor r8d,r8d
    syscall
    test rax,rax
    js fail
    jz even_child
    mov [pid1],rax
    mov eax,56
    mov edi,111h
    mov rsi,stack2_end
    xor edx,edx
    xor r10d,r10d
    xor r8d,r8d
    syscall
    test rax,rax
    js fail
    jz odd_child
    mov [pid2],rax
    mov rdi,[pid1]
    call wait_child
    mov rdi,[pid2]
    call wait_child
    xor r12d,r12d
show:
    mov rax,[arr+r12*8]
    call print_num
    inc r12
    cmp r12,[n]
    jb show
    mov eax,1
    mov edi,1
    mov rsi,newline
    mov edx,1
    syscall
    xor edi,edi
    jmp exit
even_child:
    mov ecx,1                 ; числа 2, 4, 6...
even_loop:
    cmp rcx,[n]
    jae child_exit
    inc qword [arr+rcx*8]
    add rcx,2
    jmp even_loop
odd_child:
    xor ecx,ecx               ; числа 1, 3, 5...
odd_loop:
    cmp rcx,[n]
    jae child_exit
    dec qword [arr+rcx*8]
    add rcx,2
    jmp odd_loop
child_exit:
    xor edi,edi
    jmp exit
wait_child:
    mov eax,61                ; wait4
    xor esi,esi
    xor edx,edx
    xor r10d,r10d
    syscall
    cmp rax,-4
    je wait_child
    ret
print_num:
    mov rsi,outbuf+31
    mov byte [rsi],' '
    mov ebx,10
convert:
    xor edx,edx
    div rbx
    add dl,'0'
    dec rsi
    mov [rsi],dl
    test rax,rax
    jnz convert
    mov rdx,outbuf+32
    sub rdx,rsi
    mov eax,1
    mov edi,1
    syscall
    ret
fail:
    mov edi,1
exit:
    mov eax,60
    syscall
segment readable writeable
n dq 0
pid1 dq 0
pid2 dq 0
newline db 10
outbuf rb 32
align 16
arr rq 10000
align 16
stack1 rb 4096
stack1_end:
stack2 rb 4096
stack2_end:
