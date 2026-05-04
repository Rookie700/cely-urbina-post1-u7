; post1b.asm - Control de cursor y colores
ORG 100h

section .text
start:
    ; Limpiar pantalla (Scroll up)
    mov ah, 06h
    xor al, al     ; 0 = limpiar toda la pantalla
    xor cx, cx     ; Esquina superior izquierda (0,0)
    mov dx, 184Fh  ; Esquina inferior derecha (24,79)
    mov bh, 07h    ; Atributo normal (Blanco/Negro)
    int 10h

    ; Posicionar cursor (Fila 2, Columna 10)
    mov ah, 02h
    xor bh, bh     ; Página 0
    mov dh, 02h    ; Fila
    mov dl, 0Ah    ; Columna
    int 10h

    ; Escribir 'A' con color (Amarillo sobre Azul = 1Eh)[cite: 3]
    mov ah, 09h
    mov al, 'A'
    mov bl, 1Eh    ; Atributo de color[cite: 3]
    mov cx, 1      ; Repetir 1 vez
    int 10h

    ; Esperar tecla antes de salir[cite: 3]
    mov ah, 07h
    int 21h

    mov ah, 4Ch
    int 21h