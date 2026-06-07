section .data
    newline db 10

section .bss
    buffer resb 100
    result resb 4

section .text
    global _start

_start:
    ; Читаем всю строку
    mov rax, 0
    mov rdi, 0
    mov rsi, buffer
    mov rdx, 100
    syscall

    ; Парсим числа
    mov rsi, buffer
    xor rbx, rbx        ; счётчик чётных
    xor rcx, rcx        ; длина текущего числа
    xor r8, r8          ; пропускаем первое число (N)

parse:
    mov al, [rsi]
    cmp al, 0
    je finish
    cmp al, 10
    je finish
    cmp al, ' '
    je check

    ; цифра
    inc rcx
    jmp next

check:
    cmp r8, 0
    je skip_first
    test rcx, rcx
    jz next
    mov rax, rcx
    and rax, 1
    jnz next
    inc rbx
    xor rcx, rcx
    jmp next

skip_first:
    mov r8, 1
    xor rcx, rcx
    jmp next

next:
    inc rsi
    jmp parse

finish:
    test rcx, rcx
    jz print
    mov rax, rcx
    and rax, 1
    jnz print
    inc rbx

print:
    ; Преобразуем результат в ASCII
    mov rax, rbx
    add rax, '0'
    mov [result], al

    ; Выводим результат
    mov rax, 1
    mov rdi, 1
    mov rsi, result
    mov rdx, 1
    syscall

    ; ВЫВОДИМ НОВУЮ СТРОКУ (ЭТО ВАЖНО!)
    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall

    ; Выход
    mov rax, 60
    xor rdi, rdi
    syscall


