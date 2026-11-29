# RESUMEN FINAL DE ARQUITECTURA DE COMPUTADORAS

> *"En 1854 George Boole introdujo un tratamiento sistemático de lógica y para ello desarrolló un sistema algebraico que hoy en día llamamos álgebra de Boole. En 1938 C. E. Shannon introdujo una álgebra de Boole de dos valores llamada álgebra de conmutación."* — Morris Mano, Arquitectura de Computadoras

> *"La Unidad de Control tiene como función el secuenciamiento y la ejecución de las microoperaciones que constituyen el repertorio de instrucciones del procesador."* — Stallings, Organización y Arquitectura de Computadoras

---

## indice GENERAL

1. [Algebra de Boole y Compuertas Lógicas](#1-algebra-de-boole-y-compuertas-logicas)
2. [Unidad Central de Procesamiento (CPU)](#2-unidad-central-de-procesamiento-cpu)
3. [Sistema de Memoria](#3-sistema-de-memoria)
4. [Sistema de Entrada/Salida](#4-sistema-de-entrada-salida)
5. [Sistema de Interconexión (Buses)](#5-sistema-de-interconexion-buses)
6. [Unidad de Control](#6-unidad-de-control)
7. [Interrupciones](#7-interrupciones)
8. [Arquitectura Von Neumann](#8-arquitectura-von-neumann)
9. [Ciclo de Instrucción](#9-ciclo-de-instruccion)
10. [Repertorio de Instrucciones](#10-repertorio-de-instrucciones)
11. [Microoperaciones y Lenguaje de Transferencia de Registros (RTL)](#11-microoperaciones-y-lenguaje-de-transferencia-de-registros-rtl)
12. [Pipeline (Segmentación de Instrucciones)](#12-pipeline-segmentacion-de-instrucciones)
13. [Diseño del CPU: Single-cycle, Multi-cycle y Pipeline](#13-diseÃ±o-del-cpu-single-cycle-multi-cycle-y-pipeline)


---


## 1. ÁLGEBRA DE BOOLE Y COMPUERTAS LÓGICAS

### 1.1 Introducción Histórica y Conceptos Fundamentales

El álgebra de Boole es una estructura algebraica definida para un conjunto de elementos B juntamente con dos operadores binarios + y ·, de tal forma que se satisfagan los postulados de Huntington. Esta herramienta matemática es fundamental para el diseño y análisis de circuitos digitales y sistemas de computación.

**Contexto histórico**: George Boole desarrolló este sistema algebraico en 1854 para tratamiento sistemático de la lógica. Posteriormente, en 1938, C. E. Shannon aplicó estos principios a circuitos eléctricos conmutados, dando origen a lo que hoy conocemos como electrónica digital. El álgebra de Boole de dos valores se llama también álgebra de conmutación.

### 1.2 Postulados de Huntington

El álgebra de Boole se define mediante los siguientes postulados fundamentales:

**Postulado 1 - Cerradura (Closure)**:
- (a) El conjunto B es cerrado con respecto al operador + (OR): Si x ∈ B e y ∈ B, entonces x + y ∈ B
- (b) El conjunto B es cerrado con respecto al operador · (AND): Si x ∈ B e y ∈ B, entonces x · y ∈ B

**Postulado 2 - Identidad**:
- (a) Elemento de identidad para +: x + 0 = x (el 0 es el elemento neutro de la suma lógica)
- (b) Elemento de identidad para ·: x · 1 = x (el 1 es el elemento neutro del producto lógico)

**Postulado 3 - Conmutatividad**:
- (a) x + y = y + x (la suma lógica es conmutativa)
- (b) x · y = y · x (el producto lógico es conmutativo)

**Postulado 4 - Distributividad**:
- (a) x · (y + z) = (x · y) + (x · z) (distribución de AND sobre OR)
- (b) x + (y · z) = (x + y) · (x + z) (distribución de OR sobre AND - esta NO existe en álgebra ordinaria)

**Postulado 5 - Complemento**:
- (a) x + x' = 1 (el OR de una variable con su complemento es siempre 1)
- (b) x · x' = 0 (el AND de una variable con su complemento es siempre 0)

**Postulado 6 - Elementos distintos**: Existen al menos dos elementos x, y ∈ B tales que x ≠ y. Esto establece que el conjunto B no es trivial.

### 1.3 Diferencias Fundamentales entre Álgebra de Boole y Álgebra Ordinaria

| Característica                    | Álgebra de Boole                              | Álgebra Ordinaria                   |
|-----------------------------------|-----------------------------------------------|-------------------------------------|
| Ley asociativa                    | Válida pero no es postulado (puede deducirse) | Es un axioma fundamental            |
| Distributividad de + sobre ·      | Válida: x+(y·z) = (x+y)·(x+z)                 | No es válida                        |
| Inversos aditivos/multiplicativos | No existen                                    | Existen (permiten resta y división) |
| Sustracción/división              | No están definidas                            | Son operaciones válidas             |
| Complemento                       | Existe el operador ' (NOT)                    | No existe operador equivalente      |

### 1.4 Teoremas Fundamentales del Álgebra de Boole

**Teorema 1 - de Idempotencia**:
- (a) x + x = x
- (b) x · x = x

*Demostración del teorema 1(b)*: Usando el postulado 5(a) con y=x, obtenemos x+x' = 1. Multiplicando por x: x·(x+x') = x·1 = x. Por distributividad: x·x + x·x' = x. Por postulado 5(b): x·x + 0 = x. Por tanto x·x = x. Análogamente se demuestra x+x = x.

**Teorema 2**:
- (a) x + 1 = 1
- (b) x · 0 = 0

**Teorema 3 - de Involución**: (x')' = x

El complemento del complemento de una variable es la variable original. Si x es verdadero, x' es falso, y (x')' vuelve a ser verdadero.

**Teorema 4 - Asociatividad**:
- (a) x + (y + z) = (x + y) + z
- (b) x · (y · z) = (x · y) · z

**Teorema 5 - de DeMorgan**:
- (a) (x + y)' = x' · y' (el complemento del OR es el AND de los complementos)
- (b) (x · y)' = x' + y' (el complemento del AND es el OR de los complementos)

**Teorema 6 - de Absorción**:
- (a) x + (x · y) = x (el término x absorbe a x·y)
- (b) x · (x + y) = x

**Teorema 7 - de Consenso**:
- (a) x·y + x'·z + y·z = x·y + x'·z
- (b) (x+y)·(x'+z)·(y+z) = (x+y)·(x'+z)

### 1.5 Principio de Dualidad

> *"Las expresiones algebraicas deducidas de los postulados del álgebra de Boole permanecen válidas si se intercambian los operadores y elementos de identidad."* — Morris Mano, Arquitectura de Computadoras

Este principio establece que toda expresión booleana permanece válida al intercambia:
- Operador + (OR) por operador · (AND)
- Operador · (AND) por operador + (OR)
- Constante 0 por constante 1
- Constante 1 por constante 0

El principio de dualidad es muy útil porque al demostrar un teorema, su dual también queda demostrado automáticamente.

### 1.6 Propiedades Útiles para Simplificación

> *"En un AND, basta que una de sus entradas sea 0 para que la función valga 0. En un OR, basta que una de sus entradas sea 1 para que la función valga 1."* — Material de Clase

- X · Y · Z · ... · 0 = 0 (propiedad de cero en AND)
- X + Y + Z + ... + 1 = 1 (propiedad de uno en OR)
- El XOR de una variable con 1 invierte el valor: A ⊕ 1 = A'
- El XOR de una variable con 0 deja el valor como estaba: A ⊕ 0 = A
- A + A·B = A (Ley de absorción)
- A·(A+B) = A (Ley de absorción)

### 1.7 Formas Canónicas de Funciones Booleanas

**Término mínimo (minterm o minitérmino)**: Producto AND de n variables donde cada variable aparece exactamente una vez, ya sea complementada o sin complementar. Se representa con mᵢ donde i es el número decimal de la combinación.

**Término máximo (maxterm o maxitérmino)**: Suma OR de n variables donde cada variable aparece exactamente una vez.

**Forma canónica suma de productos (SOP - Sum of Products)**: F = Σ m(i) — suma de todos los minitérminos donde F=1.

**Forma canónica producto de sumas (POS - Product of Sums)**: F = Π M(i) — producto de todos los maxitérminos donde F=0.

**Ejemplo completo** de función expresada de tres formas equivalentes:

Sea F(A,B) = Σ m(1,3) = A'B + AB

| A | B | m₀ (A'B') | m₁ (A'B) | m₂ (AB') | m₃ (AB) | F |
|---|---|-----------|----------|----------|---------|---|
| 0 | 0 | 1         | 0        | 0        | 0       | 0 |
| 0 | 1 | 0         | 1        | 0        | 0       | 1 |
| 1 | 0 | 0         | 0        | 1        | 0       | 0 |
| 1 | 1 | 0         | 0        | 0        | 1       | 1 |

La función F = m₁ + m₃ = A'B + AB puede también expresarse como F = A ⊕ B (XOR).

### 1.8 Compuertas Lógicas Fundamentales

Las compuertas lógicas son circuitos electrónicos que implementan las operaciones booleanas fundamentales. Cada compuerta tiene una representación simbólica y una tabla de verdad asociada.

**Compuerta AND (Puerta Y)**:
- Símbolo: F = x · y o F = x ∧ y
- Tabla de verdad: Salida = 1 únicamente cuando TODAS las entradas son 1
- Ejemplo de aplicación: Sistema de seguridad donde todos los sensores deben activarse para disparar la alarma

**Compuerta OR (Puerta O)**:
- Símbolo: F = x + y o F = x ∨ y
- Tabla de verdad: Salida = 1 cuando AL MENOS UNA entrada es 1
- Ejemplo de aplicación: Sistema de iluminación donde cualquier interruptor puede encender la luz

**Compuerta NOT (Inversor)**:
- Símbolo: F = x' o F = ¬x
- Tabla de verdad: La salida es el complemento (inverso) de la entrada
- Ejemplo: Botón de emergencia que invierte la señal

**Compuerta NAND (No-AND)**:
- Símbolo: F = (x · y)' = x ⊼ y
- Es la negación (complemento) de AND
- Tabla de verdad opuesta a AND
- Se llama "compuerta universal" porque cualquier función booleana puede implementarse solo con NANDs

**Compuerta NOR (No-OR)**:
- Símbolo: F = (x + y)' = x ⊼ y
- Es la negación (complemento) de OR
- Tabla de verdad opuesta a OR
- También es "universal" - cualquier función puede implementarse solo con NORs

**Compuerta XOR (OR-Exclusiva)**:
- Símbolo: F = x ⊕ y = x·y' + x'·y
- Salida = 1 cuando las entradas son DIFERENTES
- Propiedades: A ⊕ 0 = A, A ⊕ 1 = A', A ⊕ A = 0, A ⊕ A' = 1
- Ejemplo: Comparador binario, suma binaria (semi-sumador)

**Compuerta XNOR (Equivalencia o NOR exclusiva)**:
- Símbolo: F = (x ⊕ y)' = x·y + x'·y'
- Salida = 1 cuando las entradas son IGUALES
- Es la negación de XOR

### 1.9 Separadores (Buffers) Tri-Estado

> *"En los circuitos lógicos que utilizan buses (líneas a las que se conectan varias entradas y salidas), es común utilizar separadores 'tri-state', que se representan y funcionan según la siguiente tabla de verdad."* — Material de Clase

| Entrada | Control | Salida                 |
|---------|---------|------------------------|
| 0       | 0       | Hi-Z (alta impedancia) |
| 1       | 0       | Hi-Z                   |
| 0       | 1       | 0                      |
| 1       | 1       | 1                      |

La condición "Hi-Z" deriva del funcionamiento eléctrico y significa "alta impedancia", un estado en el cual la salida se comporta como si estuviera desconectada del resto del circuito. Esto permite conectar múltiples salidas a un mismo bus sin冲突.

### 1.10 Familias de Circuitos Integrados Lógicos

Las familias lógicas son grupos de circuitos integrados compatibles que usan la misma tecnología de fabricación.

**TTL (Transistor-Transistor Logic)**:
- Familia más popular históricamente
- Compuerta básica: NAND TTL
- Fan-out típico: 10 (puede manejar hasta 10 entradas similares)
- Disipación: ~10 mW (TTL normal), ~20 mW (TTL Schottky)
- Demora de propagación: ~25 ns (TTL normal), ~3 ns (TTL Schottky)
- Margen de ruido: 0.4 V

**ECL (Emitter-Coupled Logic)**:
- Diseñada para sistemas de muy alta velocidad
- Menor margen de ruido: 0.2 V
- Mayor disipación de potencia
- Muy rápido pero consume mucha energía

**CMOS (Complementary Metal-Oxide-Semiconductor)**:
- Bajo consumo de potencia (especialmente cuando no está cambiando estado)
- Alta densidad de integración (permite más transistores por chip)
- Fan-out alto: ~50
- Margen de ruido: 1.5 V (mayor tolerancia al ruido)
- Disipación muy baja: ~0.01 mW

| Familia      | Fan-out | Disipación (mW) | Demora (ns) | Margen de ruido (V) |
|--------------|---------|-----------------|-------------|---------------------|
| TTL normal   | 10      | 10              | 25          | 0.4                 |
| TTL Schottky | 10      | 20              | 3           | 0.4                 |
| ECL          | 10      | 25              | 2           | 0.2                 |
| CMOS         | 50      | 0.01            | 25          | 1.5                 |

### 1.11 Lógica Positiva y Negativa

**Lógica positiva**: El valor binario 1 se representa con el voltaje más alto (ej: +5V), y el 0 con el voltaje más bajo (0V).

**Lógica negativa**: El valor binario 0 se representa con el voltaje más alto, y el 1 con el voltaje más bajo.

---



## 2. UNIDAD CENTRAL DE PROCESAMIENTO (CPU)

### 2.1 Arquitectura General de la CPU

La CPU (Central Processing Unit) es el cerebro del computador. Se compone de tres partes principales:

1. **Unidad de Control (UC)**: Dirige la ejecución de instrucciones
2. **Unidad de Procesamiento Aritmético-Lógico (ALU)**: Ejecuta operaciones
3. **Registros**: Memoria rápida de acceso interno

> *"La función de los registros de uso específico es almacenar información necesaria para el funcionamiento de la CPU."* — Material de Clase

### 2.2 Registros de la CPU

**Registros visibles al programador**:

**Contador de Programa (PC, Program Counter)**:
- Contiene la dirección de memoria de la próxima instrucción a ejecutar
- Se incrementa automáticamente después de cada instrucción
- Se modifica con instrucciones de salto (JMP, CALL)

**Registro de Instrucción (IR, Instruction Register)**:
- Almacena la instrucción actualmente en ejecución
- La UC decodifica el contenido del IR para determinar qué operación realizar

**Acumulador (AC)**:
- Registro de propósito general para operaciones aritméticas
- Almacena operandos y resultados parciales

**Registro de Estado (SR, Status Register) / Flags**:
- Contiene indicadores del resultado de operaciones
- Bits típicos: Z (zero), N (negative), C (carry), V (overflow), I (interrupt enable)

**Puntero de Pila (SP, Stack Pointer)**:
- Apunta al tope de la pila en memoria
- Usado en llamadas a subrutinas e interrupciones

**Registro Índice (IX, Index Register)**:
- Usado en direccionamiento indexado
- Contiene una dirección base o un índice para acceder a datos

**Registros de propósito general (A, B, C, etc.)**:
- Almacenan operandos y resultados de operaciones
- Permiten acceso rápido a datos frecuentemente usados

**Registros no visibles al programador**:

**Registro de Direcciones de Memoria (MAR, Memory Address Register)**:
- Contiene la dirección actual de memoria que se está accediendo

**Registro de Buffer de Memoria (MBR, Memory Buffer Register)**:
- Almacena el dato leído de memoria o el dato a escribir en memoria

**Registros temporales (T1, T2)**:
- Almacenan datos a operar en la ALU temporalmente

### 2.3 Ciclo de Ejecución de Instrucciones

> *"La unidad de control ejecuta el código de máquina de a una instrucción por vez."* — Notas de Clase

**Pasos del ciclo de instrucción**:

1. **Búsqueda (Fetch)**: Traer la instrucción de memoria
   - PC → MAR (cargar dirección en registro de direcciones)
   - Leer memoria → MBR (traer instrucción)
   - MBR → IR (cargar instrucción en registro)
   - PC + 1 → PC (incrementar contador de programa)

2. **Decodificación**: Interpretar el código de operación
   - La UC interpreta qué tipo de instrucción es
   - Determina los recursos necesarios

3. **Búsqueda de operandos**: Obtener datos necesarios
   - Si la instrucción requiere operandos de memoria, se traen al CPU

4. **Ejecución**: Realizar la operación
   - La ALU ejecuta la operación seleccionada
   - Se actualizan las banderas/flags

5. **Almacenamiento de resultados**: Guardar el resultado
   - Si corresponde, escribir resultado en memoria o registro

6. **Vuelta al paso 1**: Preparar para siguiente instrucción

### 2.4 Repertorio de Instrucciones

> *"El conjunto de instrucciones define las capacidades del procesador y cómo interactúa con la memoria."* — Stallings

**Tipos de instrucciones**:

**Instrucciones de transferencia de datos**:
- MOV: Mover datos entre registros o entre registro y memoria
- LOAD: Cargar dato desde memoria a registro
- STORE: Guardar dato desde registro a memoria
- PUSH: Guardar en pila
- POP: Extraer de pila

**Instrucciones aritméticas**:
- ADD, SUB, MUL, DIV (suma, resta, multiplicación, división)
- INC, DEC (incremento, decremento en 1)
- NEG (negación en complemento a 2)

**Instrucciones lógicas**:
- AND, OR, XOR, NOT
- Comparaciones: CMP (resta sin guardar resultado, solo actualiza flags)

**Instrucciones de control de flujo**:
- Salto incondicional: JMP etiqueta
- Saltos condicionales: JE, JNE, JZ, JNZ, JG, JL, etc. (según flags)
- Llamada a subrutina: CALL dirección
- Retorno de subrutina: RET

**Instrucciones de entrada/salida**:
- IN: Leer de puerto de E/S
- OUT: Escribir a puerto de E/S

### 2.5 Formato de Instrucciones

Una instrucción de máquina se compone de:

1. **Código de operación (CodOp/Opcode)**: Especifica la operación a realizar
2. **Dirección de la siguiente instrucción**: Indica a la CPU de dónde captar la próxima instrucción
3. **Referencia a operandos fuente**: La operación puede implicar uno o más operandos
4. **Referencia a operando destino**: Donde almacenar el resultado

### 2.6 Modos de Direccionamiento

> *"El modo de direccionamiento especifica cómo interpretar la dirección del operando."* — Material de Instrucciones

**Direccionamiento Inmediato**:
- El operando es una constante incluida en la instrucción
- Ejemplo: MOV AX, 5 (carga el valor 5 en AX)
- Ventaja: rápido, no necesita acceso a memoria
- Desventaja: valor limitado por tamaño del campo

**Direccionamiento Directo**:
- La dirección del operando está explícitamente en la instrucción
- Ejemplo: MOV AX, [1000h] (carga el contenido de la dirección 1000h)
- Ventaja: simple
- Desventaja: espacio de direcciones limitado

**Direccionamiento Indirecto**:
- La dirección apunta a una ubicación que contiene la dirección real del operando
- Ejemplo: MOV AX, [[1000h]] (primero lee 1000h para obtener la dirección real)
- Ventaja: mayor espacio de direcciones
- Desventaja: más lento (dos accesos a memoria)

**Direccionamiento por Registro**:
- El operando está en un registro
- Ejemplo: MOV AX, BX (copia BX en AX)
- Ventaja: muy rápido
- Desventaja: solo un valor por registro

**Direccionamiento Indexado**:
- Dirección efectiva = Contenido del registro índice + Desplazamiento
- Ejemplo: MOV AX, [SI+1000h]
- Ventaja: útil para acceder a elementos de arrays
- Desventaja: requiere registro índice

**Direccionamiento Relativo**:
- La dirección efectiva es un desplazamiento relativo al contador de programa
- Ejemplo: JMP SHORT etiqueta (salto corto relativo)
- Ventaja: código posición independiente
- Desventaja: rango de salto limitado

**Direccionamiento por Registro Base**:
- Dirección efectiva = Contenido del registro base + Desplazamiento
- Ejemplo: EA = (BX) + desplazamiento

**Direccionamiento de Pila**:
- El operando está implícitamente en el tope de la pila
- No requiere especificar dirección explícitamente
- Ejemplo: PUSH AX (guarda AX en SP-2)

### 2.7 Arquitectura RISC vs CISC

**RISC (Reduced Instruction Set Computer)**:
- Instrucciones simples y de longitud fija
- Pocos ciclos por instrucción
- Muchos registros de propósito general
- Énfasis en ejecución en pipeline
- Ejemplos: ARM, MIPS, SPARC, RISC-V

**CISC (Complex Instruction Set Computer)**:
- Instrucciones complejas de longitud variable
- Microcódigo para implementar instrucciones
- Menos registros, más modos de direccionamiento
- Ejemplos: x86, VAX, Motorola 68000

**Diferencias clave**:

| Característica         | RISC                | CISC                     |
|------------------------|---------------------|--------------------------|
| Longitud instrucción   | Fija                | Variable                 |
| Registros              | Muchos (32+)        | Pocos (8-16 típicamente) |
| Modos direccionamiento | Pocos               | Muchos                   |
| Microcódigo            | No                  | Sí                       |
| Pipeline               | Eficiente           | Más complejo             |
| Translación            | Compilador complejo | Ensamblador simple       |

### 2.8 Modelo Von Neumann

> *"Su funcionamiento se basa en el concepto de programa almacenado en memoria. La memoria principal almacena: Instrucciones (cadena de bits que controlan el funcionamiento del computador) y Datos (que procesa y genera cada instrucción)."* — Material de Clase

**Características del modelo Von Neumann**:
- La ejecución de las instrucciones es secuencial
- El secuenciamiento de las instrucciones es implícito, determinado por el orden en que fueron almacenadas
- Las palabras en memoria siguen una organización lineal
- Todas las palabras de memoria tienen el mismo tamaño
- No hay distinción explícita entre direcciones y datos

---

## 3. SISTEMA DE MEMORIA

### 3.1 Jerarquía de Memoria

> *"La memoria caché contiene una copia de la memoria principal. Cuando el procesador intenta leer una palabra de memoria, verifica si está en la memoria caché."* — Stallings

La jerarquía de memoria organiza los sistemas de almacenamiento según velocidad, costo y capacidad:

```
┌─────────────────────────────────────┐
│         REGISTROS CPU               │ ← Más rápidos, más caros
│           (nanosegundos)            │   < 1 KB
├─────────────────────────────────────┤
│        MEMORIA CACHÉ L1             │ ← Caché primaria
│          (nanosegundos)             │   8-64 KB
├─────────────────────────────────────┤
│        MEMORIA CACHÉ L2/L3          │ ← Caché secundaria
│          (microsegundos)            │   256 KB - 16 MB
├─────────────────────────────────────┤
│      MEMORIA PRINCIPAL (RAM)        │ ← Memoria principal
│          (100-300 ns)              │   4-64 GB
├─────────────────────────────────────┤
│     MEMORIA SECUNDARIA (Disco)      │ ← Almacenamiento
│          (milisegundos)            │   TB
└─────────────────────────────────────┘
```

**Principio de localidad**:
- **Localidad temporal**: Si un dato se usa, probablemente se usará pronto nuevamente
- **Localidad espacial**: Si un dato se usa, probablemente sus vecinos se usarán pronto

### 3.2 Memoria Principal (RAM)

**RAM Estática (SRAM)**:
- Usa flip-flops (biestables) para almacenar cada bit (6 transistores por celda)
- Mantiene datos mientras haya energía (volátil)
- Más rápida (tiempo de acceso ~1-2 ns)
- Más cara (mayor área por bit)
- Tipicamente para caché L1, L2, L3

**RAM Dinámica (DRAM)**:
- Usa capacitores (1 bit = 1 condensador + 1 transistor)
- Necesita refresco periódico (recarregar capacitores cada ~64 ms)
- Más lenta (tiempo de acceso ~50-100 ns)
- Más densa (menor área por bit), más barata
- Tipicamente para memoria principal

**Diferencias principales**:

| Característica    | SRAM           | DRAM                       |
|-------------------|----------------|----------------------------|
| Célula de memoria | 6 transistores | 1 capacitor + 1 transistor |
| Velocidad         | Rápida (ns)    | Más lenta                  |
| Costo             | Alto           | Bajo                       |
| Densidad          | Baja           | Alta                       |
| Consumo           | Medio          | Bajo                       |
| Necesita refresco | No             | Sí                         |
| Uso típico        | Caché          | Memoria principal          |

### 3.3 Memoria Caché

> *"La solución es explotar el principio de localidad y proveer de una pequeña y rápida memoria entre el procesador y la memoria principal."* — Stallings

**Funcionamiento de la caché**:
1. Cuando el procesador pide un dato de memoria, primero verifica si está en caché
2. Si está (acierto/hit), se devuelve inmediatamente
3. Si no está (fallo/miss), se lee de memoria principal y se copia un bloque en caché

**Tasa de aciertos (Hit Rate)**: Proporción de accesos que encuentran el dato en caché.

**Mapeo Directo**:
- Cada bloque de memoria tiene una posición fija en caché
- Fórmula: Línea = (Número de bloque) mod (Número de líneas en caché)
- Ventaja: Simple de implementar, búsqueda rápida
- Desventaja: Puede causar "thrashing" si se acceden bloques que mapean a la misma línea

**Mapeo Asociativo**:
- Cualquier bloque puede estar en cualquier línea de caché
- La búsqueda es en paralelo (todas las etiquetas se comparan simultáneamente)
- Más flexible pero más costoso de implementar (comparadores en cada línea)

**Mapeo Asociativo por Conjuntos** (compromiso entre los anteriores):
- La caché se divide en v conjuntos, cada uno con k líneas
- Relaciones: m = v × k (m = número total de líneas)
- Caso especial: k=1 es mapeo directo, v=1 es mapeo asociativo
- Común: 2-way, 4-way, 8-way associative

**Políticas de reemplazo** (cuando se necesita espacio en caché):

| Política | Descripción                             | Ventaja                  | Desventaja                          |
|----------|-----------------------------------------|--------------------------|-------------------------------------|
| LRU      | Reemplaza el menos usado recientemente  | Buena tasa de aciertos   | Complejo de implementar en hardware |
| FIFO     | Reemplaza el que más tiempo ha estado   | Simple (buffer circular) | No considera uso real               |
| LFU      | Reemplaza el menos frecuentemente usado | Considera frecuencia     | Puede acumular basura               |
| Random   | Reemplaza al azar                       | Muy simple               | Impredecible, puede funcionar bien  |

**Políticas de escritura**:

| Política      | Descripción                                            | Ventaja                             | Desventaja                           |
|---------------|--------------------------------------------------------|-------------------------------------|--------------------------------------|
| Write-through | Escribe en caché y memoria simultáneamente             | Consistencia simple, siempre válido | Mucho tráfico a memoria              |
| Write-back    | Escribe solo en caché, actualiza memoria al reemplazar | Menos tráfico, más rápido           | Más complejo, posible inconsistencia |

**Tamaño de línea de caché**:
- Al traer datos, se copia todo un bloque (línea) de 8-64 bytes
- Principio de localidad espacial: datos cercanos probablemente se usarán

### 3.4 Caché Multinivel

- **L1**: Caché en el propio chip del procesador (más rápida, más pequeña, ~8-64 KB)
- **L2**: Puede estar en chip o en placa (~256 KB - 2 MB)
- **L3**: Compartida entre núcleos en procesadores multicore (~4-16 MB)

### 3.5 Memoria Virtual

La memoria virtual permite que programas más grandes que la memoria física se ejecuten, usando el disco como extensión de la memoria.

**Paginación**:
- La memoria se divide en páginas de tamaño fijo (típicamente 4 KB)
- La memoria física se divide en marcos de página
- Una tabla de páginas mapea direcciones virtuales a físicas

**TLB (Translation Lookaside Buffer)**:
- Caché de traducción de direcciones virtuales a físicas
- Acelera el acceso a memoria evitando consulta a tabla de páginas

### 3.6 Discos Magnéticos

**Estructura física**:
- Platos recubiertos de material magnético (2-4 platos)
- Cabezas lectoras/escritoras que flotan sobre la superficie (nm de distancia)
- Motor que gira los platos (velocidad en RPM: 5400, 7200, 10000, 15000)
- Actuador que posiciona las cabezas

**Organización de datos**:
- **Pistas (tracks)**: Anillos concéntricos en la superficie
- **Sectores**: Divisiones de pistas (típicamente 512 bytes o 4096 bytes)
- **Cilindros**: Conjunto de pistas alineadas verticalmente
- **Cluster**: Unidad mínima de asignación (varios sectores)

**Parámetros de rendimiento**:
- **Tiempo de búsqueda (seek time)**: Tiempo medio para posicionar las cabezas (8.5 ms típico)
- **Latencia rotacional**: Tiempo medio para que el sector llegue bajo la cabeza (depende de RPM)
- **Tiempo de acceso**: Seek time + Latencia rotacional + Tiempo de lectura

**Cálculo de capacidad**:
Capacidad = (bytes por sector) × (sectores por pista) × (pistas) × (superficies) × (número de platos)

---

## 4. SISTEMA DE ENTRADA/SALIDA

### 4.1 Introducción a los Dispositivos de E/S

> *"Un módulo de E/S conecta los dispositivos periféricos al bus del sistema, realizando la comunicación entre el periférico y el procesador."* — Stallings

**Clasificación de dispositivos**:
- **De entrada**: Teclado, ratón, escáner, micrófono, etc.
- **De salida**: Monitor, impresora, altavoces, etc.
- **De entrada/salida**: Disco duro, pantalla táctil, módem, red, USB, etc.

### 4.2 Módulo de E/S

El módulo de E/S (controlador de dispositivo) tiene como funciones:

**Control y temporización**:
- Coordina el flujo de tráfico entre recursos internos y dispositivos externos
- Ejemplo de secuencia: Interrogar estado → Recibir estado → Enviar comando → Transferir datos

**Comunicación con el procesador**:
- Decodificación de comandos (READ SECTOR, WRITE SECTOR, SEEK)
- Intercambio de datos y estados

**Comunicación con el dispositivo**:
- Envío de comandos y recepción de respuestas
- Formateo de datos según el periférico

**Buffering de datos**:
- Compensa diferencias de velocidad entre procesador y periférico
- Ejemplo: El buffer del disco permite acumular datos antes de transferirlos

**Detección de errores**:
- Detección de errores mecánicos o eléctricos
- Código de paridad para detección de errores de transmisión

### 4.3 Técnicas de Control de E/S

**1. E/S Programada**:
- La CPU ejecuta un programa que controla la transferencia
- La CPU polls (pregunta constantemente) el estado del dispositivo
- **Ventaja**: Simple de implementar
- **Desventaja**: Ineficiente, la CPU espera mientras el dispositivo está ocupado

**2. E/S por Interrupciones**:
- El dispositivo interrumpe la CPU cuando está listo
- La CPU puede hacer otra tarea mientras espera
- Más eficiente que E/S programada
- **Secuencia**: CPU envía comando → hace otra cosa → dispositivo interrumpe → CPU atiende → transferencia

**3. Acceso Directo a Memoria (DMA)**:

> *"DMA (Acceso Directo a Memoria) es la técnica más eficiente para mover grandes volúmenes de datos."* — Stallings

- Un controlador DMA transfiere datos directamente entre dispositivo y memoria
- La CPU solo interviene al inicio y al final de la transferencia
- El DMA toma control del bus temporalmente ("robo de ciclos")
- El procesador solo se ocupa al comienzo y final de la transferencia

**Funcionamiento del DMA**:
1. CPU envía comando al DMA: READ/WRITE, dirección de dispositivo, dirección de memoria inicial, cantidad de palabras
2. CPU continúa con otras tareas
3. DMA transfiere bloque palabra por palabra, sin pasar por la CPU
4. DMA genera interrupción cuando termina
5. CPU solo se involucra al comienzo y al final

**Ejemplo - Controlador DMA 8237A de Intel**:
- El DMA envía señal HOLD al procesador
- El procesador responde con HLDA (reconocimiento de HOLD)
- DMA controla buses para transferir datos
- Al terminar, desactiva HRQ y CPU recupera el bus

### 4.4 Interfaces de Almacenamiento

**IDE/PATA (Integrated Drive Electronics / Parallel ATA)**:
- Estándar clásico para discos duros
- Conexión paralela, cables planos y anchos
- Hasta ~133 MB/s (modo Ultra DMA)

**SATA (Serial ATA)**:
- Reemplazo de PATA, conexión serial punto a punto
- Versiones: SATA 1 (150 MB/s), SATA 2 (300 MB/s), SATA 3 (600 MB/s)
- Física más pequeña, permite conexión en caliente (hot plug)

**SCSI (Small Computer System Interface)**:
- Para servidores y dispositivos de alta velocidad
- Múltiples dispositivos en cadena (hasta 7 o 15)
- Menor latencia que SATA
- Versiones: SCSI estándar, Fast SCSI, Fast-Wide SCSI

**SAS (Serial Attached SCSI)**:
- Sucesor de SCSI paralelo
- Usa comandos SCSI pero con interfaz serial
- Mejores velocidades, conexión en caliente
- Compatible con discos SATA

**SSD (Solid State Drive)**:
- Usa memoria flash no volátil (NAND flash)
- Sin partes móviles
- Muy rápido (baja latencia ~0.1 ms vs disco ~10 ms)
- Muy bajo consumo
- Desventaja: precio por GB más alto, ciclos de escritura limitados (~1000-100000)

---

## 5. SISTEMA DE INTERCONEXIÓN (BUSES)

### 5.1 Concepto de Bus

> *"Un bus es un camino de comunicación entre dos o más dispositivos. Una característica clave de un bus es que se trata de un medio de transmisión compartido."* — Stallings

Si dos dispositivos transmiten durante el mismo periodo de tiempo, sus señales pueden solaparse y distorsionarse. Consiguientemente, solo un dispositivo puede transmitir con éxito en un momento dado.

### 5.2 Tipos de Buses

**Bus de datos**:
- Transporta los datos entre componentes
- Ancho típico: 32 bits, 64 bits
- Bidireccional

**Bus de direcciones**:
- Transporta direcciones de memoria
- Determina el espacio de direcciones direccionable
- Ancho típico: 32 bits (4 GB) o 64 bits

**Bus de control**:
- Transporta señales de control: lectura/escritura, interrupciones, reloj, reset
- Unidireccional típicamente

### 5.3 Elementos de Diseño de un Bus

**Tipos de líneas**:
- **Dedicadas**: Asignadas permanentemente a una función
- **Multiplexadas**: Usan las mismas líneas para diferentes propósitos (ej: dirección y datos alternados en tiempo)

**Multiplexado en tiempo**:
- Ventaja: Ahorra líneas, menor costo
- Desventaja: Se necesita circuitería más compleja, menor rendimiento

### 5.4 Método de Arbitraje

> *"En todos los sistemas, exceptuando los más simples, más de un módulo puede necesitar el control del bus."* — Stallings

**Centralizado**: Un único dispositivo hardware, denominado controlador del bus o árbitro, es responsable de asignar tiempos en el bus.

**Distribuido**: Cada módulo dispone de lógica para controlar el acceso y los módulos actúan conjuntamente para compartir el bus.

### 5.5 Temporización

**Síncrona**: La presencia de un evento en el bus está determinada por un reloj. El bus incluye una línea de reloj. Todos los eventos empiezan al principio del ciclo de reloj.
- Ventaja: Fácil de implementar y verificar
- Desventaja: Menos flexible, todos los dispositivos deben usar la misma frecuencia

**Asíncrona**: La presencia de un evento en el bus es consecuencia y depende de que se produzca un evento previo.
- Ventaja: Permite mezcla de dispositivos lentos y rápidos
- Desventaja: Más complejo de implementar

### 5.6 Jerarquía de Buses

> *"La mayoría de los computadores utilizan varios buses, normalmente organizados jerárquicamente."* — Stallings

**Estructura típica**:
1. **Bus local**: Conecta procesador a caché L1
2. **Bus de sistema**: Conecta memoria principal, puede conectar caché L2
3. **Bus de expansión**: Para dispositivos de E/S

### 5.7 PCI (Peripheral Component Interconnect)

> *"PCI es un bus muy popular de ancho de banda elevado, independiente del procesador, que se puede utilizar como bus de periféricos o bus para una arquitectura de entreplanta."* — Stallings

**Características**:
- Hasta 64 líneas de datos a 66 MHz
- Velocidad de transferencia: 528 MB/s (4.224 Gbps para 64 bits a 66 MHz)
- Temporización síncrona
- Arbitraje centralizado
- Utiliza arbitraje oculto (solinapado) - arbitraje mientras転送
- Soporta plug-and-play

---

## 6. UNIDAD DE CONTROL

### 6.1 Función de la Unidad de Control

> *"La Unidad de Control tiene como función el secuenciamiento y la ejecución de las microoperaciones que constituyen el repertorio de instrucciones del procesador."* — Stallings

**Responsabilidades**:
- Extraer instrucciones de memoria
- Decodificar instrucciones
- Generar señales de control para ejecutar cada instrucción
- Manejar el flujo de datos entre registros, ALU y memoria
- Procesar interrupciones

**Entradas de la UC**:
- Registro de Instrucción (IR) - código de operación actual
- Flags de la ALU - indican condiciones del resultado
- Señales de control externas (como pedidos de interrupción)
- Clock del sistema

**Salidas de la UC**:
- Señales de habilitación para todos los elementos del sistema
- Señales de control para multiplexores, demultiplexores
- Señales de lectura/escritura para memoria y E/S

### 6.2 Ciclo de Búsqueda (Fetch Cycle)

El ciclo de búsqueda es común a todas las instrucciones:

**Microoperaciones**:

| Ciclo | Microoperación              | Descripción                               |
|-------|-----------------------------|-------------------------------------------|
| t₁    | MAR ← PC                    | Cargar dirección de la instrucción en MAR |
| t₂    | MBR ← mem[MAR], PC ← PC + 1 | Leer instrucción de memoria y avanzar PC  |
| t₃    | IR ← MBR                    | Cargar instrucción en IR                  |

### 6.3 Implementación de la Unidad de Control

**Control Cableado (Hardwired)**:
- Usa circuitería combinacional y secuencial
- Rápido
- Inflexible (difícil modificar, agregar nuevas instrucciones)
- Común en arquitecturas RISC
- Diseñado como máquina de estados finitos

**Control Microprogramado**:
> *"La microprogramación consiste en una memoria en la que se 'escriben' en cada palabra las señales de control activas de las microoperaciones."* — Material de Clase

- Instrucciones almacenadas como microinstrucciones en memoria de control
- Más flexible (fácil agregar nuevas instrucciones)
- Más lento que cableado
- Común en arquitecturas CISC

### 6.4 Microprogramación

**Microinstrucción**: Cada instrucción de máquina se descompone en una secuencia de microoperaciones.

**Formato típico de microinstrucción**:
- Campo de señales de control (qué señales activar)
- Campo de dirección siguiente (para secuenciamiento)
- Campo de condición (para saltos condicionales)

**Memoria de control**:
- Almacena las microinstrucciones
- Cada dirección corresponde a una microinstrucción
- Secuenciamiento controlado por campo de dirección siguiente y flags

**Decisión de la siguiente dirección**:
1. **Buscar siguiente instrucción**: PC ← PC + 1 en registro de dirección de control
2. **Salto según microinstrucción**: Cargar campo de dirección del registro intermedio
3. **Salto según código de operación**: Cargar dirección basada en IR

**Funcionamiento de la UC microprogramada - Secuencia de operación**:

1. La lógica de secuenciamiento envía un comando de lectura a la memoria de control
2. La palabra especificada por el registro de dirección de control es leída en el registro intermedio de control
3. El registro intermedio de control genera las señales de control e información de la siguiente dirección
4. La lógica de secuenciamiento carga la nueva dirección en el registro de dirección de control

Todo esto ocurre en un ciclo de reloj.

**Ventajas del control microprogramado**:
- Flexibilidad: mudah agregar nuevas instrucciones
- Fácil de modificar y depurar
- Coste de desarrollo menor que el control cableado

**Desventajas del control microprogramado**:
- Más lento que el control cableado
- Cada microoperación requiere acceder a la memoria de control

### 6.5 Ejemplo de Microprograma

Para una instrucción como ADD Acc, [Dir]:
1. Microinstrucción 1: MAR ← PC (buscar instrucción)
2. Microinstrucción 2: IR ← MBR, PC ← PC + 1 (decodificar)
3. Microinstrucción 3: MAR ← [Dir] (buscar operando)
4. Microinstrucción 4: MBR ← mem[MAR] (leer dato)
5. Microinstrucción 5: AC ← AC + MBR (ejecutar suma)
6. Microinstrucción 6: Fin (volver al paso 1)

---

## 7. INTERRUPCIONES

### 7.1 Concepto de Interrupción

> *"Para aprovechar mejor la utilización del procesador durante una operación de E/S, se usan interrupciones."* — Stallings, Organización y Arquitectura de Computadoras

Una interrupción es una señal que causa que la CPU suspenda su ejecución actual y transfiera el control a una rutina de servicio de interrupción (ISR, Interrupt Service Routine).

**Problema sin interrupciones**: La CPU hace polling constantemente (pregunta si el dispositivo necesita atención) → ineficiente, desperdicia ciclos de CPU.

**Solución con interrupciones**: El dispositivo interrumpe cuando está listo → CPU hace otras cosas mientras espera.

### 7.2 Tipos de Interrupciones

**Interrupciones de hardware (externas)**:
- Generadas por dispositivos de E/S
- Viajan por líneas IRQ (Interrupt Request)
- Ejemplos: Tecla presionada, datos recibidos por red, timer del sistema

**Interrupciones de software (excepciones)**:
- Generadas por condiciones de error durante la ejecución
- Ejemplos: División por cero, código de operación inválido, violación de memoria (acceder a zona protegida), fallo de página

**Traps (interrupciones programadas)**:
- Generadas voluntariamente por el programa
- Ejemplo: Llamadas al sistema operativo (syscalls) - INT 21h en DOS

### 7.3 Procesamiento Completo de una Interrupción

**Desde la perspectiva del dispositivo de E/S**:

1. Dispositivo completa operación de E/S
2. Envía señal de interrupción por líneas de control
3. Espera confirmación (ACK)
4. Cuando CPU solicita dato, lo coloca en bus de datos

**Desde la perspectiva del procesador**:

1. CPU termina la instrucción en ejecución actual
2. **Salva contexto del programa que se ejecuta**:
   - PC (Program Counter) se guarda en stack
   - PSW (Program Status Word) se guarda en stack
   - Contenido de registros del procesador se salva
3. Identifica fuente de interrupción (si hay varias, determina prioridad)
4. Carga PC con dirección de la rutina de servicio
5. Ejecuta la ISR (Interrupt Service Routine)
6. Restaura contexto salvado (registros, PSW, PC)
7. Retorna al programa interrumpido exactamente donde estaba

> *"Es importante salvar toda la información de estado del programa interrumpido para poder reasumir la ejecución. Esto es debido a que la interrupción no es una rutina llamada por el programa, más bien puede ocurrir a cualquier momento y en cualquier punto de la ejecución del programa. Su ocurrencia es impredecible."* — Stallings

### 7.4 Ejemplo Completo de Interrupción por E/S

**Escenario**: CPU envía comando READ y mientras espera, hace otra tarea.

1. **CPU envía comando READ** al módulo de E/S y se ocupa de otra tarea
2. **Módulo de E/S lee datos** del periférico y guarda en sus registros internos
3. **Módulo envía señal de interrupción** al procesador
4. **CPU termina instrucción actual** (no se interrumpe a mitad de instrucción)
5. **CPU salva contexto** en stack (PC, PSW, registros)
6. **CPU ejecuta ISR**:
   - Lee datos del módulo de E/S
   - Los almacena en memoria
7. **ISR termina** y restaura contexto del stack
8. **CPU continúa** donde estaba exactamente

### 7.5 Manejo de Múltiples Interrupciones

**Métodos de prioridad**:
- Dispositivo con mayor prioridad es atendido primero
- Interrupciones de menor prioridad pueden ser interrumpidas por las de mayor prioridad
- Se usa un controlador de interrupciones para manejar múltiples solicitudes

**Daisy chain**: Las interrupciones se conectan en cadena, el primero que responde tiene prioridad.

**Máscara de interrupciones**: Permite deshabilitar temporalmente ciertas interrupciones.

### 7.6 Controlador de Interrupciones

El controlador de interrupciones (ej: 8259A en sistemas Intel):
- Recibe múltiples solicitudes de interrupción (IRQ0-IRQ7 o IRQ0-IRQ15)
- Determina cuál atender según prioridad
- Envía señal de interrupción a CPU
- Proporciona el vector de interrupción

**Funcionamiento**:
1. Recibe IRQ de dispositivo
2. Evalúa prioridad
3. Si puede interromper, envía INT a CPU
4. CPU responde con INTA (acknowledge)
5. Controlador proporciona vector de interrupción
6. CPU salta a la ISR correspondiente

### 7.7 Diferencia entre Interrupciones y Excepciones

| Característica | Interrupción                            | Excepción                                          |
|----------------|-----------------------------------------|----------------------------------------------------|
| Origen         | Dispositivos hardware externos          | Condiciones de error en CPU                        |
| Sincronismo    | Asíncrono (impredecible)                | Sincrónico (ocurre con instrucción)                |
| Retorno        | Siempre retorna a siguiente instrucción | Puede retornar a la instrucción que causó el error |

### 7.8 Interrupciones y Rendimiento

Las interrupciones, aunque útiles, tienen overhead:
- Tiempo de CPU para salvar/restaurar contexto
- Tiempo para ejecutar la ISR
- Posibles problemas de cache (cache misses al cambiar de contexto)

Es importante diseñar sistemas donde las interrupciones no sean demasiado frecuentes para evitar degradación de rendimiento.

---

## 8. ARQUITECTURA VON NEUMANN

### 8.1 Origen y Contexto Histórico

> *"El computador con programa almacenado (stored-program computer) es una arquitectura fundamental en la que tanto las instrucciones como los datos se almacenan en la misma memoria. Este concepto fue descrito por John von Neumann en el documento 'First Draft of a Report on the EDVAC' (1945), y se conoce como la arquitectura Von Neumann."* — Stallings, Organización y Arquitectura de Computadoras

La arquitectura Von Neumann surgió como propuesta en 1945 en el proyecto EDVAC (Electronic Discrete Variable Automatic Computer), sucesor del ENIAC. El ENIAC tenía el problema de que cada vez que se quería cambiar el programa había que reconectar físicamente los cables, lo cual era un proceso lento y propenso a errores. La propuesta de Von Neumann fue revolucionaria: almacenar las instrucciones del programa en la misma memoria que los datos, permitiendo que el computador cambiara de tarea simplemente leyendo un nuevo programa desde memoria.

### 8.2 Concepto Fundamental: Programa Almacenado

El principio clave de la arquitectura Von Neumann es que **las instrucciones y los datos comparten el mismo espacio de memoria**. Esto significa que:

- El programa se representa como números binarios en memoria
- La CPU lee las instrucciones desde memoria, las decodifica y las ejecuta
- Tanto el código del programa como los datos que manipula residen en la misma memoria
- La CPU distingue entre instrucciones y datos interpretando el contexto (qué está leyendo en cada momento)

### 8.3 Componentes Estructurales

La arquitectura Von Neumann está compuesta por tres bloques principales interconectados a través de buses:

**1. Unidad Central de Procesamiento (CPU)**:
- **Unidad de Control (UC)**: Dirige y coordina todas las operaciones. Lee instrucciones, las decodifica y genera las señales de control necesarias.
- **Unidad Aritmético-Lógica (ALU)**: Realiza las operaciones aritméticas (suma, resta, multiplicación, división) y lógicas (AND, OR, XOR, NOT, comparaciones).
- **Registros internos**: Memorias de alta velocidad dentro del procesador (PC, IR, AC, MAR, MBR, etc.).

**2. Memoria Principal**:
- Almacena tanto las instrucciones del programa como los datos
- Es una secuencia de palabras direccionables
- Cada posición tiene una dirección única
- Típicamente organizada en bytes o palabras de n bits

**3. Sistema de Entrada/Salida (E/S)**:
- Permite la comunicación con dispositivos externos (teclado, pantalla, disco, red)
- A través de módulos de E/S (controladores)
- Comparte el mismo bus que la memoria

**4. Buses del Sistema**:
- **Bus de datos**: Transporta los datos entre módulos (bidireccional)
- **Bus de direcciones**: Transporta la dirección de memoria o dispositivo (unidireccional, desde CPU)
- **Bus de control**: Transporta señales de control (lectura/escritura, interrupciones, etc.)

### 8.4 Diagrama de la Arquitectura Von Neumann

```
                    ┌─────────────────────────────────┐
                    │     Unidad de Control (UC)      │
                    │   ┌─────────────────────────┐   │
                    │   │  Secuenciamiento de     │   │
                    │   │  instrucciones          │   │
                    │   └─────────────────────────┘   │
                    └────────────────┬────────────────┘
                                     │ señales de control
                                     ▼
   ┌──────────┐    bus de datos    ┌──────────┐    bus de datos    ┌──────────┐
   │          │◄──────────────────►│          │◄──────────────────►│          │
   │ Memoria  │                    │   CPU    │                    │    E/S   │
   │ Principal│◄──────────────────►│  (ALU +  │◄──────────────────►│ (Módulos)│
   │          │   bus de direcciones│  UC)    │   bus de direcciones│         │
   │          │◄──────────────────►│          │◄──────────────────►│          │
   └──────────┘                    └──────────┘                    └──────────┘
                ▲                         ▲                              ▲
                │                         │                              │
                └─────── bus de control ───┴──────────────────────────────┘
```

### 8.5 Funcionamiento Básico

El computador basado en arquitectura Von Neumann funciona ejecutando repetidamente el ciclo de instrucción:

1. **Fetch (Búsqueda)**: La UC lee la siguiente instrucción desde la memoria (dirección indicada por el PC).
2. **Decode (Decodificación)**: La instrucción se decodifica para determinar qué operación realizar.
3. **Execute (Ejecución)**: Se ejecuta la operación (puede ser aritmética, lógica, de transferencia, de control, etc.).
4. **Store (Almacenamiento)**: Si la operación produce un resultado, se almacena en un registro o en memoria.
5. **Repeat**: Se incrementa el PC y se repite el ciclo.

### 8.6 Registros Fundamentales

**PC (Program Counter / Contador de Programa)**:
- Contiene la dirección de la próxima instrucción a ejecutar
- Se incrementa automáticamente después de cada fetch
- Puede modificarse por instrucciones de salto (JMP, JNZ, CALL, RET)

**IR (Instruction Register / Registro de Instrucción)**:
- Contiene la instrucción actualmente en ejecución
- La UC lo decodifica para generar las señales de control

**AC (Acumulador)**:
- Registro principal para operaciones aritméticas y lógicas
- Almacena uno de los operandos y、通常 el resultado

**MAR (Memory Address Register)**:
- Contiene la dirección de memoria que será accedida
- Se conecta directamente al bus de direcciones

**MBR (Memory Buffer Register / MDR)**:
- Contiene el dato que va a ser escrito en memoria o el dato recién leído
- Se conecta al bus de datos

### 8.7 Características Principales

| Característica              | Descripción                                                                              |
|-----------------------------|------------------------------------------------------------------------------------------|
| Programa almacenado         | Las instrucciones residen en memoria como datos binarios                                 |
| Memoria única               | Datos e instrucciones comparten el mismo espacio de memoria                              |
| Ejecución secuencial        | Las instrucciones se ejecutan una tras otra (salvo saltos)                               |
| Unidad de control central   | Una sola UC gobierna todas las operaciones                                               |
| Buses compartidos           | Datos, instrucciones y E/S comparten los mismos buses                                   |
| Representación binaria      | Toda la información (datos e instrucciones) se representa en binario                    |

### 8.8 Limitación: El Cuello de Botella de Von Neumann

> *"El cuello de botella de Von Neumann (Von Neumann bottleneck) es una limitación en el rendimiento causada por el bus único que conecta la CPU con la memoria. Como las instrucciones y los datos comparten el mismo bus, la CPU no puede leer una instrucción mientras lee un dato al mismo tiempo."* — Stallings

La principal limitación de esta arquitectura es que **la CPU pasa mucho tiempo esperando a que la memoria le entregue datos o instrucciones**, ya que ambas comparten el mismo bus. Esto se conoce como el **"cuello de botella de Von Neumann"**.

**Consecuencias**:
- Limita la velocidad del procesador: el rendimiento depende de la velocidad de la memoria
- La CPU permanece ociosa gran parte del tiempo esperando transferencias
- A medida que los procesadores se hicieron más rápidos, esta limitación se volvió más pronunciada

**Soluciones modernas**:
- **Memoria caché**: Memoria pequeña y rápida entre CPU y memoria principal
- **Pipeline de instrucciones**: Permite solapar la ejecución de varias instrucciones
- **Arquitectura Harvard modificada**: Cachés separados para instrucciones y datos (L1I y L1D)
- **Predicción de saltos**: Reduce esperas por instrucciones de bifurcación
- **Prefetch**: Leer instrucciones anticipadamente

### 8.9 Comparación con la Arquitectura Harvard

| Característica          | Von Neumann                     | Harvard                                    |
|-------------------------|---------------------------------|--------------------------------------------|
| Memoria                 | Única para datos e instrucciones| Separada para datos e instrucciones        |
| Buses                   | Compartidos                     | Independientes para datos e instrucciones  |
| Velocidad               | Más lenta (cuello de botella)   | Más rápida (acceso simultáneo)             |
| Flexibilidad            | Mayor (programa almacenado)     | Menor (arquitectura cableada típicamente)  |
| Complejidad HW          | Menor                           | Mayor                                      |
| Uso típico              | Computadoras de uso general     | DSPs, microcontroladores, procesadores específicos |

En la práctica, los procesadores modernos combinan ambas ideas: usan una arquitectura Von Neumann a nivel global pero implementan cachés separadas (L1) para instrucciones y datos, acercándose al modelo Harvard en su interior.

### 8.10 Importancia Histórica y Vigencia

La arquitectura Von Neumann es la base de prácticamente todas las computadoras de uso general modernas (x86, ARM, RISC-V, etc.). Aunque tiene limitaciones, su concepto fundamental —el programa almacenado— sigue siendo el pilar de la computación actual y la razón por la que las computadoras son máquinas de propósito general capaces de ejecutar cualquier programa.

---

## 9. CICLO DE INSTRUCCIÓN

### 9.1 Definición y Propósito

> *"El ciclo de instrucción es el procedimiento completo que la CPU sigue para procesar una instrucción. Incluye la búsqueda de la instrucción en memoria, su decodificación, la ejecución de la operación y el almacenamiento del resultado."* — Stallings, Organización y Arquitectura de Computadoras

El ciclo de instrucción es el procedimiento fundamental que ejecuta la CPU para cada instrucción. Es el latido del procesador: se repite indefinidamente mientras el computador está encendido, procesando instrucción tras instrucción.

Cada instrucción pasa por una serie de fases bien definidas. Comprender este ciclo es esencial para entender cómo funciona un computador a bajo nivel.

### 9.2 Fases Principales del Ciclo de Instrucción

El ciclo de instrucción se divide en **tres fases principales**, cada una con microoperaciones específicas:

#### **Fase 1: Fetch (Búsqueda / Captura)**

La instrucción se lee desde la memoria y se carga en el registro de instrucción (IR).

**Microoperaciones**:
```
t0: MAR ← PC                              [dirección de la próxima instrucción]
t1: MBR ← Memoria[MAR]                    [lectura de la instrucción desde memoria]
            PC ← PC + 1                   [incrementar PC para próxima instrucción]
t2: IR ← MBR[opcode]                      [cargar opcode en registro de instrucción]
```

**Descripción paso a paso**:
1. El contenido del PC (dirección de la próxima instrucción) se transfiere al MAR
2. Se genera señal de control de lectura (READ) hacia memoria
3. La memoria coloca la instrucción en el bus de datos y la CPU la carga en el MBR
4. Simultáneamente se incrementa el PC para apuntar a la siguiente instrucción
5. El opcode (parte de la instrucción que indica la operación) se transfiere al IR

#### **Fase 2: Decode (Decodificación)**

La instrucción en el IR se interpreta para determinar qué operación realizar y qué operandos necesita.

**Microoperaciones**:
```
t3: Decodificar IR[opcode]                 [identificar la operación]
     Determinar tipo de instrucción y operandos necesarios
     Generar señales de control correspondientes
```

En esta fase:
- Se identifica el código de operación (opcode)
- Se determina si requiere operandos y de qué tipo
- Se prepara la ALU con la operación a realizar
- Se generan las señales de control que gobernarán la ejecución

#### **Fase 3: Execute (Ejecución)**

Se ejecuta la operación correspondiente. Esta fase varía según el tipo de instrucción:

**Para instrucciones aritmético-lógicas (ADD, SUB, AND, OR)**:
```
t4: AC ← AC op MBR                        [operación entre acumulador y memoria]
     (o bien ALU realiza operación y guarda resultado)
```

**Para instrucciones de transferencia (LOAD, STORE)**:
```
t4: MAR ← IR[address]                     [dirección del dato]
t5: MBR ← Memoria[MAR]                    [cargar dato] (para LOAD)
     Memoria[MAR] ← MBR                    [guardar dato] (para STORE)
```

**Para instrucciones de salto (JMP, BRANCH)**:
```
t4: Si condición verdadera:
        PC ← IR[address]                 [saltar a la dirección indicada]
     Si no:
        PC ← PC + 1                       [continuar secuencialmente]
```

**Para instrucciones de E/S**:
```
t4: Activar módulo de E/S
     Transmitir comando al controlador
     Esperar acknowledgment
```

### 9.3 Diagrama del Ciclo de Instrucción

```
       ┌─────────────┐
       │   INICIO    │
       └──────┬──────┘
              │
              ▼
       ┌──────────────────┐
       │ MAR ← PC         │
       │ PC ← PC + 1      │
       └──────┬───────────┘
              │
              ▼
       ┌──────────────────┐
       │ MBR ← MEM[MAR]   │  ◄──────┐
       │ IR ← MBR         │         │
       └──────┬───────────┘         │
              │                     │
              ▼                     │
       ┌──────────────────┐         │
       │ Decodificar IR   │         │
       └──────┬───────────┘         │
              │                     │
       ┌──────┴───────┬─────┬───────┴─────┬──────────────┐
       ▼              ▼     ▼             ▼              ▼
   ┌────────┐    ┌────────┐  ┌──────┐  ┌────────┐    ┌────────┐
   │ Aritm. │    │Memoria │  │ Salto│  │  E/S   │    │  Otras │
   │  Lógica│    │LOAD/ST │  │ JMP  │  │        │    │        │
   └───┬────┘    └───┬────┘  └──┬───┘  └───┬────┘    └───┬────┘
       │             │          │          │             │
       └─────────────┴──────────┴──────────┴─────────────┘
                              │
                              ▼
                       ┌─────────────┐
                       │   Repetir   │ ───► Volver a Fetch
                       └─────────────┘
```

### 9.4 Ejemplo Detallado: Ejecución de ADD (Suma)

Supongamos que la instrucción a ejecutar es: `ADD X` (sumar al acumulador el contenido de la dirección X)

**Microoperaciones paso a paso**:

| Tiempo | Microoperación                        | Descripción                                    |
|--------|---------------------------------------|------------------------------------------------|
| t0     | MAR ← PC                             | Cargar dirección de la instrucción             |
| t1     | MBR ← MEM[MAR]; PC ← PC + 1          | Leer instrucción; incrementar PC               |
| t2     | IR ← MBR                             | Cargar instrucción en IR                       |
| t3     | (decodificar IR; preparar operandos) | Identificar operación ADD, obtener dirección X |
| t4     | MAR ← IR[address]                    | Cargar dirección del operando                  |
| t5     | MBR ← MEM[MAR]                       | Leer operando desde memoria                    |
| t6     | AC ← AC + MBR                        | Sumar operando al acumulador                  |

### 9.5 Tipos de Instrucciones en el Ciclo

**Instrucciones de referencia a memoria**:
- LOAD: Trae un dato desde memoria a un registro
- STORE: Guarda un dato desde un registro en memoria

**Instrucciones aritmético-lógicas**:
- ADD, SUB, MUL, DIV: Operaciones aritméticas
- AND, OR, XOR, NOT: Operaciones lógicas
- CMP: Comparación

**Instrucciones de control de flujo**:
- JMP / BRANCH: Salto incondicional o condicional
- CALL / RET: Llamada y retorno de subrutinas
- HALT: Detener la CPU

**Instrucciones de E/S**:
- IN / OUT: Lectura/escritura desde/hacia dispositivos

### 9.6 Ciclo Fetch-Execute

Una forma simplificada de entender el ciclo es verlo como una **alternancia continua** entre dos etapas:

**Fetch**: La CPU obtiene la siguiente instrucción desde memoria.
**Execute**: La CPU ejecuta la instrucción recién obtenida.

```
   ┌─────────┐
   │  FETCH  │◄─────────────┐
   └────┬────┘              │
        │                   │
        ▼                   │
   ┌─────────┐              │
   │ EXECUTE │──────────────┘
   └─────────┘
```

En realidad, cada uno de estos pasos se subdivide en microoperaciones más finas, controladas por la Unidad de Control a través de señales temporizadas.

### 9.7 Señales de Control durante el Ciclo

Durante el ciclo de instrucción, la UC genera diversas señales que coordinan el funcionamiento de los componentes:

- **READ / WRITE**: Habilitan lectura o escritura en memoria
- **ALU_OP**: Indica a la ALU qué operación realizar
- **LOAD_AC, LOAD_IR, LOAD_PC**: Permiten cargar registros específicos
- **INCREMENT_PC**: Incrementa el contador de programa
- **MEM_TO_MBR, MBR_TO_AC**: Controlan transferencias entre registros y memoria
- **BUS_ENABLE**: Habilita el uso del bus por parte de un dispositivo

### 9.8 Tiempos y Ciclo de Reloj

Todas las microoperaciones del ciclo de instrucción se sincronizan mediante el **reloj del sistema** (clock). Cada acción elemental requiere al menos un ciclo de reloj.

**Conceptos importantes**:
- **Ciclo de reloj (T)**: La unidad básica de tiempo, determinada por la frecuencia del reloj
- **Ciclo de máquina**: El tiempo necesario para completar una operación elemental
- **Ciclo de instrucción**: El tiempo total para completar una instrucción (puede requerir varios ciclos de máquina)

**Relación**: Un ciclo de instrucción = N ciclos de máquina, donde N depende de la complejidad de la instrucción.

### 9.9 Mejoras al Ciclo de Instrucción

Para aumentar el rendimiento, se han desarrollado diversas técnicas:

**Pipeline de instrucciones**:
- Permite solapar la ejecución de varias instrucciones
- Mientras una instrucción se está ejecutando, la siguiente ya se está leyendo
- Reduce el tiempo promedio por instrucción (CPI cercano a 1)
- Etapas típicas: IF (Instruction Fetch), ID (Instruction Decode), EX (Execute), MEM (Memory Access), WB (Write Back)

**Arquitectura RISC (Reduced Instruction Set Computer)**:
- Instrucciones de tamaño fijo y simples
- Todas se ejecutan en un ciclo de reloj
- Facilita el uso de pipeline

**Arquitectura CISC (Complex Instruction Set Computer)**:
- Instrucciones más complejas de longitud variable
- Requieren múltiples ciclos de reloj
- Más trabajo por instrucción

**Procesamiento superescalar**:
- Múltiples unidades de ejecución que operan en paralelo
- Varias instrucciones se completan por ciclo de reloj

### 9.10 Importancia del Ciclo de Instrucción

Comprender el ciclo de instrucción es fundamental porque:

- **Es la base del funcionamiento de toda CPU**: cada procesador Von Neumann ejecuta variantes de este ciclo
- **Explica el rendimiento**: el tiempo de ejecución = instrucciones × ciclos/instrucción × tiempo/ciclo
- **Permite optimizar programas**: minimizando instrucciones y aprovechando el pipeline
- **Es esencial para entender interrupciones, DMA y otros mecanismos**: que interrumpen o modifican este ciclo
- **Es la base para diseñar y analizar procesadores**: cualquier modificación al ciclo afecta directamente el rendimiento

### 9.11 Relación con la Arquitectura Von Neumann

El ciclo de instrucción es el procedimiento que ejecuta la **CPU Von Neumann** para procesar instrucciones almacenadas en la **memoria compartida**. Ambos conceptos están profundamente vinculados:

- La **arquitectura Von Neumann** define la **estructura** (memoria única, buses compartidos, CPU con UC y ALU)
- El **ciclo de instrucción** define el **procedimiento** (qué hace la CPU paso a paso para cada instrucción)

Sin el programa almacenado de Von Neumann, no sería posible el ciclo de instrucción. Y sin el ciclo de instrucción, la arquitectura Von Neumann no podría ejecutar programas.

---

## 10. REPERTORIO DE INSTRUCCIONES

### 10.1 Concepto y Definición

> *"El repertorio de instrucciones (instruction set) es el conjunto completo de instrucciones que un procesador es capaz de ejecutar. Define las capacidades del computador, su forma de interactuar con la memoria y los dispositivos de E/S, y es la interfaz entre el hardware y el software."* — Stallings, Organización y Arquitectura de Computadoras

El **repertorio de instrucciones** (también llamado *juego de instrucciones* o *instruction set architecture - ISA*) es el conjunto completo de operaciones que un procesador puede ejecutar directamente. Especifica:

- Las operaciones que la CPU puede realizar
- Los formatos binarios de cada instrucción
- Los modos de direccionamiento soportados
- Los tipos de datos que manipula
- Los registros disponibles para el programador

El repertorio es la **abstracción fundamental** entre el hardware y el software: el programador escribe instrucciones del repertorio (en lenguaje assembly o compilado), y el hardware las ejecuta sin necesidad de conocer detalles internos de implementación.

### 10.2 Lenguaje de Alto Nivel vs Lenguaje de Máquina

**Lenguaje de alto nivel**: Expresa las instrucciones de forma algebraica concisa usando variables. Por ejemplo:
```
X = X + Y
```
Esta simple asignación requiere ser traducida a varias instrucciones de máquina.

**Lenguaje de máquina (bajo nivel)**: Expresa las operaciones de manera elemental, involucrando transferencias de datos desde/hacia registros. La misma operación anterior se traduce típicamente a tres instrucciones:
1. Cargar un registro con el contenido de la posición de memoria X
2. Sumar al registro el contenido de la posición de memoria Y y guardar el resultado en otro registro
3. Almacenar el contenido de este registro en la posición de memoria X

**Consecuencias importantes**:
- Una instrucción de alto nivel generalmente requiere varias instrucciones de máquina
- El conjunto de instrucciones de máquina debe ser capaz de expresar cualquier operación de alto nivel
- El programa escrito en lenguaje de alto nivel debe convertirse a lenguaje de máquina (compilación o interpretación) antes de ejecutarse

### 10.3 Elementos de una Instrucción de Máquina

> *"Una instrucción de máquina es una cadena binaria que indica a la CPU qué operación realizar y sobre qué datos."* — Notas de Clase

Una instrucción de máquina típica se compone de los siguientes campos:

**1. Código de operación (CodOp / Opcode)**:
- Especifica la operación a realizar (suma, E/S, transferencia, etc.)
- Su tamaño determina la cantidad máxima de operaciones distintas del procesador
- Con n bits se pueden representar hasta 2ⁿ operaciones diferentes

**2. Referencia a operando fuente**:
- Indica dónde se encuentran los datos de entrada para la instrucción
- La operación puede implicar uno o más operandos fuente
- Los operandos pueden ser registros, posiciones de memoria o dispositivos de E/S

**3. Referencia al operando resultado**:
- Especifica dónde se almacenará el resultado de la operación
- Muchas instrucciones almacenan el resultado sobre uno de los operandos fuente (operación destructiva)

**4. Referencia a la siguiente instrucción**:
- Indica a la CPU de dónde captar la siguiente instrucción tras completarse la actual
- En la mayoría de las arquitecturas este campo es **implícito** y se obtiene del registro Contador de Programa (PC)

**Ejemplo de formato general**:
```
| Opcode  |  Operando fuente 1  |  Operando fuente 2  |  Resultado  | Sig. Inst. |
|  n bits |      m bits          |      p bits          |   q bits    |  r bits   |
```

### 10.4 Número de Direcciones por Instrucción

El número de direcciones explícitas en una instrucción afecta tanto a la longitud de la instrucción como a la complejidad del hardware. A medida que se eliminan campos explícitos, se hace más uso de registros implícitos (como el acumulador).

**Instrucciones de 3 direcciones** (las más completas):
Formato típico: `OP destino, fuente1, fuente2`

Ejemplo: `ADD X, Y, Z` (X ← Y + Z)
- Permiten especificar explícitamente dos operandos fuente y un destino
- Más flexibles y potentes
- Generan instrucciones más largas (más espacio en memoria)
- Requieren más bits por instrucción

**Instrucciones de 2 direcciones** (compromiso):
Formato típico: `OP destino, fuente`

Ejemplo: `ADD X, Y` (X ← X + Y)
- Un operando actúa como fuente y destino simultáneamente
- Longitud intermedia
- Pierde la no破坏性 de los operandos

**Instrucciones de 1 dirección** (simples):
Formato típico: `OP operando` (operación implícita con el acumulador)

Ejemplo: `ADD X` (AC ← AC + X)
- Asumen un acumulador implícito
- Las instrucciones más cortas
- Requieren más instrucciones para operaciones complejas

**Instrucciones de 0 direcciones** (basadas en pila):
Formato típico: solo opcode (operandos en el tope de la pila)

Ejemplo: `ADD` (tope ← tope + siguiente)
- Usadas en calculadoras y algunas máquinas de pila
- Muy compactas
- Requieren push/pop explícitos

**Resumen comparativo**:

| Tipo | Direcciones | Ejemplo ADD | Longitud | Ventajas | Desventajas |
|------|-------------|-------------|----------|----------|-------------|
| 3 direcciones | 3 | ADD X,Y,Z | Mayor | Flexible, potente | Más memoria |
| 2 direcciones | 2 | ADD X,Y | Media | Balance | Destruye operandos |
| 1 dirección | 1 | ADD X (con AC) | Menor | Simple | Más instrucciones |
| 0 direcciones | 0 | ADD (con pila) | Mínima | Compacta | Overhead de pila |

### 10.5 Tipos de Instrucciones

Las instrucciones se pueden clasificar según la operación que realizan:

**1. Instrucciones de transferencia de datos**:
- Mueven datos entre registros, memoria o dispositivos de E/S
- No modifican los datos, solo los trasladan
- Ejemplos: `MOV`, `LOAD`, `STORE`, `PUSH`, `POP`, `MOVE`, `XCHG` (intercambio)

**2. Instrucciones aritméticas**:
- Realizan operaciones matemáticas
- Ejemplos: `ADD`, `SUB`, `MUL`, `DIV`, `INC`, `DEC`, `NEG`, `ABS`

**3. Instrucciones lógicas y de comparación**:
- Operan a nivel de bits o realizan comparaciones
- Ejemplos: `AND`, `OR`, `XOR`, `NOT`, `CMP`, `TEST`

**4. Instrucciones de desplazamiento y rotación**:
- Mueven bits dentro de una palabra
- Ejemplos: `SHL` (shift left), `SHR` (shift right), `ROL` (rotate left), `ROR` (rotate right), `SAL`/`SAR` (shift aritmético)
- Multiplicar o dividir por 2 con un desplazamiento

**5. Instrucciones de control del sistema**:
- Gestionan el modo de operación del procesador
- Ejemplos: `HLT` (halt), `NOP` (no operación), `STI`/`CLI` (habilitar/deshabilitar interrupciones), `SYS` (llamada al sistema)

**6. Instrucciones de control de flujo o transferencia de control**:
- Modifican el flujo secuencial de ejecución
- Permiten implementar decisiones, ciclos y subrutinas
- Subtipos:
  - **Saltos incondicionales**: `JMP`, `BR`
  - **Saltos condicionales**: `JE`, `JNE`, `JZ`, `JNZ`, `JG`, `JL`, `JGE`, `JLE` (según flags)
  - **Llamadas a subrutina**: `CALL`, `BSR`
  - **Retorno de subrutina**: `RET`, `RTS`

### 10.6 Tipos de Operandos

Los operandos que manipulan las instrucciones pueden ser de distintos tipos:

**Direcciones**: Ubicación de memoria o puerto de E/S. Contienen la dirección (puntero) donde se encuentra el dato.

**Números**: Valores numéricos en distintas representaciones (enteros, punto flotante, BCD, decimal).

**Caracteres**: Codificados usualmente en ASCII (7 u 8 bits) o Unicode. Las máquinas más simples solo procesan caracteres, las más complejas tienen instrucciones específicas para manejo de strings.

**Datos lógicos**: Bits o patrones de bits sobre los que se realizan operaciones booleanas (AND, OR, XOR, NOT).

### 10.7 Transferencia y Representación de Datos

**Representación en la instrucción**: El operando se representa mediante:
- Una dirección explícita en la instrucción
- Un valor inmediato (literal incluido en la instrucción)
- Una referencia implícita (registro fijo como el acumulador)
- Una referencia indirecta (puntero)

**Tipos de datos transferidos**:
- Bytes (8 bits)
- Words (16 bits)
- Double words (32 bits)
- Quad words (64 bits)
- Cadenas de caracteres (strings)

### 10.8 Procedimientos (Subrutinas)

> *"Un procedimiento es un conjunto de instrucciones que puede ser invocado múltiples veces desde distintos puntos del programa, retornando siempre al punto siguiente a la llamada."* — Stallings

**Definición**: Un procedimiento (subrutina, función, método) es una unidad de código reutilizable que se almacena una sola vez en memoria y se ejecuta desde distintos puntos.

**Mecanismo de llamada**:

1. **Parámetros de llamada**: El procedimiento recibe argumentos de entrada
2. **Llamada (CALL)**: 
   - Guarda la dirección de retorno (PC actual) en la pila
   - Salta a la dirección del procedimiento
3. **Ejecución**: El procedimiento ejecuta su código
4. **Retorno (RET)**:
   - Recupera la dirección de retorno de la pila
   - Salta de vuelta al punto siguiente de la llamada
5. **Resultado de retorno**: Si aplica, devuelve un valor

**Procedimientos anidados**:

```
Procedimiento A
  llama a Procedimiento B
  ...
Procedimiento B
  llama a Procedimiento C
  ...
```

Cuando un procedimiento llama a otro, la dirección de retorno de la primera llamada queda en la pila hasta que el segundo procedimiento retorna. Esto se resuelve con una pila LIFO.

**Ejemplo simplificado de pila de llamadas**:

```
main() {
    A();          // push return_main_1
}                  // cuando A retorna, pop return_main_1

A() {
    B();          // push return_A_1
}                  // cuando B retorna, pop return_A_1

B() {
    C();          // push return_B_1
}                  // cuando C retorna, pop return_B_1
```

**Importancia del puntero de pila (SP)**:
- Apunta al tope de la pila
- Se actualiza con cada push/pop
- Permite llamadas anidadas ilimitadas (limitado por el tamaño de la pila)

### 10.9 Diseño del Repertorio de Instrucciones

El diseño del repertorio implica compromisos entre factores como:

**Complejidad del hardware**:
- Más instrucciones complejas → hardware más complejo pero programa más simple
- Menos instrucciones → hardware más simple pero programa más largo (más instrucciones para hacer lo mismo)

**Tamaño del programa**:
- Instrucciones potentes (CISC) generan programas más cortos
- Instrucciones simples (RISC) generan programas más largos pero más rápidos

**Velocidad de ejecución**:
- Instrucciones complejas pueden tardar más ciclos
- Instrucciones simples se ejecutan en pocos ciclos y favorecen el pipeline

**Longitud de instrucción**:
- Instrucciones de longitud fija simplifican el hardware
- Instrucciones de longitud variable permiten mayor densidad

### 10.10 Arquitecturas CISC vs RISC

**CISC (Complex Instruction Set Computer)**:
- Muchas instrucciones, algunas muy complejas
- Instrucciones de longitud variable
- Modos de direccionamiento variados
- Microcódigo para implementar instrucciones
- Ejemplos: x86, x86-64, Motorola 68000, VAX

**RISC (Reduced Instruction Set Computer)**:
- Pocas instrucciones, todas simples
- Instrucciones de longitud fija (32 bits típicamente)
- Pocos modos de direccionamiento (3-5 típicamente)
- Ejecución en un ciclo de reloj
- Optimizado para pipeline
- Ejemplos: ARM, MIPS, RISC-V, SPARC, PowerPC

**Comparación**:

| Característica       | CISC                          | RISC                              |
|---------------------|-------------------------------|-----------------------------------|
| Número instrucciones | Muchas (100-250)              | Pocas (50-150)                    |
| Tamaño instrucción   | Variable                      | Fijo                              |
| Ciclos por instr.   | Variable (1-200)              | Típicamente 1                     |
| Registros           | Pocos (8-16)                  | Muchos (32-128)                   |
| Modos direccion.    | Muchos (12-24)                | Pocos (3-5)                       |
| Microcódigo         | Sí                            | No                                |
| Pipeline            | Difícil                       | Fácil y eficiente                 |

### 10.11 Importancia del Repertorio de Instrucciones

El repertorio de instrucciones es **crítico** porque:

1. **Define la interfaz programador-hardware**: Es lo que el programador (o compilador) ve del procesador
2. **Determina la potencia expresiva**: Programas más cortos, más fáciles de escribir
3. **Establece el rendimiento**: Afecta directamente la velocidad de ejecución
4. **Compatibilidad binaria**: Un cambio en el repertorio rompe programas existentes
5. **Base para el sistema operativo**: Las llamadas al sistema se implementan como instrucciones especiales (syscalls)

> *"El repertorio de instrucciones es el límite entre lo que el hardware hace y lo que el software debe implementar. Una buena ISA combina potencia expresiva con eficiencia de implementación."* — Hennessy & Patterson, Arquitectura de Computadores

### 10.12 Relación con Otros Conceptos

El repertorio de instrucciones se relaciona con varios conceptos del curso:

- **Ciclo de instrucción**: Cada instrucción del repertorio se ejecuta siguiendo el ciclo Fetch-Decode-Execute
- **Modos de direccionamiento**: Definen cómo se obtienen los operandos especificados en las instrucciones
- **Unidad de control**: Implementa el secuenciamiento de las microoperaciones que ejecutan cada instrucción
- **Arquitectura Von Neumann**: Las instrucciones del repertorio se almacenan en la misma memoria que los datos
- **Formato de instrucción**: Determina cómo se codifican las instrucciones en binario

Sin un repertorio bien definido, ninguna de las otras características del procesador puede operar correctamente.

---

## 11. MICROOPERACIONES Y LENGUAJE DE TRANSFERENCIA DE REGISTROS (RTL)

### 11.1 Definición de Microoperación

> *"Una microoperación es una operación elemental realizada sobre la información almacenada en uno o más registros durante un único pulso de reloj."* — Morris Mano, Arquitectura de Computadoras

Una **microoperación** es la operación más básica que puede realizar un computador. Es una transferencia elemental de datos entre registros, o una operación lógica/aritmética elemental sobre el contenido de un registro. Cada instrucción de máquina se descompone en una secuencia de microoperaciones que la CPU ejecuta para completar la instrucción.

**Características de las microoperaciones**:
- Son atómicas desde el punto de vista del hardware
- Se ejecutan en un único ciclo de reloj (o unos pocos ciclos)
- Operan sobre datos almacenados en registros
- Son controladas por la Unidad de Control mediante señales binarias

### 11.2 Clasificación de las Microoperaciones

Las microoperaciones se clasifican en cuatro grandes grupos:

**1. Microoperaciones de transferencia entre registros**:
- Mueven datos entre registros sin modificar su contenido
- Formato general: `R2 ← R1` (transferir contenido de R1 a R2)
- Es la forma más simple de transferencia

**2. Microoperaciones aritméticas**:
- ADD, SUB, MUL, DIV
- Incremento (INC) y decremento (DEC)
- Operan sobre el contenido de los registros

**3. Microoperaciones lógicas**:
- AND, OR, XOR, NOT
- Complemento a 1, complemento a 2
- Desplazamientos (SHL, SHR) y rotaciones (ROR, ROL)

**4. Microoperaciones de desplazamiento**:
- SHL (Shift Left): equivale a multiplicar por 2
- SHR (Shift Right): equivale a dividir por 2
- Rotaciones circulares y aritméticas

### 11.3 Notación RTL (Register Transfer Language)

> *"El Lenguaje de Transferencia de Registros (RTL) es una notación formal que describe las microoperaciones y las transferencias entre registros de manera precisa y compacta."* — Mano

El **RTL** es una simbología estandarizada para describir el funcionamiento interno del computador. Cada microoperación se expresa mediante una expresión con un formato específico.

**Formato básico**:
```
R_destino ← f(R_fuente1, R_fuente2, ..., R_fuenteN)
```

Donde:
- `R_destino`: registro que recibe el resultado
- `f`: función o microoperación a aplicar (AND, OR, ADD, etc.)
- `R_fuenteX`: registros que proporcionan los operandos

**Símbolos comunes en RTL**:

| Símbolo | Descripción                              |
|---------|------------------------------------------|
| ←       | Transferencia (el destino recibe el valor) |
| +       | Adición                                  |
| −       | Sustracción                              |
| ∧       | AND lógica                               |
| ∨       | OR lógica                                |
| ⊕       | XOR lógica                               |
| ¯        | NOT (complemento)                        |
| shr     | Desplazamiento a la derecha             |
| shl     | Desplazamiento a la izquierda            |

### 11.4 Ejemplos de Microoperaciones

**Transferencia simple**:
```
R2 ← R1                [el contenido de R1 se transfiere a R2]
```

**Suma**:
```
R3 ← R1 + R2           [suma R1 y R2, guarda en R3]
```

**AND lógico**:
```
R4 ← R1 ∧ R2           [AND bit a bit entre R1 y R2, resultado en R4]
```

**Composición con condición**:
```
Si (P = 1): R2 ← R1    [solo si P es 1, transferir R1 a R2]
```

**Microoperaciones múltiples simultáneas**:
```
R1 ← R2
R3 ← R4 + R5
PC ← PC + 1
```

### 11.5 Sistemas de Transferencia entre Registros

Un **sistema de transferencia entre registros** es un conjunto de registros y las microoperaciones que actúan sobre ellos. Se describe mediante:

1. **Conjunto de registros**: R1, R2, ..., Rn
2. **Funciones de transferencia**: descripción de cada microoperación
3. **Condiciones de control**: cuándo se ejecuta cada microoperación
4. **Señales de control**: que la UC genera para activar las transferencias

**Ejemplo de declaración RTL de un sistema**:

```
Si (K1 = 1): R2 ← R1
Si (K2 = 1): R3 ← R1 + R2
Si (K3 = 1 ∧ T1 = 1): R0 ← R1 ⊕ R2
```

Las señales K1, K2, K3 son señales de control generadas por la UC. T1 es una señal de temporización.

### 11.6 Implementación de Microoperaciones

Las microoperaciones se implementan usando:

**1. Buses compartidos**:
- Permiten transferir datos entre múltiples registros usando un único conjunto de líneas
- Se usan multiplexores para seleccionar qué registro alimenta el bus
- Los registros destino se habilitan con señales de control individuales

**2. Lógica de desplazamiento**:
- Circuitos combinacionales que desplazan bits a izquierda o derecha
- Permiten implementar SHL, SHR, rotaciones

**3. ALU**:
- Implementa las microoperaciones aritméticas y lógicas
- Selecciona la operación mediante señales de control (S2, S1, S0)
- Produce flags como Z (cero), N (negativo), C (acarreo), V (overflow)

### 11.7 Ciclo de Fetch como Secuencia de Microoperaciones

El ciclo de fetch (búsqueda de instrucción) puede expresarse completamente en RTL:

```
t0: MAR ← PC                         [cargar dirección de la instrucción]
t1: MBR ← Memoria[MAR]; PC ← PC + 1  [leer instrucción, incrementar PC]
t2: IR ← MBR[opcode]                 [cargar opcode en registro de instrucción]
```

Donde:
- `t0, t1, t2` son los instantes de tiempo (pulsos de reloj)
- `Memoria[MAR]` indica lectura del contenido de memoria en la dirección MAR
- `MBR[opcode]` selecciona el campo opcode del registro MBR

### 11.8 Ejecución de una Instrucción Completa

**Instrucción: ADD X (sumar contenido de X al acumulador)**

Esta instrucción se ejecuta con la siguiente secuencia de microoperaciones:

```
t0: MAR ← IR[address]                [cargar dirección del operando]
t1: MBR ← Memoria[MAR]               [leer operando de memoria]
t2: AC ← AC + MBR                    [sumar operando al acumulador]
```

**Instrucción: STORE X (guardar AC en posición X)**

```
t0: MAR ← IR[address]                [cargar dirección destino]
t1: MBR ← AC                         [transferir acumulador al buffer]
t2: Memoria[MAR] ← MBR               [escribir en memoria]
```

### 11.9 Microoperaciones Condicionales

Las microoperaciones condicionales permiten controlar el flujo de operaciones:

```
Si (Z = 1): R0 ← R1                  [si resultado anterior fue cero]
Si (S = 0): R2 ← R3 + R4             [si el signo es positivo]
Si (C = 1 ∧ Z = 0): PC ← PC + SALTO [salto si hay acarreo y no es cero]
```

Las señales Z, S, C son los flags del registro de estado (PSW/FLAGS).

### 11.10 Importancia Teórica de las Microoperaciones y RTL

Las microoperaciones y el RTL son fundamentales porque:

1. **Formalizan la operación del hardware**: Permiten describir con precisión qué hace cada componente
2. **Son la base del diseño de la UC**: La unidad de control implementa microoperaciones usando señales de control
3. **Permiten el diseño sistemático**: A partir de una descripción RTL se puede derivar el hardware necesario
4. **Facilitan el análisis**: Es posible verificar el correcto funcionamiento del procesador
5. **Son independientes de la tecnología**: La misma descripción RTL puede implementarse con distintas tecnologías

> *"El Lenguaje de Transferencia de Registros es la herramienta más importante para describir el funcionamiento interno de un computador a nivel de hardware."* — Mano

### 11.11 Relación con Otros Conceptos del Curso

Las microoperaciones y RTL conectan con:

- **Ciclo de instrucción**: Cada instrucción se descompone en microoperaciones
- **Unidad de Control**: Implementa las microoperaciones generando señales de control
- **ALU**: Ejecuta las microoperaciones aritméticas y lógicas
- **Buses**: Permiten la transferencia entre registros
- **Repertorio de instrucciones**: Las instrucciones se traducen a secuencias de microoperaciones

Sin microoperaciones, no sería posible describir con precisión el funcionamiento del computador.

---

## 12. PIPELINE (SEGMENTACIÓN DE INSTRUCCIONES)

### 12.1 Concepto y Definición

> *"El pipeline es una técnica de implementación que solapa la ejecución de múltiples instrucciones para mejorar el rendimiento del procesador. Es análogo a una línea de ensamblaje industrial donde varios productos se arman en distintas etapas simultáneamente."* — Hennessy & Patterson, Arquitectura de Computadores

El **pipeline** (o segmentación de instrucciones) es una técnica de implementación del procesador en la que múltiples instrucciones se ejecutan simultáneamente, encontrándose en distintas fases de ejecución. Mientras una instrucción está leyendo operandos de memoria, otra puede estar decodificándose, y otra más puede estar ejecutando una operación aritmética.

**Objetivo fundamental**: Aumentar el **throughput** (cantidad de instrucciones completadas por unidad de tiempo), sin reducir el **tiempo de ejecución** de cada instrucción individual.

### 12.2 Etapas Típicas del Pipeline

Un pipeline clásico tiene 5 etapas (RISC clásico):

| Etapa | Nombre                    | Función                                                   |
|-------|---------------------------|-----------------------------------------------------------|
| IF    | Instruction Fetch         | Leer la instrucción desde memoria                        |
| ID    | Instruction Decode        | Decodificar opcode y leer registros                       |
| EX    | Execute                   | Ejecutar operación en ALU o calcular dirección              |
| MEM   | Memory Access             | Acceder a memoria para lectura o escritura de datos        |
| WB    | Write Back                | Escribir el resultado en el registro destino               |

### 12.3 Diagrama Temporal del Pipeline

```
Ciclo:        1    2    3    4    5    6    7    8    9
Instr 1:     IF   ID   EX   MEM  WB
Instr 2:          IF   ID   EX   MEM  WB
Instr 3:               IF   ID   EX   MEM  WB
Instr 4:                    IF   ID   EX   MEM  WB
Instr 5:                         IF   ID   EX   MEM  WB
```

En el ciclo 5 hay **5 instrucciones ejecutándose simultáneamente**, cada una en una etapa diferente. Esto demuestra el paralelismo temporal del pipeline.

### 12.4 Métricas de Rendimiento

**Tiempo de ciclo del pipeline (T_ciclo)**: Tiempo que tarda la etapa más lenta (la que marca el cuello de botella).

**Tiempo de ejecución de una instrucción (latencia)**: Suma de los tiempos de todas las etapas.

**Throughput**: Cantidad de instrucciones completadas por unidad de tiempo. Idealmente, una instrucción por ciclo.

**Speedup del pipeline**: En condiciones ideales, con n etapas:
```
Speedup_ideal = n (número de etapas)
```

**Eficiencia del pipeline**:
```
Eficiencia = Speedup_real / n
```

### 12.5 Limitaciones del Pipeline: Hazards

Los **hazards** (peligros) son situaciones que impiden que el pipeline funcione a su máxima velocidad ideal. Existen tres tipos:

#### A. Hazards Estructurales (Structural Hazards)

> *"Ocurren cuando dos instrucciones necesitan usar el mismo recurso de hardware en el mismo ciclo."* — Stallings

**Causa**: El hardware no tiene suficientes recursos duplicados para soportar todas las combinaciones de instrucciones.

**Ejemplos**:
- Una memoria única que debe ser accedida en la misma etapa por dos instrucciones
- Una ALU que debe ser compartida por instrucciones de distinta naturaleza

**Solución**:
- Duplicar los recursos de hardware (memorias separadas para datos e instrucciones)
- Agregar stalls (ciclos de espera) cuando hay conflicto

#### B. Hazards de Datos (Data Hazards)

> *"Ocurren cuando una instrucción necesita un dato que todavía no ha sido producido por una instrucción anterior."* — Stallings

**Tipos de dependencias de datos**:

**1. RAW (Read After Write) - dependencia verdadera**:
```
ADD R1, R2, R3    ; R1 = R2 + R3
SUB R4, R1, R5    ; R4 = R1 - R5  ← necesita R1 antes de que ADD lo escriba
```

**2. WAR (Write After Read) - anti-dependencia**:
```
SUB R4, R1, R5    ; lee R1
ADD R1, R2, R3    ; escribe R1  ← no debería afectar la lectura anterior
```

**3. WAW (Write After Write) - dependencia de salida**:
```
ADD R1, R2, R3
SUB R1, R4, R5    ; ambos escriben en R1, el orden importa
```

**Soluciones**:
- **Forwarding/Bypassing**: Enviar el resultado directamente de la salida de EX a la entrada de EX de la siguiente instrucción sin esperar a WB
- **Stalls (burbujas)**: Insertar ciclos de espera hasta que el dato esté disponible
- **Reordenamiento de instrucciones** (por el compilador)

#### C. Hazards de Control (Branch Hazards)

> *"Ocurran con instrucciones de salto condicional, donde no se conoce el destino hasta que se ejecuta la instrucción."* — Stallings

**Problema**: Cuando se encuentra un salto condicional, no se sabe si se tomará o no hasta la etapa EX. Sin embargo, el pipeline ya cargó las siguientes instrucciones secuenciales.

**Penalización**: Si el salto se toma, hay que descartar todas las instrucciones que se cargaron incorrectamente.

**Soluciones**:
- **Branch Prediction**: Predecir si el salto se tomará o no
  - Predicción estática: "siempre se toma" o "nunca se toma"
  - Predicción dinámica: usar histórico de saltos
- **Delayed Branch**: Insertar instrucciones útiles después del salto que se ejecutan siempre
- **Speculative Execution**: Ejecutar ambas ramas y descartar la incorrecta

### 12.6 Mejoras al Pipeline

**Pipeline más profundo (superpipeline)**: Más etapas para aumentar la frecuencia de reloj.

**Pipeline superescalar**: Múltiples pipelines paralelos que ejecutan varias instrucciones por ciclo. Ejemplo: Pentium con 2 pipelines.

**Pipeline dinámico** (out-of-order execution): Las instrucciones se ejecutan en el orden en que los operandos están listos, no en el orden del programa.

**Predicción de saltos avanzada**: Algoritmos como el predictor de 2 bits, BTB (Branch Target Buffer), Tournament predictor.

### 12.7 Ejemplo de Pipeline con Hazard de Datos

```
Programa:     ADD R1, R2, R3    ; R1 = R2 + R3
              SUB R4, R1, R5    ; R4 = R1 - R5
              AND R6, R1, R7    ; R6 = R1 AND R7
              OR  R8, R1, R9    ; R8 = R1 OR R9
```

Sin forwarding, hay 2 ciclos de stall entre ADD y SUB. Con forwarding, los stalls desaparecen porque el resultado se envía directamente de EX/ALU a la entrada de EX de SUB.

```
Ciclo:        1    2    3    4    5    6    7    8
ADD:          IF   ID   EX   MEM  WB
SUB:               IF   ID   EX   MEM  WB       (forwarding de EX→EX)
AND:                    IF   ID   EX   MEM  WB   (forwarding)
OR:                         IF   ID   EX   MEM  WB
```

### 12.8 Importancia Teórica del Pipeline

El pipeline es fundamental porque:

1. **Es la técnica más importante para acelerar CPU modernas**: Casi todos los procesadores modernos usan pipeline
2. **Permite aprovechar el paralelismo temporal**: Múltiples instrucciones simultáneas
3. **Es la base para técnicas más avanzadas**: Superescalar, superpipeline, OoO execution
4. **Su análisis requiere herramientas teóricas**: Diagramas de Gantt, dependencias, hazards

> *"Sin el pipeline, los procesadores modernos serían 10-100 veces más lentos. Es la optimización más rentable en la historia del diseño de CPU."* — Hennessy & Patterson

### 12.9 Relación con Otros Conceptos del Curso

El pipeline conecta con:

- **Ciclo de instrucción**: Las etapas del pipeline son sub-etapas del ciclo de instrucción
- **Microoperaciones y RTL**: Cada etapa ejecuta un conjunto de microoperaciones
- **Unidad de Control**: Debe manejar las señales de stall y forwarding
- **Repertorio de instrucciones**: Las instrucciones RISC son ideales para pipeline
- **Diseño del CPU**: Hay tres grandes familias de diseños (single-cycle, multi-cycle, pipeline)

---

## 13. DISEÑO DEL CPU: SINGLE-CYCLE, MULTI-CYCLE Y PIPELINE

### 13.1 Concepto de Diseño del CPU

> *"El diseño del CPU implica decidir cómo implementar la ejecución de instrucciones: cuántas etapas, cuántos ciclos por instrucción, qué hardware se dedica a cada tarea."* — Notas de Clase

El **diseño del CPU** define la microarquitectura del procesador: cómo se ejecutan las instrucciones a nivel de hardware. Existen tres grandes paradigmas de diseño, cada uno con sus compromisos entre rendimiento, área y complejidad.

### 13.2 Diseño Single-Cycle (Monociclo)

**Concepto**: Cada instrucción se ejecuta en un **único ciclo de reloj**. Todas las etapas del ciclo de instrucción (fetch, decode, execute, memory, write-back) se realizan en un solo pulso de reloj.

**Características**:
- El ciclo de reloj se dimensiona para la instrucción más lenta
- Cada instrucción toma exactamente 1 ciclo
- Hardware simple, sin necesidad de control de pipeline

**Diagrama temporal**:
```
Ciclo:        1     2     3     4     5
Instr 1:     [FETCH-DEC-EX-MEM-WB]
Instr 2:            [FETCH-DEC-EX-MEM-WB]
Instr 3:                   [FETCH-DEC-EX-MEM-WB]
```

**CPI (Cycles Per Instruction)**:
```
CPI = 1 (constante para todas las instrucciones)
```

**Ventajas**:
- Diseño simple y fácil de entender
- No requiere control de hazards
- Determinismo temporal (cada instrucción toma exactamente el mismo tiempo)

**Desventajas**:
- El ciclo de reloj está limitado por la instrucción más lenta
- Hardware subutilizado (muchas unidades están inactivas la mayor parte del ciclo)
- Desperdicia tiempo en instrucciones simples

**Ejemplo**: El procesador original MIPS (sin pipeline) usaba este enfoque.

### 13.3 Diseño Multi-Cycle (Multiciclo)

**Concepto**: Cada instrucción se ejecuta en **varios ciclos de reloj**, donde cada ciclo realiza una etapa diferente. La cantidad de ciclos varía según la instrucción.

**Características**:
- Cada instrucción toma entre 3 y 5 ciclos (típicamente)
- El ciclo de reloj puede ser más corto
- Una unidad funcional se reutiliza en distintos ciclos

**Diagrama temporal**:
```
Ciclo:        1     2     3     4     5     6     7     8
Instr 1:     IF    ID    EX    MEM   WB
Instr 2:            IF    ID    EX    MEM
Instr 3:                          IF    ID    EX    WB
```

**CPI promedio**:
```
CPI_promedio = Σ(CPI_i × frecuencia_i)
```

**Ventajas**:
- Ciclo de reloj más corto → frecuencia más alta
- Hardware reutilizado → menos área
- Más eficiente energéticamente

**Desventajas**:
- CPI mayor que 1
- Más complejo el control
- Memoria separada para instrucciones y datos (Arquitectura Harvard)

### 13.4 Diseño con Pipeline

**Concepto**: Como se vio en la sección 12, las instrucciones se solapan en distintas etapas. Es el diseño usado en la práctica actual.

**Características**:
- Múltiples instrucciones ejecutándose simultáneamente
- CPI ideal = 1 (una instrucción completada por ciclo)
- Requiere manejo de hazards

**CPI en condiciones reales**:
```
CPI_real = CPI_ideal + Stalls
CPI_real = 1 + (Stalls_estructurales + Stalls_datos + Stalls_control)
```

**Ventajas**:
- Mayor throughput (instrucciones por unidad de tiempo)
- Mejor uso del hardware
- Frecuencias de reloj altas

**Desventajas**:
- Diseño muy complejo
- Hazards (estructurales, de datos, de control)
- Necesita técnicas avanzadas (forwarding, predicción de saltos)

### 13.5 Comparación entre los Tres Diseños

| Característica                | Single-Cycle      | Multi-Cycle       | Pipeline           |
|-------------------------------|-------------------|-------------------|---------------------|
| CPI                           | 1                 | 3-5 (promedio)    | ~1 (con stalls)    |
| Ciclo de reloj                | Largo (T_max)     | Corto             | Muy corto           |
| Frecuencia                    | Baja              | Media             | Alta                |
| Hardware                      | Duplicado         | Reutilizado       | Pipeline + duplic. |
| Throughput                    | Bajo              | Medio             | Alto                |
| Latencia por instrucción      | T_max             | n × T_ciclo       | n × T_ciclo         |
| Complejidad de control        | Baja              | Media             | Alta                |
| Uso del hardware              | Ineficiente       | Eficiente         | Muy eficiente       |
| Ejemplo típico                | MIPS clásico      | ARM7              | Intel Core, AMD Ryzen |

### 13.6 Ciclo de Reloj en Cada Diseño

Asumiendo una instrucción LOAD (la más lenta: IF + ID + EX + MEM + WB):

- **Single-cycle**: T_clk = T_IF + T_ID + T_EX + T_MEM + T_WB
- **Multi-cycle**: T_clk = max(T_IF, T_ID, T_EX, T_MEM, T_WB) (la etapa más lenta)
- **Pipeline**: T_clk = max(T_IF, T_ID, T_EX, T_MEM, T_WB) (igual que multi-cycle)

Aunque el T_clk es igual en multi-cycle y pipeline, el throughput es muy diferente.

### 13.7 Comparación Cuantitativa

Para ejecutar 1000 instrucciones:

**Single-Cycle**:
- Tiempo total = 1000 × T_max
- Si T_max = 5 ns, tiempo = 5000 ns

**Multi-Cycle** (asumiendo CPI promedio = 4):
- Tiempo total = 1000 × 4 × T_ciclo
- Si T_ciclo = 1 ns, tiempo = 4000 ns (más rápido)

**Pipeline** (asumiendo CPI promedio = 1.2):
- Tiempo total = 1000 × 1.2 × T_ciclo
- Si T_ciclo = 1 ns, tiempo = 1200 ns (mucho más rápido)

### 13.8 Factores de Decisión en el Diseño

Al elegir entre los tres diseños, se consideran:

**Rendimiento requerido**:
- ¿Necesito máximo throughput? → Pipeline
- ¿Necesito latencia mínima por instrucción? → Multi-cycle

**Restricciones de hardware**:
- ¿Tengo presupuesto para más transistores? → Pipeline
- ¿Estoy limitado en área? → Multi-cycle

**Tipo de aplicación**:
- Cargas con muchas instrucciones simples → Pipeline
- Cargas con instrucciones complejas → Multi-cycle

**Facilidad de diseño**:
- ¿Equipo pequeño? → Single-cycle (más simple)
- ¿Equipo grande con experiencia? → Pipeline

### 13.9 Evolución Histórica del Diseño de CPU

| Época               | Diseño predominante     | Ejemplo                       |
|---------------------|-------------------------|-------------------------------|
| 1970-1980           | Single-cycle            | MIPS original                  |
| 1980-1990           | Multi-cycle             | ARM7, Intel 8086               |
| 1990-2000           | Pipeline simple         | Intel Pentium                  |
| 2000-2010           | Superescalar + OoO      | Intel Core 2, AMD Athlon 64    |
| 2010-presente       | Many-core + SMT + AVX   | Intel Core i7, AMD Ryzen        |

### 13.10 Diseño Práctico: CPU Moderno

Un CPU moderno combina múltiples técnicas:

- **Pipeline profundo** (14-20 etapas)
- **Múltiples pipelines paralelos** (superescalar de 4-6 vías)
- **Ejecución fuera de orden** (OoO)
- **Predicción de saltos** sofisticada
- **Renombre de registros**
- **Caché multinivel** (L1, L2, L3)
- **Hyperthreading/SMT** (ejecutar dos hilos en el mismo núcleo)
- **Vectorización** (SIMD con instrucciones como AVX)

### 13.11 Importancia Teórica

El diseño del CPU es fundamental porque:

1. **Define el rendimiento del procesador**: Cada paradigma tiene su perfil de rendimiento
2. **Influye en el costo y consumo**: Single-cycle simple pero lento, pipeline complejo pero rápido
3. **Determina las técnicas soportadas**: Pipeline habilita superescalar, OoO, etc.
4. **Es la base para el diseño moderno**: Todo CPU actual usa alguna variante de pipeline

> *"La elección del paradigma de diseño es la decisión más importante en arquitectura de computadores. Determina décadas de evolución posterior."* — Hennessy & Patterson

### 13.12 Relación con Otros Conceptos del Curso

El diseño del CPU conecta con:

- **Pipeline**: Es uno de los tres paradigmas principales
- **Microoperaciones y RTL**: Permiten especificar las operaciones de cada diseño
- **Ciclo de instrucción**: Cada paradigma lo implementa de manera diferente
- **Unidad de Control**: Mucho más compleja en pipeline (maneja stalls, forwarding, etc.)
- **Repertorio de instrucciones**: RISC favorece pipeline, CISC favorece multi-cycle

Sin entender los tres paradigmas de diseño, no se puede comprender por qué los procesadores modernos son como son.

---
