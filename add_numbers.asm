section .text
global _start

; Функция для сложения двух 32-битных целых чисел
; Вход: eax = первое число, ebx = второе число
; Выход: eax = результат сложения
add_func:
    add eax, ebx
    ret

_start:
    ; Пример использования: сложить 5 и 10
    mov eax, 5
    mov ebx, 10
    call add_func

    ; Результат теперь в eax (ожидаем 15)
    ; Завершение программы (Linux syscall)
    mov ebx, 0    ; статус выхода
    mov eax, 1    ; номер системного вызова (sys_exit)
    int 0x80      ; вызов ядра