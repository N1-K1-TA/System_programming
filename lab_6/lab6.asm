format ELF64
public main

extrn initscr
extrn endwin
extrn cbreak
extrn noecho
extrn curs_set
extrn start_color
extrn init_pair
extrn getmaxx
extrn getmaxy
extrn move
extrn addch
extrn refresh
extrn timeout
extrn getch
extrn erase

section '.data' writable
    screen dq 0
    width dd 0
    height dd 0
    x dd 0
    y dd 0
    step_y dd 1
    pair_no dd 1
    delay dd 40

section '.text' executable
main:
    push rbp
    mov rbp, rsp

    call initscr
    mov [screen], rax
    call cbreak
    call noecho
    xor edi, edi
    call curs_set

    call start_color
    test eax, eax
    js color_error

    mov edi, 1
    xor esi, esi
    mov edx, 1
    call init_pair
    test eax, eax
    js color_error
    mov edi, 2
    xor esi, esi
    mov edx, 4
    call init_pair
    test eax, eax
    js color_error

restart:
    mov rdi, [screen]
    call getmaxx
    mov [width], eax
    mov rdi, [screen]
    call getmaxy
    mov [height], eax
    mov [x], 0
    mov [y], 0
    mov [step_y], 1

draw:
    mov edi, [y]
    mov esi, [x]
    mov edx, [pair_no]
    shl edx, 8
    or edx, ' '
    call mvaddch
    call refresh

    mov edi, [delay]
    call timeout
    call getch
    cmp eax, 'u'
    je finish
    cmp eax, 410
    je resize
    cmp eax, 'd'
    jne advance

    shr [delay], 1
    cmp [delay], 5
    jae advance
    mov [delay], 80

advance:
    mov eax, [y]
    add eax, [step_y]
    cmp eax, [height]
    jae next_column
    mov [y], eax
    jmp draw

next_column:
    neg [step_y]
    inc [x]
    mov eax, [x]
    cmp eax, [width]
    jb draw

    ; 1 -> 2 -> 1, keep the old trail
    xor [pair_no], 3
    jmp restart

resize:
    call erase
    jmp restart

color_error:
    call endwin
    mov eax, 1
    pop rbp
    ret

finish:
    call endwin
    xor eax, eax
    pop rbp
    ret

; EDI = y, ESI = x, EDX = character with color
mvaddch:
    push rdx
    call move
    pop rdi
    test eax, eax
    js .done
    jmp addch
.done:
    ret
