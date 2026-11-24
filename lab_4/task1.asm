format ELF
public _start

include 'common.inc'

char_buf rb 1
out_buf rb 32


_start:
    call read_int

    mov ebx, 481
    xor edx, edx
    div ebx

    call print_int
    jmp exit_program
