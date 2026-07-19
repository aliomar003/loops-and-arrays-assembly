; Task 2: Calculate the final number in the first 10
; Fibonacci numbers starting from 0.
;
; Sequence:
; 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55
;
; Final result = 55

section .bss
    result resd 1

section .text
    global _start

_start:
    xor eax, eax            ; First number = 0
    mov ebx, 1              ; Second number = 1
    mov ecx, 10             ; Perform 10 calculations

fibonacci_loop:
    mov edx, eax            ; Save the current number
    add edx, ebx            ; EDX = EAX + EBX
    mov eax, ebx            ; Move second number to first
    mov ebx, edx            ; New Fibonacci number
    loop fibonacci_loop     ; Decrease ECX and repeat

    mov [result], ebx       ; Store final value, 55

    mov eax, 1              ; Linux system call: exit
    xor ebx, ebx            ; Exit status 0
    int 0x80