# Mapa de Pines — Plotter CNC con ESP32 y ULN2003

Documentación de conexiones para el montaje con placa **ESP32**, **3 módulos ULN2003** y **3 motores paso a paso unipolares 28BYJ-48 (5 V)**.

## Asignación de pines (Ejes X, Y y Z)

| Eje / Motor | Driver | `IN1` | `IN2` | `IN3` | `IN4` | Notas |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Motor 1 (Eje X)** | ULN2003 #1 | `GPIO4` (`D4`) | `GPIO13` (`D13`) | `GPIO14` (`D14`) | `GPIO27` (`D27`) | Se usa `GPIO4` en lugar de `GPIO12` para evitar conflictos de arranque (*strapping*). |
| **Motor 2 (Eje Y)** | ULN2003 #2 | `GPIO25` (`D25`) | `GPIO26` (`D26`) | `GPIO32` (`D32`) | `GPIO33` (`D33`) | Pines GPIO seguros de salida en el lado izquierdo de la ESP32. |
| **Motor 3 (Eje Z - Esfero)** | ULN2003 #3 | `GPIO16` (`RX2` / `D16`) | `GPIO17` (`TX2` / `D17`) | `GPIO18` (`D18`) | `GPIO19` (`D19`) | Pines GPIO seguros en el lado derecho de la ESP32. |

## Alimentación y tierra común
- **Potencia de motores (5 V – 6 V):** Alimentar los motores 28BYJ-48 y el pin positivo de cada módulo ULN2003 desde una fuente externa de 5 V – 6 V (nunca desde los pines de la ESP32 ni por USB).
- **GND común:** Conectar el `GND` de la fuente externa, el `GND` de los tres módulos ULN2003 y el `GND` de la ESP32 entre sí.
- **Lógica:** Los pines GPIO de la ESP32 entregan señales lógicas de 3.3 V hacia `IN1`–`IN4` de cada módulo ULN2003.

## Pines a evitar o cuidar en la ESP32
- **Pines *strapping*:** Cuidar `GPIO12`, `GPIO15`, `GPIO2` y `GPIO0` durante el encendido para no alterar el modo de arranque ni la tensión de flash.
- **Pines solo de entrada:** `GPIO34`, `GPIO35`, `VP` y `VN` no sirven como salidas de control para las fases del motor.
