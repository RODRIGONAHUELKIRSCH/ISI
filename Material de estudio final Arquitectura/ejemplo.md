# 💾 Del USB al archivo en pantalla (versión corta)

> Insertás una memoria USB y aparece el ícono con tus archivos. ¿Qué pasa internamente? En 7 pasos simples.

---

## 🔄 Flujo resumido

```
USB insertado → IRQ al CPU → Atención → Enumeración → Driver → Filesystem → Render
```

---

## 📋 Los 7 pasos

### **1. Detección eléctrica** ⚡
- Al insertar el USB, los pines **VCC**, **GND**, **D+** y **D−** hacen contacto.
- El dispositivo "levanta" la línea D+, y el **controlador USB** de la placa madre lo detecta.
- 🎯 *Tema:* [`E/S`](Resumen%20final%20Arquitectura.md:4)

### **2. Interrupción al CPU** 🔔
- El controlador USB **no espera** a que la CPU pregunte: le envía una **señal de interrupción (IRQ)** por el bus de control.
- 🎯 *Tema:* [`Interrupciones`](Resumen%20final%20Arquitectura.md:7)

### **3. Atención de la interrupción** 🧠
- La CPU termina la instrucción actual, **salva su estado** (PC, registros) y consulta la **tabla de vectores de interrupción** para saltar al manejador del USB.
- Ahora ejecuta código del kernel.
- 🎯 *Temas:* [`UC`](Resumen%20final%20Arquitectura.md:6) + [`Ciclo de instrucción`](Resumen%20final%20Arquitectura.md:9)

### **4. Enumeración USB** 🔍
- El kernel le pregunta al USB quién es: lee sus **descriptores** (vendor, product, clase).
- Le asigna una **dirección única** y lo configura.
- 🎯 *Tema:* Protocolo de [`E/S`](Resumen%20final%20Arquitectura.md:4)

### **5. Carga del driver** 📦
- El kernel identifica que es una **clase Mass Storage** (memoria USB).
- Carga el driver correspondiente y lo expone como un **dispositivo de bloque** (ej: `E:`).
- 🎯 *Tema:* [`E/S`](Resumen%20final%20Arquitectura.md:4)

### **6. Lectura del sistema de archivos** 📂
- El OS lee los primeros sectores del USB (MBR/boot sector) y detecta el **file system** (FAT32, NTFS, exFAT, etc.).
- Carga en [`memoria`](Resumen%20final%20Arquitectura.md:3) la **tabla de archivos** y el **directorio raíz** con los nombres.
- 🎯 *Temas:* [`E/S`](Resumen%20final%20Arquitectura.md:4) + [`Memoria`](Resumen%20final%20Arquitectura.md:3) + [`Buses`](Resumen%20final%20Arquitectura.md:5)

### **7. Renderizado en pantalla** 🖥️
- El explorador lee el directorio raíz desde memoria y **dibuja los íconos** de los archivos.
- Cuando abrís un archivo, el OS lee sus **clusters de datos** desde el USB hacia la RAM y la app lo muestra.
- 🎯 *Tema:* [`E/S`](Resumen%20final%20Arquitectura.md:4) (salida de video)

---

## ⏱️ Línea de tiempo

| Paso | Tiempo |
|------|--------|
| 1. Detección | < 1 ms |
| 2. IRQ | < 1 ms |
| 3. Atención | microsegundos |
| 4. Enumeración | 100–500 ms |
| 5. Driver | 10–50 ms |
| 6. Filesystem | 50–200 ms |
| 7. Render | 1–50 ms |

**Total:** ~200 ms a 1 segundo para ver el ícono. 🤯

---
