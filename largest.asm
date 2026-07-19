; Task 3: Find the largest element in an integer array
;
; Array values: 25, 80, 42
; Expected largest value: 80

section .data
    numbers dd 25, 80, 42
    array_length equ 3

section .bss
    largest resd 1

section .text
    global _start

_start:
    mov esi, numbers        ; ESI points to the beginning of array
    mov eax, [esi]          ; Assume first element is largest
    mov ecx, array_length - 1
    add esi, 4              ; Move to second array element

find_largest:
    mov ebx, [esi]          ; Load current element
    cmp ebx, eax            ; Compare current element with largest
    jle next_element        ; Skip replacement if current <= largest

    mov eax, ebx            ; Current element becomes largest

next_element:
    add esi, 4              ; Move to next 32-bit integer
    loop find_largest

    mov [largest], eax      ; Store final largest value

    mov eax, 1              ; Linux system call: exit
    xor ebx, ebx            ; Exit status 0
    int 0x80