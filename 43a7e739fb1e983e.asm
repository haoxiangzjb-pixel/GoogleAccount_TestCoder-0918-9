section .data
    num1 dd 10          ; 第一个数字
    num2 dd 20          ; 第二个数字
    result_msg db "The sum is: ", 0
    result_val db 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  ; 用于存储结果的字符串（最多10位数字+null终止符）

section .text
    global _start

_start:
    ; 将两个数字加载到寄存器中
    mov eax, [num1]     ; 将num1的值加载到eax寄存器
    mov ebx, [num2]     ; 将num2的值加载到ebx寄存器
    
    ; 计算和
    add eax, ebx        ; eax = eax + ebx
    
    ; 将结果存储到内存中
    mov [num1], eax     ; 将结果存储回num1位置
    
    ; 将数字转换为字符串以便输出
    mov ebx, eax        ; 将结果复制到ebx
    mov edi, result_val ; 指向结果字符串的指针
    add edi, 9          ; 指向字符串的末尾
    mov byte [edi], 0   ; null终止符
    dec edi
    
    mov ecx, 10         ; 除数
    mov eax, ebx        ; 要转换的数字
    
convert_loop:
    xor edx, edx        ; 清除edx寄存器
    div ecx             ; eax = eax / 10, edx = eax % 10
    add dl, '0'         ; 将余数转换为ASCII字符
    mov [edi], dl       ; 存储字符
    dec edi             ; 移动到下一个位置
    test eax, eax       ; 检查商是否为0
    jnz convert_loop    ; 如果不为0，继续循环
    
    inc edi             ; 调整指针到第一个数字字符
    
    ; 输出结果信息
    mov eax, 4          ; sys_write系统调用号
    mov ebx, 1          ; 标准输出
    mov ecx, result_msg ; 要输出的字符串
    mov edx, 13         ; 字符串长度
    int 0x80            ; 调用内核
    
    ; 输出实际结果
    mov eax, 4          ; sys_write系统调用号
    mov ebx, 1          ; 标准输出
    mov ecx, edi        ; 转换后的数字字符串
    ; 计算字符串长度
    mov edx, result_val
    add edx, 9
    sub edx, edi
    inc edx
    int 0x80            ; 调用内核
    
    ; 退出程序
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态
    int 0x80            ; 调用内核