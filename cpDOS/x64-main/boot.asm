bits 16
org 0x7C00

start:
    mov [boot_drive], dl

    mov si, msg_loading
.print_char:
    lodsb
    or al, al
    jz .after_print
    mov ah, 0x0E
    int 0x10
    jmp .print_char

.after_print:
    mov ax, 0x1000
    mov es, ax
    xor bx, bx

    mov ah, 0x02
    mov al, 0x01
    mov ch, 0x00
    mov cl, 0x02
    mov dh, 0x00
    mov dl, [boot_drive]
    int 0x13
    jc disk_error

    jmp 0x1000:0x0000

disk_error:
    mov si, msg_disk_err
.err_loop:
    lodsb
    or al, al
    jz .hang
    mov ah, 0x0E
    int 0x10
    jmp .err_loop

.hang:
    jmp .hang

msg_loading db "Loading Stage 2...",0
msg_disk_err db "Disk read error!",0
boot_drive db 0

times 510-($-$$) db 0
dw 0xAA55


