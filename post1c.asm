; post1c.asm - Cadena centrada con color verde brillante
ORG 100h

section .data
    titulo db "UNIDAD 7 PANTALLA Y TECLADO", "$"
    filaT  equ 5
    colT   equ 25

section .text
start:
    ; Limpiar pantalla
    mov ah, 06h
    xor al, al
    xor cx, cx
    mov dx, 184Fh
    mov bh, 07h
    int 10h

    mov si, titulo
    mov dl, colT   ; Columna inicial

.bucle:
    mov al, [si]
    cmp al, "$"    ; ¿Fin de cadena?[cite: 3]
    je .fin

    ; Posicionar cursor para cada letra
    mov ah, 02h
    xor bh, bh
    mov dh, filaT
    int 10h

    ; Imprimir con color Verde Brillante (0Ah)[cite: 3]
    mov ah, 09h
    mov bl, 0Ah
    mov cx, 1
    int 10h

    inc si         ; Siguiente carácter
    inc dl         ; Siguiente columna
    jmp .bucle

.fin:
    mov ah, 07h    ; Pausa[cite: 3]
    int 21h
    mov ah, 4Ch
    int 21h