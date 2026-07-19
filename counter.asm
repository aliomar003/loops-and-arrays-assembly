; Task 1: Counter using the EBX register
; The counter begins at 0 and continues until EBX reaches 10.

section .bss
    result resd 1

section .text
    global _start

_start:
    xor ebx, ebx            ; EBX = 0

counter_loop:
    inc ebx                 ; Increase counter by 1
    cmp ebx, 10             ; Has EBX reached 10?
    jl counter_loop         ; Repeat while EBX is less than 10

    mov [result], ebx       ; Store final counter value

    mov eax, 1              ; Linux system call: exit
    xor ebx, ebx            ; Exit status 0
    int 0x80