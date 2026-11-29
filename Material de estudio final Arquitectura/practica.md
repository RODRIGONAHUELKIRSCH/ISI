## 2. MAPAS DE KARNAUGH

### 2.1 Definición y Propósito

> *"Un mapa de Karnaugh (también conocido como tabla de Karnaugh o diagrama de Veitch) es un diagrama utilizado para la simplificación de funciones algebraicas en forma canónica."* — Material de Clase

El mapa de Karnaugh consiste en una representación bidimensional de la función que se quiere simplificar. Si la función viene expresada como tabla de verdad, el mapa de Karnaugh puede verse como una forma alternativa de representación 2D que facilita la simplificación visual.

Puesto que la tabla de verdad de una función de n variables posee 2ⁿ filas, la tabla de Karnaugh correspondiente debe poseer también 2ⁿ celdas. La construcción pasa por codificar cada celda en código binario reflejado (código Gray) de manera que celdas adyacentes tengan un código que difiere en un solo dígito.

### 2.2 Construcción del Mapa de Karnaugh

La clave del mapa de Karnaugh es el uso del código Gray, donde dos celdas adyacentes difieren en exactamente un bit. Esto permite simplificar funciones agrupando celdas adyacentes.

**Para funciones de 2 variables (4 celdas)**:
- Las cabeceras de columnas representan variable A (0, 1)
- Las cabeceras de filas representan variable B (0, 1) en código Gray

**Para funciones de 3 variables (8 celdas)**:
- Las cabeceras de columnas representan variables AB (00, 01, 11, 10) en código Gray
- Las cabeceras de filas representan variable C (0, 1)

**Para funciones de 4 variables (16 celdas)**:
- Las cabeceras de columnas representan AB (00, 01, 11, 10)
- Las cabeceras de filas representan CD (00, 01, 11, 10)

### 2.3 Reglas para la Simplificación mediante Mapas de Karnaugh

> *"Cada grupo generará un minitérmino en la función mínima resultante. Ese término estará formado por aquellos literales comunes dentro del grupo correspondiente."* — Material de Clase

**Reglas fundamentales para formar grupos de celdas con valor '1'**:

1. **Un grupo está formado por un número variable de celdas con valor '1'**

2. **El número de celdas con valor '1' dentro de un grupo debe ser potencia de dos**: 1, 2, 4, 8, 16 celdas

3. **La tabla se debe considerar como TOROIDAL**: los extremos de la tabla son adyacentes entre sí
    - El extremo derecho es adyacente al izquierdo
    - El inferior es adyacente al superior
    - Las cuatro esquinas también son adyacentes entre sí

4. **Todas las celdas con valor '1' deben pertenecer al menos a un grupo**

5. **Una celda con valor '1' puede pertenecer a varios grupos distintos** (esto es bueno, permite mayor simplificación)

6. **El número de grupos debe ser mínimo** (aunque cada grupo debe ser lo más grande posible)

7. **Cuanto mayor sea el tamaño del grupo, mayor será la simplificación** (menos literales por término)

8. **Los literales que cambian dentro del grupo se eliminan**; los que permanecen son los literales del término simplificado

### 2.4 Ejemplo Completo de Simplificación SOP (Suma de Productos)

**Función dada por tabla de verdad con 3 variables**:

| a | b | c | y |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 |

**Paso 1**: Construir el mapa de Karnaugh con 8 celdas (2³ variables)
- Agrupar variables A y B en columnas (código Gray)
- Variable C en filas

**Paso 2**: Marcar las celdas con '1' según la tabla de verdad
- Celdas con '1': 1, 2, 3, 5, 6, 7

**Paso 3**: Agrupar los unos siguiendo las reglas
- Es posible hacer un grupo de 4 unos (potencia de 2)
- El '1' que queda puede agruparse con la celda de valor '1' de la fila inferior

**Paso 4**: Identificar los literales comunes en cada grupo
- Grupo rojo: Todos tienen c=1, mientras que a y b aparecen con distinto signo (0 y 1) → término **c**
- Grupo azul: a=0, b=1, c aparece con valores 0 y 1 → término **a'·b**

**Resultado**: F = c + a'·b

### 2.5 Ejemplo de Simplificación POS (Producto de Sumas)

> *"La simplificación de una función en forma canónica POS es dual con respecto a la metodología vista para una forma canónica SOP."* — Material de Clase

**Metodología**:
1. Cada fila de ceros de la tabla de verdad produce un maxitérmino
2. Agrupar las celdas con valor '0' en la tabla de Karnaugh
3. Cada grupo de ceros produce un maxitérmino con literales con signo opuesto a los de la codificación Gray

