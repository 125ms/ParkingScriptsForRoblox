# 🚗 Logic-Based Parking Control System (Lua)

Este repositorio contiene la lógica de programación desarrollada en **Lua** para un sistema de gestión de estacionamiento automatizado en Roblox Studio. El sistema procesa 74 sensores independientes y centraliza la información en un display dinámico.

## 🧠 Arquitectura de Lógica Digital

El proyecto se basa en conceptos de **Sistemas Digitales**, utilizando una arquitectura de sensores binarios y procesamiento centralizado.

### 1. Filtrado de Señal (Lógica NAND/AND)
Para evitar "ruido" en los datos (detección de peatones o accesorios), el sensor no solo detecta colisión, sino que valida la entidad.
- **Entrada A:** Sensor de contacto (Touch).
- **Entrada B:** Verificación de instancia (Humanoid Check).
- **Resultado:** El estado lógico cambia a `Ocupado = true` solo si se cumple la condición de vehículo.



---

## 🛠️ Descripción de los Scripts

### 📄 `SensorDeteccion.lua` (Script de Campo)
*Ubicación: Cada ParteSensor dentro de la carpeta Sensores.*

Este script gestiona la **entrada de datos (Input)**. 
- Implementa una validación de magnitud física (`hit.Size.Magnitude`) para asegurar que solo objetos con volumen de vehículo activen el sensor.
- Controla el estado binario del lugar mediante un `BoolValue`.

### 📄 `ControladorEstacionamiento.lua` (Script Maestro)
*Ubicación: ServerScriptService.*

Es el **núcleo de procesamiento (CPU)** del sistema.
- **Escalabilidad:** Utiliza el evento `.DescendantAdded` para reconocer automáticamente nuevos sensores sin modificar el código.
- **Procesamiento:** Realiza una suma aritmética de los estados lógicos `true` de todos los nodos de la red.
- **Salida (Output):** Gestiona una interfaz visual mediante **RichText**, permitiendo retroalimentación cromática (Verde/Rojo Neón) según el estado de saturación del estacionamiento.



[Image of star network topology diagram]


---

## 🚀 Implementación en Ingeniería
- **Optimización de Recursos:** Se evitó el uso de bucles `while true` pesados, optando por una arquitectura basada en **Eventos (`.Changed`)**, reduciendo el consumo de CPU del servidor.
- **UX (User Experience):** El display utiliza un contraste de alto impacto (Fondo Negro / Letras Neón) para maximizar la visibilidad a larga distancia.

---
**Desarrollado por:** Diego Antonio Galdos Cruz  
**Carrera:** Ingeniería en Sistemas Computacionales (UTC)
