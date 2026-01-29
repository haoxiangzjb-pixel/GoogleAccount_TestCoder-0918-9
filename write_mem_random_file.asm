section .data
    mensagem db 'Dados armazenados em Assembly x86!', 0xA
    msg_len equ $ - mensagem
    
    filename db '/tmp/dados_', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0  
    filename_prefix_len equ 9
    
    msg_success db 'Arquivo criado com sucesso!', 0xA
    msg_success_len equ $ - msg_success
    
    msg_error db 'Erro ao criar arquivo!', 0xA
    msg_error_len equ $ - msg_error
    
    newline db 0xA

section .bss
    fd resd 1
    aleatorio resd 1
    rand_state resd 1

%define SYS_OPEN    5
%define SYS_WRITE   4
%define SYS_CLOSE   6
%define SYS_EXIT    1
%define SYS_GETTIME 169

%define O_CREAT   0x40
%define O_WRONLY  0x1
%define O_TRUNC   0x200

%define FILE_MODE 0644

global _start
_start:
    ; Inicializar gerador LCG com timestamp
    mov eax, SYS_GETTIME
    xor ebx, ebx
    mov ecx, 0
    int 0x80
    mov [rand_state], eax
    
    ; Gerar número aleatório usando LCG
    mov eax, [rand_state]
    mov ebx, 1103515245
    imul ebx
    add eax, 12345
    and eax, 0x7FFFFFFF
    mov [rand_state], eax
    mov [aleatorio], eax
    
    ; Converter número para string
    mov eax, [aleatorio]
    lea edi, [filename + filename_prefix_len]
    mov esi, edi
    
    test eax, eax
    jnz .converter_loop
    
    mov byte [edi], '0'
    inc edi
    jmp .fim_converter
    
.converter_loop:
    xor edx, edx
    mov ebx, 10
    div ebx
    add dl, '0'
    push edx
    inc edi
    test eax, eax
    jnz .converter_loop
    
.fim_converter:
    mov esi, edi
    
.write_digits:
    pop eax
    mov [edi], al
    inc edi
    cmp edi, esi
    jg .fim_string
    cmp byte [edi], 0
    je .fim_string
    jmp .write_digits
    
.fim_string:
    mov byte [edi], 0

    ; Abrir arquivo
    lea ebx, [filename]
    mov ecx, O_CREAT | O_WRONLY | O_TRUNC
    mov edx, FILE_MODE
    mov eax, SYS_OPEN
    int 0x80
    
    cmp eax, 0
    jl .erro
    mov [fd], eax
    
    ; Escrever mensagem
    mov eax, SYS_WRITE
    mov ebx, [fd]
    lea ecx, [mensagem]
    mov edx, msg_len
    int 0x80
    
    cmp eax, msg_len
    jl .fecho_e_erro
    
    ; Fechar arquivo
    mov eax, SYS_CLOSE
    mov ebx, [fd]
    int 0x80
    
    ; Imprimir sucesso
    mov eax, SYS_WRITE
    mov ebx, 1
    lea ecx, [msg_success]
    mov edx, msg_success_len
    int 0x80
    
    ; Imprimir nome do arquivo
    mov eax, SYS_WRITE
    mov ebx, 1
    lea ecx, [filename]
    mov esi, filename
    add esi, filename_prefix_len
    mov edi, esi
.find_len:
    cmp byte [edi], 0
    je .fim_len
    inc edi
    jmp .find_len
.fim_len:
    sub edi, esi
    mov edx, edi
    mov ecx, esi
    int 0x80
    
    mov eax, SYS_WRITE
    mov ebx, 1
    lea ecx, [newline]
    mov edx, 1
    int 0x80
    
    mov eax, SYS_WRITE
    mov ebx, 1
    lea ecx, [filename]
    mov edx, filename_prefix_len
    add edx, edi
    int 0x80
    
    ; Sair
    mov eax, SYS_EXIT
    xor ebx, ebx
    int 0x80
    
.erro:
    mov eax, SYS_WRITE
    mov ebx, 1
    lea ecx, [msg_error]
    mov edx, msg_error_len
    int 0x80
    jmp .sair_com_erro
    
.fecho_e_erro:
    mov eax, SYS_CLOSE
    mov ebx, [fd]
    int 0x80
    
.sair_com_erro:
    mov eax, SYS_EXIT
    mov ebx, 1
    int 0x80
