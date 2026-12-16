; Plotter CNC ESP32 - UNAL (Taller de Ingenieria Electrica)
; Prueba de calibracion: Cuadrado 100x100 mm + Diagonales + Circulo (R=35 mm)
; Area maxima configurada: 400 x 400 mm

G21                 ; Unidades en milimetros
G90                 ; Coordenadas absolutas
G92 X0 Y0 Z5        ; Fija origen en esquina inferior izquierda con esfero levantado

; --- 1. Cuadrado de 100x100 mm (de 10,10 a 110,110) ---
G0 Z5.0             ; Asegura esfero arriba
G0 X10.0 Y10.0      ; Ir a esquina inicial
G1 Z0.0 F300        ; Bajar esfero al papel
G1 X110.0 Y10.0 F800
G1 X110.0 Y110.0
G1 X10.0 Y110.0
G1 X10.0 Y10.0
G1 Z5.0 F300        ; Levantar esfero

; --- 2. Primera diagonal (10,10 -> 110,110) ---
G0 X10.0 Y10.0
G1 Z0.0 F300
G1 X110.0 Y110.0 F800
G1 Z5.0 F300

; --- 3. Segunda diagonal (110,10 -> 10,110) ---
G0 X110.0 Y10.0
G1 Z0.0 F300
G1 X10.0 Y110.0 F800
G1 Z5.0 F300

; --- 4. Circulo inscrito (centro 60,60; radio 35 mm) ---
G0 X95.0 Y60.0      ; Punto inicial del circulo (60 + 35, 60)
G1 Z0.0 F300        ; Bajar esfero
G2 X95.0 Y60.0 I-35.0 J0.0 F700 ; Interpolacion circular horaria completa
G1 Z5.0 F300        ; Levantar esfero

; --- Fin del programa ---
G0 X0.0 Y0.0        ; Regresar al origen (0,0)
M2                  ; Fin del archivo G-code
