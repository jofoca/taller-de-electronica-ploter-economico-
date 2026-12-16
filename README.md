# Plotter CNC con ESP32 y Motores Paso a Paso (ULN2003 + 28BYJ-48)

Proyecto del curso **Taller de Ingeniería Eléctrica** (Ingeniería Mecatrónica — UNAL), basado en un *plotter* de dibujo/esfero adaptando el control desde Arduino Nano hacia una **ESP32**.

## Hardware utilizado
- **Microcontrolador:** Placa ESP32 (lógica de 3.3 V).
- **Actuadores:** 3 motores paso a paso unipolares **28BYJ-48 (5 V)** para los ejes **X**, **Y** y **Z** (soporte del esfero).
- **Drivers:** 3 módulos **ULN2003**.
- **Alimentación:** Fuente externa de **5 V – 6 V** para los motores/drivers, compartiendo **GND común** con la ESP32.

> **Importante:** No alimentar los motores desde los pines de la ESP32. Revisar pines de arranque (*strapping*, como `GPIO12`) y pines de solo entrada antes de cablear en físico.

## Estructura del repositorio
- `firmware/`: Configuración (`config.yaml`) y rutinas de prueba (`pruebas_esp32/`).
- `simulacion/wokwi/`: Archivos de simulación del circuito en Wokwi.
- `hardware/`: Mapa de pines (`mapa_pines.md`) y fotografías del montaje (`fotos_montaje/`).
- `cam_gcode/`: Archivos vectoriales `.svg` y ejemplos de `.gcode` para pruebas.

## Flujo de trabajo
1. **Simulación electrónica y de trayectoria:** Validar conexiones y señales en Wokwi y revisar trayectorias G-code antes de energizar el montaje físico.
2. **Firmware y calibración:** Cargar la configuración/código en la ESP32, verificar sentido de giro de X, Y y Z y calibrar `steps_per_mm` y límites.
3. **Generación de dibujo:** Diseñar/vectorizar en Inkscape, generar G-code y ejecutar pruebas controladas.

## Integrantes y créditos
- **Equipo:** Santiago Forero, Sebastián Valvuena, Eduardo Ovalle
- **Referencia base:** *Build a simple CNC plotter | 3D printing of large parts on Bambu Lab* (Maker 101).
