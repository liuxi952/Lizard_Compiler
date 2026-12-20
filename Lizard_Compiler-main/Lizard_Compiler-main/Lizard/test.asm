section .text
global main
extern GetStdHandle
extern WriteConsoleA
extern ExitProcess

main:
    push rbp
    mov rbp, rsp
    sub rsp, 128

    mov r8, 7
    push r8
label_0:
label_1:
    mov r9, 1
    push r9
label_2:
    pop rax
    test rax, rax
    jz label_5
label_3:
    jmp label_2
label_4:
    mov rsp, rbp
    pop rbp
    mov ecx, 0
    call ExitProcess
label_5:

section .data
stdout equ -11
