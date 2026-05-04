# Laboratorio Unidad 7: Manejo de Pantalla y Teclado
**Estudiante:** Cely Urbina William Camilo Igor
**Materia:** Arquitectura de Computadores (UFPS)

## 1. Descripción
Implementación de servicios de interrupción para el manejo de E/S en modo texto:
- **INT 21h:** Servicios del DOS para salida de cadenas y terminación de procesos[cite: 3].
- **INT 10h:** Servicios del BIOS para control de video, posicionamiento de cursor y atributos de color[cite: 3].

## 2. Resumen de Funciones Utilizadas
| Interrupción | Función (AH) | Descripción |
| :--- | :--- | :--- |
| **INT 21h** | 09h | Imprimir cadena terminada en $[cite: 3] |
| **INT 10h** | 02h | Establecer posición del cursor (DH=Fila, DL=Col)[cite: 3] |
| **INT 10h** | 06h | Limpiar pantalla (Scroll up)[cite: 3] |
| **INT 10h** | 09h | Escribir carácter con atributo de color[cite: 3] |

## 3. Capturas de Pantalla (Checkpoints)
### Checkpoint 1: Salida Básica (post1.com)
![Salida Texto](capturas/post1_ejecucion.png)

### Checkpoint 2: Cursor y Colores (post1b.com)
![Color y Cursor](capturas/post1b_ejecucion.png)

### Checkpoint 3: Cadena Centrada (post1c.com)
![Cadena Centrada](capturas/post1c_ejecucion.png)