**Ejemplo**: Agrupando ceros en el mapa de Karnaugh:
- Grupo violeta: y = (c+b) — porque c siempre aparece negado (consideramos el literal con el signo cambiado), b también aparece siempre negado
- Grupo verde: y = (c+a') — porque a cambia de signo (se elimina)

**Función mínima CNF**: y = (c+b) · (c+a')

### 2.6 Simplificación por Álgebra vs Mapa de Karnaugh

**Por Álgebra - Ejemplo del control de alarma contra incendios**:

**Problema**: Diseñar el circuito de control para una alarma con:
- Interruptor manual (A): siempre dispara la alarma cuando está activado
- Sensor de humo (B) y sensor de temperatura (C): disparan solo si ambos están accionados

**Tabla de verdad**:

| A (Manual) | B (Humo) | C (Temp) | F (Alarma) |
|------------|----------|----------|------------|
| 0          | 0        | 0        | 0          |
| 0          | 0        | 1        | 0          |
| 0          | 1        | 0        | 0          |
| 0          | 1        | 1        | 1          |
| 1          | 0        | 0        | 1          |
| 1          | 0        | 1        | 1          |
| 1          | 1        | 0        | 1          |
| 1          | 1        | 1        | 1          |

**Simplificación por Álgebra**:
```
F = A'BC + AB'C' + AB'C + ABC' + ABC
F = A'BC + AB'(C'+C) + AB(C'+C)     (saco factor común)
F = A'BC + AB'(1) + AB(1)            (porque C'+C = 1)
F = A'BC + AB' + AB                   (Factor Común)
F = A'BC + A(B' + B)                 (saco factor común A)
F = A'BC + A(1)                      (porque B'+B = 1)
F = A'BC + A                          (por absorción: A + A'BC = A + BC)
```

**Resultado**: F = A + BC

### 2.7 Celdas Don't Care (No Importa)

> *"Puede darse el caso de que la función contenga alguna interpretación 'x' que no sea posible. A las celdas correspondientes se les asigna un valor 'x'. Dichas celdas no tienen por qué pertenecer a ningún grupo, pero pueden emplearse para agrandar grupos ya existentes."* — Material de Clase

Las celdas "don't care" pueden ayudar a simplificar aún más la función, usándose para agrupar cuando conviene y ignorarse cuando no.

---

## 3. CIRCUITOS COMBINACIONALES MSI

### 3.1 Definición y Características Fundamentales

> *"Circuito Combinacional: circuito lógico en el cual el valor de las salidas depende exclusivamente de los valores lógicos presentes en las entradas. Un cambio en una entrada siempre produce el mismo cambio en la salida."* — Material de Clase

**Diferencia fundamental con circuitos secuenciales**:
- **Combinacional**: La salida depende SOLO de las entradas actuales (no tiene memoria)
- **Secuencial**: La salida depende de las entradas Y del estado previo (tiene memoria)

### 3.2 Codificadores

Un codificador es un circuito combinacional que convierte información de un formato a otro.

**Funcionamiento**:
- Recibe m entradas de las cuales solo una está activa
- Genera en sus n salidas el valor binario correspondiente a la entrada activa
- Generalmente m = 2^n (para n líneas de salida)

**Ejemplo práctico - Codificador de teclado**:
- Cada tecla del teclado tiene un código único
- El codificador convierte la señal de la tecla presionada en código binario (como ASCII)
- Si se presiona la tecla 'A', el codificador genera el código 01000001

### 3.3 Decodificadores

Un decodificador recibe n líneas conteniendo un código binario y activa en sus m (= 2^n) salidas solo la correspondiente al valor presente en la entrada.

**Ejemplo - Decodificador de 2 a 4 líneas**:
| Entradas (A₁A₀) | Salidas activadas |
|------------------|------------------|
| 00 | D₀ = 1, D₁ = D₂ = D₃ = 0 |
| 01 | D₁ = 1, D₀ = D₂ = D₃ = 0 |
| 10 | D₂ = 1, D₀ = D₁ = D₃ = 0 |
| 11 | D₃ = 1, D₀ = D₁ = D₂ = 0 |

**Aplicaciones comunes**:
- Selección de celdas de memoria según dirección
- Display de 7 segmentos (convierte binario a visualización de dígitos)
- Demultiplexación de señales

**Decodificador con entrada de habilitación**: Si la entrada de habilitación H está inactiva, ninguna salida se activa independientemente de las entradas.

### 3.4 Multiplexores (MUX)

> *"El multiplexor es un circuito que selecciona el valor lógico de una de sus n entradas y lo presenta en su única salida, de acuerdo al valor presente en sus entradas de selección."* — Material de Clase

**Ejemplo - Multiplexor de 4 a 1**:

| S₁ | S₀ | Salida Y |
|----|----|----------|
| 0  | 0  | I₀       |
| 0  | 1  | I₁       |
| 1  | 0  | I₂       |
| 1  | 1  | I₃       |

**Aplicaciones**:
- Selección de datos: En una ALU, seleccionar qué operación ejecutar
- Telecomunicaciones: Combinar varias llamadas en una sola línea
- Implementación de funciones booleanas (usando las entradas de datos como vars)

### 3.5 Demultiplexores (DEMUX)

Realiza la función inversa del multiplexor: presenta el valor lógico presente en su única entrada en una de sus n salidas, según las entradas de selección.

**Ejemplo - Demultiplexor de 1 a 4**:
- Entrada de datos: D
- Entradas de selección: S₁, S₀
- 4 salidas: Y₀, Y₁, Y₂, Y₃

### 3.6 Implementación de Funciones Booleanas con Decodificadores

Un decodificador puede verse como un "generador de minitérminos" porque cada salida corresponde a un minitérmino.

**Ejemplo**: F(A,B,C) = Σ m(3,5,6,7) = A'BC + AB'C + ABC' + ABC

Usando un decodificador de 3 a 8 líneas, las salidas 3, 5, 6 y 7 se llevan a una compuerta OR para obtener F.

### 3.7 Sumadores

**Semi-sumador (Half-Adder)**:
Suma dos bits individuales sin considerar acarreo previo.

| A | B | S (Suma) | C (Acarreo) |
|---|---|----------|-------------|
| 0 | 0 | 0        | 0           |
| 0 | 1 | 1        | 0           |
| 1 | 0 | 1        | 0           |
| 1 | 1 | 0        | 1           |

- S = A ⊕ B (bit de suma)
- C = A · B (bit de acarreo)

**Sumador completo (Full-Adder)**:
Suma dos bits más un acarreo de entrada.

| A | B | Cin | S | Cout |
|---|---|-----|---|------|
| 0 | 0 | 0   | 0 | 0    |
| 0 | 0 | 1   | 1 | 0    |
| 0 | 1 | 0   | 1 | 0    |
| 0 | 1 | 1   | 0 | 1    |
| 1 | 0 | 0   | 1 | 0    |
| 1 | 0 | 1   | 0 | 1    |
| 1 | 1 | 0   | 0 | 1    |
| 1 | 1 | 1   | 1 | 1    |

- S = A ⊕ B ⊕ Cin
- Cout = (A·B) + (A·Cin) + (B·Cin)

**Conexión en cascada**: Para sumar números de n bits, se conectan n sumadores completos en cascada, donde el acarreo de salida de cada etapa se conecta al acarreo de entrada de la siguiente etapa.

### 3.8 Sustractores

**Resta binaria y Complemento a 2**:

**Complemento a la base (Complemento a 2 para binario)**:
- C₂(N) = 2ⁿ - N

**Resta mediante complemento a 2**:
A - B = A + C₂(B), descartando el acarreo final si existe.

**Ejemplo numérico detallado**:
- Deseamos calcular: 1000₂ - 0101₂
- Paso 1: Complemento a 2 de 0101
    - Complemento a 1: 1010
    - Sumar 1: 1010 + 1 = 1011
- Paso 2: Sumar 1000 + 1011 = 1 0011
- Paso 3: Descartando el acarreo de overflow (1): resultado = 0011₂ = 3₁₀
- Verificación: 8 - 5 = 3 ✓

### 3.9 Representación de Números con Signo

**Signo-magnitud**:
- Primer bit: bit de signo (0=positivo, 1=negativo)
- Restantes bits: magnitud
- Problema: dos representaciones del cero (0000 y 1000)

**Complemento a 1**:
- Los números negativos se representan complementando todos los bits
- También tiene dos representaciones del cero (0000 y 1111)

**Complemento a 2** (más utilizado en sistemas reales):
- Los números negativos se representan como complemento a 2 del valor positivo
- Solo una representación del cero
- El bit más significativo indica el signo
- Rango para n bits: -2^(n-1) a 2^(n-1) - 1

### 3.10 Desbordamiento (Overflow)

> *"La ocurrencia de estas situaciones [desbordamiento] deben ser señalizadas, a fin de que puedan ser corregidas por otros circuitos o por el software."* — Material de Clase

El desbordamiento ocurre cuando el resultado de una operación aritmética excede el rango representable.

**Detección de overflow en complemento a 2**:
- Overflow = 1 cuando los bits de acarreo de entrada y salida del bit de signo son distintos
- Overflow = Cn ⊕ Cn-1 (XOR de los últimos dos acarreos)

**Ejemplo de overflow**:
- Sumar 127 + 1 en representación de 8 bits: 01111111 + 00000001 = 10000000
- El resultado (10000000) representa -128 en complemento a 2, no 128
- Esto es overflow porque el resultado debería ser +128 pero no es representable

### 3.11 Banderas (Flags) en Aritmética

Los circuitos aritméticos generan señales de estado que indican condiciones del resultado:

| Bandera | Nombre   | Se activa (pone en 1) cuando                      |
|---------|----------|---------------------------------------------------|
| C       | Carry    | Hay acarreo de salida (en operaciones sin signo)  |
| S       | Sign     | El resultado es negativo (bit de signo = 1)       |
| Z       | Zero     | El resultado es cero (todas las bits son 0)       |
| V       | Overflow | Ocurrió desbordamiento (en operaciones con signo) |

### 3.12 Unidad Aritmético-Lógica (ALU)

La ALU es el circuito combinacional que realiza operaciones aritméticas y lógicas. Recibe dos operandos A y B, y según las entradas de selección, realiza la operación correspondiente.

**Operaciones típicas de una ALU**:

| S₂ | S₁ | S₀ | Operación   | Descripción                           |
|----|----|----|-------------|---------------------------------------|
| 0  | 0  | 0  | F = A       | Passthrough A                         |
| 0  | 0  | 1  | F = A + B   | Suma                                  |
| 0  | 1  | 0  | F = A - B   | Resta                                 |
| 0  | 1  | 1  | F = A AND B | AND lógico                            |
| 1  | 0  | 0  | F = A OR B  | OR lógico                             |
| 1  | 0  | 1  | F = A XOR B | XOR lógico                            |
| 1  | 1  | 0  | F = NOT A   | Complemento                           |
| 1  | 1  | 1  | F = A * B   | Multiplicación (si está implementada) |

---

## 4. CIRCUITOS SECUENCIALES

### 4.1 Definición y Características Fundamentales

> *"Circuito Secuencial: circuito lógico en el cual el valor de las salidas depende no solo de los valores lógicos presentes en las entradas, sino también de la secuencia temporal previa de esos valores en esas entradas. Un cambio en la entrada no siempre produce el mismo cambio en la salida."* — Material de Clase

**Diferencia fundamental**:
Los circuitos secuenciales tienen **memoria**, pueden "recordar" estados previos, mientras que los circuitos combinacionales no.

### 4.2 Biestables (Flip-Flops)

El biestable es el elemento básico de memoria en circuitos secuenciales.

**Biestable SR (Set-Reset)**:

La ecuación característica es: Q(t+1) = S + R'·Q(t)

| S | R | Q(t+1)    | Descripción              |
|---|---|-----------|--------------------------|
| 0 | 0 | Q(t)      | Mantiene estado anterior |
| 0 | 1 | 0         | RESET - pone Q a 0       |
| 1 | 0 | 1         | SET - pone Q a 1         |
| 1 | 1 | Prohibido | Estado no permitido      |

> *"La ecuación anterior presenta un problema: si S = 1 y Q = 0 → Q = 1, lo que no es posible. La diferencia entre t y t+1 es, en la práctica, el retardo introducido por las características físicas de las compuertas."* — Material de Clase

**Biestable J-K** (soluciona el problema del R-S):

La ecuación característica: Q(t+1) = J·Q(t)' + K'·Q(t)

| J | K | Q(t+1) | Descripción            |
|---|---|--------|------------------------|
| 0 | 0 | Q(t)   | Mantiene estado        |
| 0 | 1 | 0      | RESET                  |
| 1 | 0 | 1      | SET                    |
| 1 | 1 | Q(t)'  | Toggle - complementa Q |

**Biestable D (Data)**:

Q(t+1) = D

La salida copia la entrada D en cada transición de reloj. Es el más simple y usado para almacenar un bit.

| D | Q(t+1) |
|---|--------|
| 0 | 0      |
| 1 | 1      |

**Biestable T (Toggle)**:

La ecuación característica: Q(t+1) = T·Q(t)' + T'·Q(t)

| T | Q(t+1) | Descripción            |
|---|--------|------------------------|
| 0 | Q(t)   | Mantiene estado        |
| 1 | Q(t)'  | Toggle - complementa Q |

Útil para contadores.

### 4.3 Biestables Síncronos y Maestro-Esclavo

> *"Para establecer un sincronismo entre los biestables de un circuito, se les conecta una señal de reloj común. Los cambios se producen cuando Ck = 1."* — Material de Clase

Para evitar que biestables conectados en cadena evolucionen al mismo tiempo, se acoplan dos biestables con los clocks invertidos, configuración denominada **maestro-esclavo**:
- El maestro cambia en un flanco del reloj
- El esclavo cambia en el flanco opuesto
- Esto asegura que los cambios ocurran en secuencia controlada

### 4.4 Tablas de Excitación de Biestables

**Tabla de excitación del biestable D**:

| Q(t) | Q(t+1) | D |
|------|--------|---|
| 0    | 0      | 0 |
| 0    | 1      | 1 |
| 1    | 0      | 0 |
| 1    | 1      | 1 |

**Tabla de excitación del biestable JK**:

| Q(t) | Q(t+1) | J | K |
|------|--------|---|---|
| 0    | 0      | 0 | X |
| 0    | 1      | 1 | X |
| 1    | 0      | X | 1 |
| 1    | 1      | X | 0 |

(X = don't care)

### 4.5 Registros

Un registro es un conjunto de biestables que almacena una palabra binaria de n bits. Todos los biestables comparten la misma señal de reloj.

**Ejemplo - Registro de 4 bits**:
- 4 biestables D conectados al mismo reloj
- Almacena palabras de 4 bits
- Entrada: 4 bits de datos + reloj
- Salida: 4 bits almacenados

**Registro de desplazamiento**:
- Desplaza los bits a izquierda o derecha en cada pulso de reloj
- Aplicaciones: conversión serie/paralelo, operaciones de desplazamiento
- Puede usarse para multiplicar/dividir por 2

### 4.6 Contadores

Un contador es un circuito secuencial que sigue una secuencia binaria predeterminada.

**Contador binario de n bits**:
- Cuenta desde 0 hasta 2ⁿ-1
- Vuelve a 0 después de alcanzar el máximo
- Cada pulso de reloj incrementa el valor en 1

**Contador módulo m**:
- Cuenta desde 0 hasta m-1
- Ejemplo: contador módulo 10 (decadal): 0,1,2,3,4,5,6,7,8,9,0,1,...

**Ejemplo - Contador binario de 3 bits**:
Secuencia: 000 → 001 → 010 → 011 → 100 → 101 → 110 → 111 → 000...

---


## 5. SISTEMAS DE NUMERACIÓN Y CÓDIGOS

### 5.1 Sistemas de Numeración Posicional

Un sistema de numeración posicional representa números usando una base b y dígitos de 0 a b-1. El valor de un número es la suma ponderada de sus dígitos.

**Forma general**: N = Σ(dᵢ × bⁱ) para i desde 0 hasta n-1

**Sistema Binario (Base 2)**:
- Dígitos: 0, 1
- Cada posición representa una potencia de 2
- Ejemplo: 1011₂ = 1×2³ + 0×2² + 1×2¹ + 1×2⁰ = 8 + 0 + 2 + 1 = 11₁₀

**Sistema Octal (Base 8)**:
- Dígitos: 0, 1, 2, 3, 4, 5, 6, 7
- Útil como representación compacta de binario (agrupando de 3 bits)
- Ejemplo: 752₈ = 7×64 + 5×8 + 2 = 448 + 40 + 2 = 490₁₀

**Sistema Hexadecimal (Base 16)**:
- Dígitos: 0-9, A-F (A=10, B=11, C=12, D=13, E=14, F=15)
- Útil como representación compacta de binario (agrupando de 4 bits)
- Ejemplo: 3A₁₆ = 3×16 + 10 = 48 + 10 = 58₁₀

### 5.2 Conversiones entre Sistemas

**Decimal a Binario**: Dividir por 2 sucesivamente, los restos forman el número binario (de derecha a izquierda).

Ejemplo: 13₁₀ → 1101₂
- 13 ÷ 2 = 6 resto 1 ← LSB
- 6 ÷ 2 = 3 resto 0
- 3 ÷ 2 = 1 resto 1
- 1 ÷ 2 = 0 resto 1 ← MSB
- Resultado: 1101₂

**Decimal a Hexadecimal**: Dividir por 16 sucesivamente.

**Binario a Decimal**: Sumar los pesos de las posiciones donde hay 1.

**Binario a Hexadecimal**: Agrupar de 4 bits desde la derecha (completar con ceros a la izquierda si es necesario).

Ejemplo: 1011010₂ = 0101 1010₂ = 5A₁₆

**Hexadecimal a Binario**: Cada dígito hex se expande a 4 bits.

Ejemplo: 3A₁₆ = 0011 1010₂ = 111010₂

**Binario a Octal**: Agrupar de 3 bits.

Ejemplo: 1011010₂ = 001 011 010₂ = 132₈

### 5.3 Aritmética Binaria

**Suma binaria**:
- 0 + 0 = 0
- 0 + 1 = 1
- 1 + 0 = 1
- 1 + 1 = 10 (0 con acarreo de 1)
- 1 + 1 + 1 = 11 (1 con acarreo de 1)

**Resta binaria**:
- 0 - 0 = 0
- 1 - 0 = 1
- 1 - 1 = 0
- 0 - 1 = 1 (con borrow de 1)

**Multiplicación binaria**:
Similar a la decimal, usando AND para cada producto parcial.

Ejemplo: 1011 × 101
```
     1011
   ×  101
   ------
     1011
    0000
   1011
  -------
   110111
```

### 5.4 Códigos Comunes

**BCD (Binary-Coded Decimal)**:
Cada dígito decimal codificado independientemente en 4 bits binarios.

| Decimal | BCD  |
|---------|------|
| 0       | 0000 |
| 1       | 0001 |
| 2       | 0010 |
| 3       | 0011 |
| 4       | 0100 |
| 5       | 0101 |
| 6       | 0110 |
| 7       | 0111 |
| 8       | 1000 |
| 9       | 1001 |

**ASCII (American Standard Code for Information Interchange)**:
- Código de 7 bits para caracteres (0-127)
- Incluye letras mayúsculas/minúsculas, dígitos, signos de puntuación, caracteres de control
- Ejemplo: 'A' = 65₁₀ = 01000001₂
- ASCII extendido usa 8 bits (256 caracteres)

**Código Gray**:
Dos valores consecutivos difieren en exactamente un bit.

Ejemplo para 4 bits: 0000, 0001, 0011, 0010, 0110, 0111, 0101, 0100...

**Aplicación**: Encoders de posición donde errores de transición múltiples son problemáticos.

### 5.5 Código de Hamming

El código de Hamming permite detectar y corregir errores de un solo bit.

**Bits de paridad**: Se insertan en posiciones 1, 2, 4, 8, 16... (posiciones que son potencias de 2)

**Regla de posicionamiento**: El bit de paridad pᵢ verifica los bits en posiciones cuya representación binaria tiene 1 en la posición i.

**Cálculo del número de bits redundantes**:
Sea n el número de bits de información, el número de bits redundantes P se determina por: 2^P ≥ n + P + 1

**Ejemplo para 4 bits de datos**:
- n = 4
- Sea P=2: 2² = 4+2+1 = 7 (no satisface)
- Sea P=3: 2³ = 4+3+1 = 8 (satisface)
- Por tanto se necesitan P=3 bits redundantes

**Ejemplo de codificación**:
Para transmitir el dato 0101 en código Hamming 11:7:
1. Posiciones: 1 2 3 4 5 6 7 8 9 10 11
2. Bits de paridad en posiciones 1, 2, 4, 8
3. Dato en posiciones 3, 5, 6, 7, 9, 10, 11

**Cálculo de bits de paridad**:
- p1 verifica posiciones con bit 1 en LSB (1,3,5,7,9,11): cuenta unos pares → p1=0
- p2 verifica posiciones con bit 2 en LSB (2,3,6,7,10,11): cuenta unos → p2=0
- p3 verifica posiciones con bit 4 en LSB (4,5,6,7): cuenta unos → p3=0

**Detección y corrección de errores**:
- Se recalculan los bits de paridad
- El número binario formado por los errores indica la posición del biterrado

---

## 15. REPRESENTACIÓN NUMÉRICA: PUNTO FIJO Y PUNTO FLOTANTE

### 15.1 Introducción

> *"Los computadores representan los números en formatos binarios de longitud finita. La elección del formato —punto fijo o punto flotante— determina el rango, la precisión y las operaciones posibles."* — Stallings, Organización y Arquitectura de Computadoras

Un computador debe representar números de distintas magnitudes y precisiones usando una cantidad fija de bits. Existen dos grandes familias de representación numérica:

- **Punto fijo (Fixed Point)**: El punto decimal/binario está en una posición fija. Se usa para enteros y números con parte fraccionaria acotada.
- **Punto flotante (Floating Point)**: El punto decimal/binario puede ubicarse en cualquier posición. Se representa como `±mantisa × 2^exponente`. Se usa para números reales con rango muy amplio.

### 15.2 Representación en Punto Fijo

En la representación de **punto fijo**, el punto decimal está implícito en una posición fija dentro de la palabra binaria. Para una palabra de **n bits**, se asignan **k bits** a la parte entera y los restantes **n − k bits** a la parte fraccionaria.

**Ejemplo (n = 8 bits, k = 5 bits para parte entera)**:
```
| parte entera (5 bits) | parte fraccionaria (3 bits) |
|  b4  b3  b2  b1  b0  |  b-1  b-2  b-3           |
|  1   0   1   1   0  |   1    1    0            |
```
Valor = 1·2⁴ + 0·2³ + 1·2² + 1·2¹ + 0·2⁰ + 1·2⁻¹ + 1·2⁻² + 0·2⁻³
= 16 + 0 + 4 + 2 + 0 + 0.5 + 0.25 + 0
= 22.75

**Ventajas**:
- Operaciones aritméticas simples (idénticas a las de enteros)
- Hardware sencillo
- Alta velocidad de cálculo
- Determinismo (resultados exactos en el rango)

**Desventajas**:
- Rango dinámico limitado
- Precisión fija (no apta para cálculos científicos o financieros de gran escala)
- Desbordamiento fácil al operar con magnitudes dispares

### 15.3 Representación de Enteros con Signo en Punto Fijo

Para representar números enteros con signo en punto fijo, se usan tres formatos principales:

**1. Signo-magnitud**:
- El bit más significativo (MSB) es el signo (0=positivo, 1=negativo)
- Los bits restantes almacenan la magnitud en binario puro

Ejemplo (8 bits): `+18` = `0001 0010`, `-18` = `1001 0010`
- Rango: −(2ⁿ⁻¹−1) a +(2ⁿ⁻¹−1)
- Dos representaciones para el cero: +0 = `0000 0000`, −0 = `1000 0000`

**2. Complemento a 1 (Ca1)**:
- Para negar un número, se invierten todos los bits

Ejemplo (8 bits): `+18` = `0001 0010`, `-18` = `1110 1101`
- Rango: −(2ⁿ⁻¹−1) a +(2ⁿ⁻¹−1)
- Dos representaciones para el cero

**3. Complemento a 2 (Ca2)** ⭐ (el más usado):
- Para negar un número: se complementa a 1 y se suma 1
- O bien: se recorre de derecha a izquierda, manteniendo bits hasta el primer 1 inclusive, e invirtiendo el resto

Ejemplo (8 bits): `+18` = `0001 0010`, `-18` = `1110 1110`
- Rango: −2ⁿ⁻¹ a +(2ⁿ⁻¹−1)
- **Una sola representación para el cero** (ventaja importante)
- Misma circuitería para suma y resta (resta = suma del complemento)
- Es el estándar en prácticamente todos los computadores modernos

**Tabla comparativa (8 bits)**:

| Formato            | +18        | -18        | Rango                        | Ceros |
|--------------------|------------|------------|------------------------------|-------|
| Signo-magnitud     | 00010010   | 10010010   | -127 a +127                  | 2     |
| Complemento a 1    | 00010010   | 11101101   | -127 a +127                  | 2     |
| Complemento a 2    | 00010010   | 11101110   | -128 a +127                  | 1     |

### 15.4 Aritmética en Complemento a 2

**Suma en Ca2**:
- Se suman los operandos bit a bit (incluyendo el bit de signo)
- El acarreo que sale del MSB se descarta

Ejemplo (8 bits):
```
   5 = 0000 0101
  +3 = 0000 0011
  -------------
   8 = 0000 1000
```

Ejemplo con signo:
```
  +5 = 0000 0101
  -3 = 1111 1101
  -------------
  +2 = 0000 0010   (acarreo descartado)
```

**Resta en Ca2**:
- A − B = A + (Ca2 de B)

Ejemplo: 5 − 3 = 5 + (−3)
```
   5 = 0000 0101
  -3 = 1111 1101
  -------------
   2 = 0000 0010   (acarreo descartado)
```

**Desbordamiento (Overflow)**:
- Ocurre cuando el resultado no cabe en el número de bits disponibles
- Se detecta cuando se suman dos números con el mismo signo y el resultado tiene signo diferente
- Señalización mediante flag V en el registro de estado

### 15.5 Representación BCD (Binary-Coded Decimal)

> *"BCD es una representación donde cada dígito decimal (0-9) se codifica con 4 bits. Permite cálculos exactos en aplicaciones financieras y comerciales."* — Material de Clase

En **BCD**, cada dígito decimal (0-9) se codifica con 4 bits:
- 0 = 0000, 1 = 0001, ..., 8 = 1000, 9 = 1001
- Las combinaciones 1010 a 1111 son inválidas en BCD puro

**BCD empaquetado (Packed BCD)**:
- 2 dígitos decimales por byte
- Ejemplo: el número `93` se almacena como `1001 0011` (`93H`)
- Se usa en instrucciones de ajuste decimal (DAA en x86)

**BCD desempaquetado (Unpacked BCD)**:
- 1 dígito decimal por byte (4 bits significativos + 4 bits cero)
- Ejemplo: el número `9` se almacena como `0000 1001` (`09H`)

**Ventajas**:
- Representación exacta de números decimales (sin errores de redondeo)
- Útil en aplicaciones financieras, comerciales y de facturación

**Desventajas**:
- Desperdicio de espacio (6 de 16 combinaciones por nibble son inválidas)
- Aritmética más compleja (requiere ajuste después de cada operación)

### 15.6 Representación en Punto Flotante

La representación en **punto flotante** permite representar números reales con un rango muy amplio usando una cantidad fija de bits. Un número en punto flotante se representa como:

```
N = (-1)^s × M × B^E
```

Donde:
- **s**: bit de signo (0=positivo, 1=negativo)
- **M**: mantisa (parte significativa del número)
- **B**: base (generalmente 2 en binario)
- **E**: exponente (potencia a la que se eleva la base)

**Notación científica normalizada**:
- Se ajusta la mantisa para que tenga una sola cifra distinta de cero a la izquierda del punto
- En binario: el primer bit (a la izquierda del punto) debe ser 1
- Esto asegura una representación única para cada número

### 15.7 Estándar IEEE 754

> *"El estándar IEEE 754 define los formatos de representación de punto flotante más utilizados en la actualidad: precisión simple (32 bits) y doble (64 bits)."* — Stallings

El estándar **IEEE 754** es el formato universalmente aceptado para punto flotante:

**Precisión simple (32 bits)**:
```
| signo (1) | exponente (8) | mantisa (23) |
|    s      |      e       |      m      |
```
- Sesgo (bias) del exponente: 127
- Rango aproximado: ±10^±38
- Precisión: ~7 dígitos decimales significativos

**Precisión doble (64 bits)**:
```
| signo (1) | exponente (11) | mantisa (52) |
|    s      |       e        |      m      |
```
- Sesgo del exponente: 1023
- Rango aproximado: ±10^±308
- Precisión: ~15-17 dígitos decimales significativos

**Precisión extendida (80 bits)** — usada internamente en x86:
```
| signo (1) | exponente (15) | mantisa (64) |
```

### 15.8 Formatos Especiales en IEEE 754

El estándar IEEE 754 define varios formatos especiales:

| Exponente | Mantisa   | Valor                          |
|-----------|-----------|--------------------------------|
| 0         | 0         | ±0 (cero con signo)             |
| 0         | ≠ 0       | Números desnormalizados        |
| 1-254     | cualquiera | Números normales (con bias)     |
| 255       | 0         | ±∞ (infinito)                  |
| 255       | ≠ 0       | NaN (Not a Number)             |

**Sesgo (bias)**: El exponente almacenado es el exponente real + bias. Para simple precisión: e_almacenado = e_real + 127. Esto permite representar exponentes negativos sin un bit de signo adicional.

**Números desnormalizados**: Cuando el exponente es 0 y la mantisa es distinta de 0, el número es denormalizado. Esto permite representar números muy cercanos a cero sin perder precisión gradual.

### 15.9 Ejemplo de Representación en IEEE 754 (Simple)

**Convertir 5.75 a IEEE 754 simple precisión**:

1. Convertir a binario: 5.75 = 101.11₂
2. Normalizar: 1.0111 × 2²
3. Componentes:
    - Signo: 0 (positivo)
    - Exponente real: 2; con sesgo: 2 + 127 = 129 = `10000001`
    - Mantisa: `01110000000000000000000` (los 23 bits fraccionarios)
4. Representación final:
```
0 10000001 01110000000000000000000
```
Hexadecimal: `40B80000`

### 15.10 Operaciones en Punto Flotante

**Suma y resta**:
1. Alinear los exponentes (desplazar la mantisa del número con exponente menor)
2. Sumar o restar las mantisas
3. Normalizar el resultado
4. Redondear si es necesario

**Multiplicación**:
1. Sumar los exponentes
2. Multiplicar las mantisas
3. Normalizar el resultado
4. Redondear

**División**:
1. Restar los exponentes
2. Dividir las mantisas
3. Normalizar
4. Redondear

**Problemas típicos**:
- **Cancelación catastrófica**: resta de números casi iguales pierde precisión
- **Overflow/underflow**: resultado fuera del rango representable
- **Errores de redondeo**: operaciones con resultados inexactos
- **No asociatividad**: (a + b) + c ≠ a + (b + c) en general

### 15.11 Comparación entre Punto Fijo y Punto Flotante

| Característica              | Punto Fijo                            | Punto Flotante                         |
|-----------------------------|---------------------------------------|----------------------------------------|
| Hardware                    | Simple, rápido                        | Complejo, más lento                     |
| Rango                       | Limitado                              | Muy amplio                              |
| Precisión                   | Fija, uniforme                        | Variable según el número                |
| Aplicaciones típicas         | Control, DSP, audio, gráficos        | Cálculo científico, simulaciones        |
| Velocidad                   | Muy alta                              | Más lenta (varios ciclos)               |
| Consumo de potencia          | Bajo                                  | Mayor                                  |
| Errores                     | Truncamiento                          | Redondeo                                |
| Estándar                    | No hay formal (depende del sistema)   | IEEE 754 universal                     |

### 15.12 Aplicaciones Prácticas

**Punto fijo se usa en**:
- Microcontroladores y sistemas embebidos
- Procesadores de señales digitales (DSP)
- Sistemas de tiempo real
- Aplicaciones financieras (cuando se requiere exactitud decimal)
- Gráficos y juegos (cálculos de posición)
- Audio digital

**Punto flotante se usa en**:
- Computación científica
- Simulaciones físicas
- Procesamiento de gráficos 3D
- Inteligencia artificial y machine learning
- Aplicaciones financieras (análisis, no transacciones)
- Cálculos de ingeniería

### 15.13 Importancia Teórica

La representación numérica es **crítica** en arquitectura porque:

1. **Determina el rango y precisión** de los cálculos del computador
2. **Afecta directamente el rendimiento** del hardware
3. **Establece los límites de la programación** numérica
4. **Influye en el diseño de la ALU** y de la unidad de punto flotante (FPU)
5. **Define la portabilidad** de los algoritmos numéricos

> *"La elección entre punto fijo y punto flotante es una de las decisiones más importantes en el diseño del procesador. Afecta el costo, la velocidad y la aplicabilidad del sistema."* — Hennessy & Patterson

### 15.14 Relación con Otros Conceptos del Curso

La representación numérica se relaciona con:

- **Sistemas de Numeración**: Las bases binarias, octales y hexadecimales son la base para ambos formatos
- **Complemento a 2**: Forma estándar de representar enteros negativos en punto fijo
- **ALU**: Debe implementar ambas representaciones (con hardware dedicado o con emulación)
- **Repertorio de instrucciones**: Incluye instrucciones específicas como `ADD.F`, `MUL.D`, conversiones, etc.
- **Unidad de Control**: Coordina las operaciones de la ALU y la FPU

Sin un sistema de representación numérica bien definido, ninguna operación aritmética puede realizarse correctamente.

---

## 14. ARITMÉTICA DEL COMPUTADOR: MULTIPLICACIÓN Y DIVISIÓN

### 14.1 Introducción

> *"Las operaciones de multiplicación y división son significativamente más complejas que la suma y la resta. Requieren algoritmos específicos que el hardware debe implementar eficientemente."* — Morris Mano, Arquitectura de Computadoras

Las operaciones de **multiplicación** y **división** son operaciones aritméticas fundamentales que todo computador debe realizar. Sin embargo, son considerablemente más complejas que la suma y la resta porque:
- Generan resultados de longitud doble
- Requieren algoritmos iterativos con múltiples ciclos
- Pueden optimizarse con técnicas como el algoritmo de Booth (multiplicación) y las divisiones con/sin restauración

### 14.2 Multiplicación Binaria Básica

La multiplicación binaria sigue las mismas reglas que la decimal, pero los dígitos son solo 0 y 1:

```
   1011   (multiplicando, 11 decimal)
×   1101   (multiplicador, 13 decimal)
   ----
   1011    (1011 × 1)
  0000     (1011 × 0)
 1011      (1011 × 1)
1011       (1011 × 1)
-------
10001111   (143 decimal)
```

**Características**:
- Cada bit del multiplicador genera un producto parcial
- Los productos parciales se suman con desplazamiento
- Si el bit es 1: se copia el multiplicando
- Si el bit es 0: se coloca un cero

### 14.3 Algoritmo de Multiplicación por Desplazamiento y Suma

El algoritmo más simple implementa la multiplicación como **sumas y desplazamientos sucesivos**:

**Pseudocódigo**:
```
Producto ← 0
Para cada bit del multiplicador (de LSB a MSB):
    Si bit = 1:
        Producto ← Producto + Multiplicando
    Multiplicando ← Multiplicando × 2 (desplazar a la izquierda)
```

**Implementación hardware**:
- Un registro **A** (acumulador) inicialmente en 0
- Un registro **Q** (multiplicador)
- Un registro **M** (multiplicando)
- Un registro **C** (bit carry)
- Un contador **Count**

```
t0: A ← 0; Count ← n
t1: Si Q[0] = 1: A ← A + M
t2: Desplazar A,Q a la derecha (C ← A[n-1]; A ← A << 1; Q ← Q << 1)
t3: Count ← Count - 1; Si Count ≠ 0: ir a t1
t4: Listo (A,Q contiene el producto de 2n bits)
```

### 14.4 Ejemplo Completo de Multiplicación

Multiplicar 1011 (11) por 1101 (13):

| Paso                | C | A     | Q    | M    |
|---------------------|---|-------|------|------|
| Inicial             | 0 | 0000  | 1101 | 1011 |
| t1: Q[0]=1, A←A+M   | 0 | 1011  | 1101 | 1011 |
| t2: Shift der       | 0 | 0101  | 1110 | 1011 |
| t3: Cont=3≠0        | 0 | 0101  | 1110 | 1011 |
| t1: Q[0]=0, no suma | 0 | 0101  | 1110 | 1011 |
| t2: Shift der       | 0 | 0010  | 1111 | 1011 |
| t3: Cont=2≠0        | 0 | 0010  | 1111 | 1011 |
| t1: Q[0]=1, A←A+M   | 0 | 1101  | 1111 | 1011 |
| t2: Shift der       | 1 | 0110  | 1111 | 1011 |
| t3: Cont=1≠0        | 1 | 0110  | 1111 | 1011 |
| t1: Q[0]=1, A←A+M   | 1 | 10001 | 1111 | 1011 |
| t2: Shift der       | 0 | 1000  | 1111 | 1011 |
| t3: Cont=0, FIN     | 0 | 1000  | 1111 | -    |

Resultado: 10001111 (143 decimal) ✓

### 14.5 Algoritmo de Booth (Multiplicación Rápida)

> *"El algoritmo de Booth es una técnica elegante para multiplicar números en complemento a 2, especialmente eficiente cuando hay rachas de 1s o 0s en el multiplicador."* — Stallings

El **algoritmo de Booth** examina pares de bits del multiplicador:

**Reglas**:
- Si el bit actual es 0 y el siguiente es 1: restar el multiplicando
- Si el bit actual es 1 y el siguiente es 0: sumar el multiplicando
- En cualquier otro caso: no hacer nada (solo desplazar)

**Ventajas**:
- Reduce el número de operaciones cuando hay rachas de bits iguales
- Funciona directamente con números en complemento a 2
- Eficiente para multiplicandos con muchos 1s

### 14.6 Algoritmo de Booth - Ejemplo

Multiplicar 7 × 3 usando Booth (números de 5 bits):

- A = 00000, Q = 00011 (3), M = 00111 (7), Q₋₁ = 0
- Iteración 1: Q₀Q₋₁ = 10 → A ← A - M → A = 11001; shift → A = 11100, Q = 10001, Q₋₁ = 1
- Iteración 2: Q₀Q₋₁ = 11 → no op; shift → A = 11110, Q = 01000, Q₋₁ = 1
- Iteración 3: Q₀Q₋₁ = 01 → A ← A + M → A = 00101; shift → A = 00010, Q = 10100, Q₋₁ = 0
- Iteración 4: Q₀Q₋₁ = 00 → no op; shift → A = 00001, Q = 01010, Q₋₁ = 0
- Iteración 5: Q₀Q₋₁ = 00 → no op; shift → A = 00000, Q = 10101, Q₋₁ = 0

Resultado: 0000010101 = 21 ✓

### 14.7 División Binaria

La división es la operación más compleja. Para números sin signo:

**Formato**: Dividendo ÷ Divisor = Cociente con resto

```
     Cociente
    ─────────
Divisor ) Dividendo
         - (Divisor × Bit del cociente)
         ─────────
         Residuo
```

**Desafíos**:
- El cociente puede tener cualquier número de bits
- Se requiere comparar y restar repetidamente
- El signo del resultado depende de los operandos

### 14.8 Algoritmo de División con Restauración

En el algoritmo de **división con restauración**:
- Se examina el dividendo parcial (A, Q combinados)
- Si el dividendo parcial ≥ divisor: se resta el divisor y se pone un 1 en el cociente
- Si el dividendo parcial < divisor: no se resta y se pone un 0 en el cociente
- Si se restó, el resto queda en A; si no, se resta después (restauración)

```
t0: A ← 0; Count ← n
t1: Shift izq A,Q
t2: Si A ≥ M: A ← A - M; Q[0] ← 1
    Sino: Q[0] ← 0
t3: Count ← Count - 1; Si Count ≠ 0: ir a t1
t4: Listo (Q = cociente, A = resto)
```

### 14.9 Algoritmo de División sin Restauración

Más eficiente que la división con restauración. En cada paso:

- Si A y M tienen el mismo signo: A ← A - M
- Si A y M tienen diferente signo: A ← A + M
- El bit de cociente se determina por el signo del resultado

Este algoritmo evita la restauración, siendo más rápido.

### 14.10 Comparación de Algoritmos

| Operación                 | Algoritmo básico                 | Algoritmo optimizado      |
|---------------------------|----------------------------------|---------------------------|
| Multiplicación            | Suma y desplazamiento            | Algoritmo de Booth        |
| División con restauración | Resta iterativa con restauración | División sin restauración |

### 14.11 Aritmética de Punto Flotante

Las operaciones de punto flotante siguen el estándar IEEE 754:

**Suma/Resta de punto flotante**:
1. Alinear los exponentes (desplazar la mantisa del número con exponente menor)
2. Sumar/restar las mantisas
3. Normalizar el resultado
4. Redondear si es necesario
5. Verificar overflow/underflow

**Multiplicación de punto flotante**:
1. Sumar los exponentes
2. Multiplicar las mantisas
3. Normalizar el resultado
4. Aplicar reglas de signo (signo_resultado = signo_A ⊕ signo_B)
5. Redondear

**División de punto flotante**:
1. Restar los exponentes
2. Dividir las mantisas
3. Normalizar
4. Aplicar reglas de signo
5. Redondear

### 14.12 Unidad Aritmética Lógica (ALU) Completa

Una ALU completa incluye:

- **Circuito de suma/resta**: Sumador paralelo con detección de overflow
- **Circuito de comparación**: Detecta mayor, menor, igual
- **Desplazador (shifter)**: Lógico, aritmético, circular
- **Multiplicador**: Booth o array multiplier
- **Divisor**: Con o sin restauración
- **Lógica booleana**: AND, OR, XOR, NOT
- **Generador de flags**: Z (zero), N (negative), C (carry), V (overflow)

### 14.13 Optimizaciones Modernas

Los procesadores modernos usan varias optimizaciones:

- **Carry Look-Ahead Adder (CLA)**: Reduce el retardo del ripple-carry
- **Multiplicador array**: Multiplicación en hardware paralelo (mucho más rápida)
- **Multiplicador combinacional**: Sin usar registros intermedios
- **División por recurrencia**: Algoritmo SRT (Sweeney, Robertson, Tocher)
- **FPU dedicada**: Unidad de Punto Flotante como hardware separado
- **Vectorización**: SIMD (Single Instruction, Multiple Data) para operaciones masivas

### 14.14 Importancia Teórica

La aritmética del computador es fundamental porque:

1. **Es la base de toda computación numérica**: Cualquier cálculo requiere estas operaciones
2. **Determina la velocidad de cómputo**: La multiplicación es ~10x más lenta que la suma sin optimizar
3. **Influye en el diseño del procesador**: Requiere hardware dedicado significativo
4. **Es esencial para aplicaciones científicas**: Simulaciones, gráficos, IA requieren aritmética rápida

> *"El rendimiento de un procesador está fuertemente ligado a la eficiencia de su unidad aritmética. La optimización de multiplicación y división ha sido durante décadas un área activa de investigación."* — Hennessy & Patterson

### 14.15 Relación con Otros Conceptos del Curso

La aritmética del computador conecta con:

- **Representación numérica**: Los algoritmos usan complemento a 2 y IEEE 754
- **ALU**: Implementa físicamente estos algoritmos
- **Pipeline**: Cada operación aritmética se divide en etapas pipelinables
- **Repertorio de instrucciones**: Incluye MUL, DIV, MUL.F, DIV.F, etc.
- **Diseño del CPU**: Decide si implementar en hardware dedicado o microprogramado

Sin las operaciones aritméticas, el computador sería solo una máquina de mover bits sin utilidad práctica para el cálculo.

---