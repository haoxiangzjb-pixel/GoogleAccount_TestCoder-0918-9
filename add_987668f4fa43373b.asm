; Функция сложения двух чисел на x86 ассемблере (синтаксис NASM)
; Функция: add_numbers
; Параметры: 
;   - первый аргумент (eax): первое число
;   - второй аргумент (ebx): второе число
; Возвращаемое значение:
;   - eax: сумма двух чисел

section .text
    global add_numbers

add_numbers:
    ; Сохраняем базовый указатель
    push ebp
    mov ebp, esp
    
    ; Загружаем аргументы из стека
    ; [ebp+8] - первый аргумент
    ; [ebp+12] - второй аргумент
    mov eax, [ebp+8]      ; eax = первый аргумент
    mov ebx, [ebp+12]     ; ebx = второй аргумент
    
    ; Выполняем сложение
    add eax, ebx          ; eax = eax + ebx
    
    ; Восстанавливаем базовый указатель
    pop ebp
    
    ; Возвращаем результат (результат уже в eax)
    ret

; Пример использования (для тестирования):
; section .data
;     num1 dd 10
;     num2 dd 20
;     result dd 0
; 
; section .text
;     global _start
; 
; _start:
;     push dword [num2]
;     push dword [num1]
;     call add_numbers
;     add esp, 8          ; очистка стека
;     mov [result], eax   ; сохранение результата
;     
;     ; Выход из программы
;     mov eax, 1
;     xor ebx, ebx
;     int 0x80
