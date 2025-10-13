section .text
    global add_numbers

; Функция: add_numbers
; Назначение: складывает два 32-битных целых числа
; Параметры: 
;   - eax: первое число
;   - ebx: второе число
; Возвращаемое значение:
;   - eax: результат сложения (eax + ebx)
add_numbers:
    add eax, ebx    ; Складываем ebx с eax, результат в eax
    ret             ; Возвращаемся из функции