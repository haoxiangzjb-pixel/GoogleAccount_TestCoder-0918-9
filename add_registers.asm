section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10      ; 将10加载到EAX寄存器
    mov ebx, 20      ; 将20加载到EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (结果为30)
    
    ; 将结果存储到内存位置（可选）
    mov [result], eax
    
    ; 程序退出
    mov eax, 1       ; 系统调用号 (sys_exit)
    int 0x80         ; 调用内核

section .data
    result dd 0      ; 定义一个双字（32位）变量存储结果