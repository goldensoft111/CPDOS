bits 16
org 0x0000

start_stage2:
    mov ax, cs
    mov ds, ax

    mov ax, 0x0003
    int 0x10

main_loop:
    mov si, prompt
    call print_string

    mov di, buffer
    call read_line

    mov si, buffer
    mov di, cmd_help
    call strcmp
    jz do_help

    mov si, buffer
    mov di, cmd_cls
    call strcmp
    jz do_cls

    mov si, msg_unknown
    call print_string
    jmp main_loop

do_help:
    mov si, msg_help
    call print_string
    jmp main_loop

do_cls:
    mov ax, 0x0003
    int 0x10
    jmp main_loop

; -------------------------
; SUBROUTINES
; -------------------------

print_string:
    lodsb
    or al, al
    jz .done
    mov ah, 0x0E
    int 0x10
    jmp print_string
.done:
    ret

read_line:
.read:
    mov ah, 0
    int 0x16
    cmp al, 13
    je .end
    stosb
    mov ah, 0x0E
    int 0x10
    jmp .read
.end:
    mov al, 0
    stosb
    mov ah, 0x0E
    mov al, 13
    int 0x10
    mov al, 10
    int 0x10
    ret

strcmp:
.next:
    mov al, [si]
    mov bl, [di]
    cmp al, bl
    jne .noteq
    or al, al
    jz .eq
    inc si
    inc di
    jmp .next
.eq:
    mov ax, 1
    ret
.noteq:
    xor ax, ax
    ret

; -------------------------
; DATA
; -------------------------

prompt      db "cpDOS> ",0
msg_help    db "Commands: HELP, CLS",13,10,0
msg_unknown db "Unknown command",13,10,0

cmd_help    db "HELP",0
cmd_cls     db "CLS",0

buffer      times 64 db 0

