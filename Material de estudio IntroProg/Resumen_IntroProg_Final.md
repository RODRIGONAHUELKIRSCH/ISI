# RESUMEN COMPLETO: INTRODUCCIÓN A LA PROGRAMACIÓN
## Material de Estudio para Examen Final

---

# ÍNDICE

1. [Unidad I: Conceptos Fundamentales - Informática y Computadora](#unidad-i-conceptos-fundamentales)
   - 1.1 Informática y Computación
   - 1.2 Datos e Información
   - 1.3 Sistema y Sistema de Información
   - 1.4 Hardware y Software
   - 1.5 Generaciones de Computadoras

2. [Unidad II: Representación de la Información en Computadoras](#unidad-ii-representación-de-la-información)
   - 2.1 Concepto de BIT y BYTE
   - 2.2 Unidades de Medida
   - 2.3 Sistemas Numéricos
   - 2.4 Conversiones entre Sistemas
   - 2.5 Operaciones Aritméticas

3. [Unidad III: Algoritmos y Resolución de Problemas](#unidad-iii-algoritmos-y-resolución-de-problemas)
   - 3.1 Concepto de Algoritmo
   - 3.2 Características de los Algoritmos
   - 3.3 Fases en la Resolución de Problemas
   - 3.4 Herramientas de Programación
   - 3.5 Diagramas de Flujo
   - 3.6 Pseudocódigo

4. [Unidad IV: Datos, Tipos de Datos y Operadores](#unidad-iv-datos-tipos-y-operadores)
   - 4.1 Tipos de Datos
   - 4.2 Operadores

5. [Unidad V: Programación Estructurada](#unidad-v-programación-estructurada)
   - 5.1 Teorema de Böhm y Jacopini
   - 5.2 Estructuras de Control Secuenciales
   - 5.3 Estructuras de Control Selectivas
   - 5.4 Estructuras de Control Repetitivas
   - 5.5 Estructuras Anidadas

6. [Unidad VI: Estructuras de Datos](#unidad-vi-estructuras-de-datos)
   - 6.1 Concepto de Estructura de Datos
   - 6.2 Arreglos Unidimensionales (Vectores)
   - 6.3 Arreglos Bidimensionales (Matrices)
   - 6.4 Operaciones con Arreglos

7. [Unidad VII: Cadenas de Caracteres](#unidad-vii-cadenas-de-caracteres)
   - 7.1 Definición de Cadena
   - 7.2 Operaciones con Cadenas

8. [Unidad VIII: Sistemas Operativos](#unidad-viii-sistemas-operativos)
   - 8.1 Definición y Propósito
   - 8.2 Componentes de un Sistema Informático
   - 8.3 Modelo de Capas
   - 8.4 Servicios del Sistema Operativo

9. [Unidad IX: Calidad y Documentación del Software](#unidad-ix-calidad-y-documentación)
   - 9.1 Documentación
   - 9.2 Eficiencia
   - 9.3 Calidad de Software

---

# UNIDAD I: CONCEPTOS FUNDAMENTALES

## 1.1 Informática y Computación

### INFORMÁTICA

> "Conjunto de conocimientos científicos y técnicas que hacen posible el tratamiento automático y racional de la información por medio de computadoras".

**Definición de autores:**
El término Informática surge en Francia en 1962 como síntesis de las palabras Información y automática, y como traducción de la palabra inglesa data processing.

**Dos términos relevantes:**
- **Tratamiento automático:** Se refiere a que son las propias máquinas (las computadoras) las que realizan las tareas de captura, proceso y presentación de la información.
- **Tratamiento racional:** Se refiere a que todo el proceso está regulado a través de una secuencia de instrucciones (programa) que siguen el razonamiento humano.

**Aspectos fundamentales de la Informática:**
- Todas las características técnicas de las computadoras y sus componentes asociados (periféricos).
- Los distintos tipos de información y datos que se manejarán (sistemas de representación, archivos y bases de datos).
- Los procesos y métodos aplicados a la información o datos (programas).
- Los sistemas de comunicación que permitirán tratar la información a distancia y compartirla de forma confiable (redes de comunicación de datos).

### COMPUTACIÓN

El término computación tiene su origen en el vocablo en latín **computatio**. Esta palabra permite abordar la noción de cómputo como cuenta o cálculo, pero se usa por lo general como sinónimo de informática.

Generalmente en países de lengua inglesa se utiliza "Computación" ("Computing"), en otros países (Europa) se utiliza "Informática".

Si hubiera que diferenciar los términos, "Computación" hace referencia directa a procesos numéricos, es decir cálculos, lo que sea computable, mientras que "Informática", está más relacionada con la aplicación de las tecnologías de la computación.

### ORDENADOR/COMPUTADORA

> "Una máquina compuesta de elementos físicos (hardware), en su mayoría de origen eléctrico-electrónico, capaz de realizar una gran variedad de trabajos a gran velocidad y con gran precisión."

> "Un ordenador está formado por un conjunto de componentes electrónicos que por sí mismos no son capaces de realizar demasiadas funciones. Estos componentes electrónicos necesitan de otros componentes no físicos que los pongan en funcionamiento; nos estamos refiriendo a programas (software)."

### CLASIFICACIÓN DE COMPUTADORAS

#### Según su modo de operación:

**Computadoras Digitales:** Las computadoras digitales son las que procesan datos que se representan por señales discretas que solo pueden tomar valores enteros.

**Computadoras Analógicas:** Las computadoras analógicas son las que procesan datos que se representan por señales físicas (eléctricas, por lo general) proporcionales a los valores de las variables (tensión, intensidad, presión, etc.). Se utilizan usualmente para resolver ecuaciones matemáticas (generalmente ecuaciones diferenciales) por simulación.

**Computadoras Híbridas:** Comprenden características de los dos tipos anteriores. Mientras que las computadoras digitales funcionan secuencialmente, instrucción por instrucción, las analógicas actúan de manera simultánea por lo que pueden resolver cualquier problema rápidamente, pero son propensas a errores, que pueden llegar hasta el 1 %. Para evitar el error y ganar velocidad, las computadoras híbridas emplean partes digitales para los cálculos de precisión y analógicos para cálculos que no requieran precisión.

#### Según sus propósitos:

**Propósito General:** Pueden ser usadas en cualquier tipo de proceso de datos, tales como gestión administrativa, cálculo científico o cálculo técnicos.

**Propósito Específico:** Se construyen para una aplicación concreta. Por ejemplo, control de horno, control de tráfico aéreo, videojuegos, guía de trayectoria de misiles, etc. Se caracterizan porque ejecutan uno o muy pocos programas.

#### Según su potencia:

**Supercomputadoras:** Se distinguen por su velocidad, son de longitud de palabra grande (64 bits), algunas de ellas pueden operar con vectores de datos (procesadores vectoriales) y están constituidas por varios procesadores trabajando en paralelo.

**Macrocomputadoras (Mainframes):** Son de uso general con amplias posibilidades de procesamiento, memoria y unidades entrada/salida (E/S). Suelen requerir instalaciones especiales y son utilizadas por instituciones que procesan grandes cantidades de datos.

**Minicomputadoras:** Son ordenadores con el rendimiento y la potencia intermedia entre un mainframe y un microordenador, capaces de permitir el acceso a múltiples usuarios.

**Microcomputadoras:** Son dispositivos de computación de sobremesa o portátil, que utilizan un microprocesador como su unidad central de procesamiento o CPU. El prefijo micro hace referencia al tamaño de la CPU y no a las prestaciones de la misma.

---

## 1.2 Datos e Información

### DATO

> "Un dato es una representación de un objeto del mundo real mediante la cual se puede modelar aspectos de un problema que se desea resolver con un programa en una computadora."

Cada objeto en el universo posee DATOS inmersos en él. Un dato está formado por uno o varios caracteres. Un **carácter** es cualquier símbolo numérico, alfabético o especial que se emplea en la escritura y en el cálculo.

**Tipos de caracteres:**
- **Numéricos:** 0,1,2,... 9
- **Alfabéticos:** a, b, c,..., z, A, B, C,... Z
- **Especiales:** *, /, +, #,...
- **De control:** salto de línea, fin de archivo (EOF)...

**Tipos básicos de datos:**
- **Numéricos:** formados exclusivamente por dígitos. Ej. 123, 33.420.
- **Alfabéticos:** formados exclusivamente por letras del alfabeto. Ej. Ana, x, Altura.
- **Alfanuméricos:** formados por caracteres numéricos, alfabéticos y especiales. Ej. Valor12, cont5, Lavalle 70.

### INFORMACIÓN

**Definición según el matemático estadounidense Claude E. Shannon:**
> "La información es todo lo que reduce la incertidumbre entre varias alternativas posibles."

Según otros autores, información es el "conjunto de símbolos con los que se representan convencionalmente hechos, objetos e ideas".

> "Desde la Informática, resulta más pertinente considerar a la información como una realización del conocimiento, conocimiento como objeto, aunque unido a los símbolos del mensaje que soporta la información. Información como conocimiento derivado del análisis o procesamiento de los datos."

### PROCESO DE INFORMACIÓN

```
DATOS DEL PROBLEMA → PROCESO INFORMÁTICO → SOLUCIÓN
(Símbolos de entrada)                        (Símbolos de salida)
```

En el contexto genérico de procesamiento de información, se denomina dato a la información de entrada e información a la salida o resultado del procesamiento.

### PROCESO DE DECISIÓN

> "El conocimiento o información obtenida en el procesamiento se utiliza para tomar decisiones con vistas a un accionamiento concreto. Esta es la importancia que tiene la Informática en la actualidad: permite obtener información confiable, precisa y oportuna que permitirá tomar mejores decisiones."

---

## 1.3 Sistema y Sistema de Información

### SISTEMA

> "Del latín systema, un sistema es un módulo ordenado de elementos que se encuentran interrelacionados y que interactúan entre sí."

> "Un sistema es un conjunto de partes o elementos organizadas y relaciones que interactúan entre sí para lograr un objetivo. Los sistemas reciben (entrada) datos, energía o materia del ambiente y proveen (salida) información, energía o materia."

### SISTEMA DE INFORMACIÓN

> "Un sistema de información se puede definir técnicamente como un conjunto de componentes relacionados que recolectan (o recuperan), procesan, almacenan y distribuyen información para apoyar la toma de decisiones y el control en una organización."

**Definición según Peralta (2008):**
> "Conjunto de elementos que interactúan entre sí con el fin de apoyar las actividades de una empresa o negocio. Teniendo muy en cuenta el equipo computacional necesario para que el sistema de información pueda operar y el recurso humano que interactúa con el Sistema de Información."

Un sistema de información realiza cuatro actividades básicas: entrada, almacenamiento, procesamiento y salida de información.

---

## 1.4 Hardware y Software

### HARDWARE

> "Se refiere a la parte FÍSICA de la computadora (HARD significa 'duro'), es decir, al conjunto de partes y piezas que se ensamblan para conformar lo que las personas llaman computadoras y demás dispositivos."

> "Todo aquello que se puede ver, palpar y comprobar su estructura física."

### SOFTWARE

> "SOFT significa 'blando'. Software es el conjunto de PROGRAMAS que controlan la computadora y la forma en la que ella trabaja."

> "El componente de software fundamental que se encuentra a disposición del usuario es el sistema operativo."

---

## 1.5 Generaciones de Computadoras

### PRIMERA GENERACIÓN (Finales de los años 40' a 1958)
- Las computadoras se construyeron con relevadores electromecánicos o tubos de vacío.
- Eran sumamente grandes, utilizaban gran cantidad de electricidad, generaban gran cantidad de calor y eran sumamente lentas.
- Uso exclusivo del lenguaje de máquina.
- Usaban tarjetas perforadas para entrar los datos y los programas.
- Usaban cilindros magnéticos para almacenar información e instrucciones internas.
- Se comenzó a utilizar el sistema binario para representar los datos.

### SEGUNDA GENERACIÓN (Finales de los 50' a mediados de los 60')
- Se incorpora el transistor. Los transistores eran más rápidos, pequeños y más confiables que los tubos al vacío.
- En 1954, John Bardee, Walter Brattain y William Shockley, de los laboratorios Bell, construyeron la primera computadora transistorizada.
- Se desarrollaron nuevos lenguajes de programación como COBOL y FORTRAN.
- Método de explotación: procesamiento en lotes.
- Surgieron las minicomputadoras y los terminales a distancia.

### TERCERA GENERACIÓN (1964 hasta 1971)
- Se desarrollaron circuitos integrados para procesar información.
- Se desarrollaron los "chips" para almacenar y procesar la información.
- El ordenador IBM-360 dominó las ventas de la tercera generación.
- Surge la multiprogramación y el teleprocesamiento.
- Emerge la industria del "software".
- Se desarrollan lenguajes de alto nivel como Basic y Pascal.
- Se incorporan los sistemas operativos.

### CUARTA GENERACIÓN (1971 A 1988)
- Marcada por la aparición, en 1971, del primer microprocesador fabricado por Intel Corporation (chip 4004).
- Se reemplaza la memoria de anillos magnéticos por la memoria de chips de silicio.
- Se desarrollan las microcomputadoras, computadoras personales o PC.
- Desde su fundación Apple ha marcado el rumbo en el desarrollo de las computadoras de escritorio de interfaz gráfica.
- Se crean las redes de transmisión de datos (telemática).

### QUINTA GENERACIÓN (1988 a la actualidad)
- Aparece la microelectrónica, el software para actividades profesionales asistidas por computadora, la estructura cliente-servidor, los lenguajes que integran objetos, sistemas expertos, la robótica, la inteligencia artificial.
- Surgen las redes neurales, la teoría del caos, las curvas fractales, las fibras ópticas, las telecomunicaciones y los satélites.
- En 1982 Seymour Cray crea la primera supercomputadora con capacidad de procesamiento en paralelo.
- Una de las principales características es la simplificación y miniaturización del ordenador.

---

# UNIDAD II: REPRESENTACIÓN DE LA INFORMACIÓN EN COMPUTADORAS

## 2.1 Concepto de BIT y BYTE

> "Un bit o dígito binario, es la unidad más pequeña de información que puede procesar una computadora. Puede tener uno de dos valores: 0 ó 1."

> "Representa la información correspondiente a la ocurrencia de un suco de entre dos posibilidades distintas: prendido o apagado, abierto o cerrado, blanco o negro."

La codificación binaria permite asignar valores a los estados: el valor numérico "0" si está apagada y "1" cuando está encendida.

**Ejemplo de combinaciones con 2 bits:**
- a) las dos lámparas están apagadas (0,0)
- b) la primera está encendida y la segunda apagada (1,0)
- c) la primera está apagada y la segunda encendida (0,1)
- d) las dos están encendidas (1,1)

Una colección de **8 bits**, llamada **byte**, puede representar **256 mensajes diferentes** (256=2^8).

> "Un byte es el número de bits necesarios para almacenar un carácter. Este número depende del código utilizado por la computadora, siendo generalmente 8."

---

## 2.2 Unidades de Medida

| MEDIDA | EQUIVALENCIA | EJEMPLOS |
|--------|--------------|----------|
| 1 Byte | 8 bits | Una letra, un número o un símbolo |
| 1 Kilobyte (KB) | 1024 bytes = 2^10 bytes | Un archivo de texto, 20 KB |
| 1 Megabyte (MB) | 1024 KB = 2^20 bytes | Un archivo mp3, 3 MB |
| 1 Gigabyte (GB) | 1024 MB = 2^30 bytes | Una película en DivX, 1 GB |
| 1 Terabyte (TB) | 1024 GB = 2^40 bytes | 800 películas, 1 TB |
| 1 Petabyte (PB) | 1024 TB = 2^50 bytes | Google procesa alrededor de 24 Petabytes de información por día |
| 1 Exabyte (EB) | 1024 PB = 2^60 bytes | El tráfico anual en 2015 se estima en 2021 exabytes |
| 1 Zettabyte (ZB) | 1024 EB = 2^70 bytes | El tráfico total de datos en Internet superará por primera vez el 'zettabyte' |
| 1 YottaBytes (YB) | 1024 ZB = 2^80 bytes | No existe ejemplo real |

> "Se utiliza el factor multiplicador 1024 en lugar de 1000 por ser la potencia de 2 más próxima a 1000, cuestión importante desde el punto de vista electrónico."

---

## 2.3 Sistemas Numéricos

Los sistemas numéricos difieren en cuanto a la disposición y al tipo de los símbolos que utilizan.

### Sistema Decimal

> "El factor más importante en el desarrollo de la ciencia y la matemática fue la invención del sistema decimal de numeración. Este sistema utiliza diez símbolos: 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, denominados generalmente 'cifras decimales'."

### Sistema Binario

> "El sistema numérico binario (de base 2) usa solamente dos símbolos diferentes, 0 y 1, que significan 'ninguna unidad' y 'una unidad' respectivamente."

**Valores de posición (parte entera):** 2^4, 2^3, 2^2, 2^1, 2^0 (de derecha a izquierda)

**Valores de posición (parte fraccionaria):** 2^-1, 2^-2, 2^-3, 2^-4 (de izquierda a derecha)

**Ejemplo:** El número binario 101101,11 = 1×2^5 + 0×2^4 + 1×2^3 + 1×2^2 + 0×2^1 + 1×2^0 + 1×2^-1 + 1×2^-2 = 32 + 0 + 8 + 4 + 0 + 1 + 0,5 + 0,25 = **45,75** en decimal

### Sistema Hexadecimal

> "Los números binarios de gran magnitud consisten en largas series de ceros y unos, que son difíciles de interpretar y manejar. Como un medio conveniente para representar esos números binarios de gran magnitud se utiliza el sistema numérico hexadecimal (de base 16)."

Cada dígito hexadecimal representa cuatro dígitos binarios.

**Símbolos hexadecimales:** 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F

### Tabla de Equivalencias

| Decimal | Hexadecimal | Binario |
|---------|-------------|---------|
| 0 | 0 | 0000 |
| 1 | 1 | 0001 |
| 2 | 2 | 0010 |
| 3 | 3 | 0011 |
| 4 | 4 | 0100 |
| 5 | 5 | 0101 |
| 6 | 6 | 0110 |
| 7 | 7 | 0111 |
| 8 | 8 | 1000 |
| 9 | 9 | 1001 |
| 10 | A | 1010 |
| 11 | B | 1011 |
| 12 | C | 1100 |
| 13 | D | 1101 |
| 14 | E | 1110 |
| 15 | F | 1111 |
| 16 | 10 | 10000 |

---

## 2.4 Teorema Fundamental de la Numeración

> "El Teorema Fundamental de la Numeración relaciona una cantidad expresada en cualquier sistema de numeración, con la misma cantidad expresada en el sistema decimal."

**Fórmula:**
N = Σ(Xi × B^i)

Donde Xi son los dígitos y B es la base del sistema.

**Ejemplo:** Convertir 201,1 (base 3) a decimal:
201,1 = 2×3² + 0×3¹ + 1×3⁰ + 1×3^-1 = 2×9 + 0 + 1 + 0,333 = **19,333**

### Conversiones entre Sistemas

**a) Binario a Decimal:**
Se aplica el Teorema Fundamental, se suman los productos de todos los valores posicionales por el número que ocupa la posición.

**b) Hexadecimal a Decimal:**
Se multiplica el número representado por el valor posicional que le corresponde, y se suman los resultados.

**Ejemplo:** AE1B = A×16³ + E×16² + 1×16¹ + B×16⁰ = 10×4096 + 14×256 + 1×16 + 11×1 = 40960 + 3584 + 16 + 11 = **44571**

**c) Decimal a Binario:**
Se divide el número que se quiere convertir por la base (2). Los residuos se toman de derecha a izquierda.

**Ejemplo:** Convertir 131 decimal a binario:
131 ÷ 2 = 65 residuo 1
65 ÷ 2 = 32 residuo 1
32 ÷ 2 = 16 residuo 0
16 ÷ 2 = 8 residuo 0
8 ÷ 2 = 4 residuo 0
4 ÷ 2 = 2 residuo 0
2 ÷ 2 = 1 residuo 0
1 ÷ 2 = 0 residuo 1
**Resultado: 10000011**

**d) Decimal a Hexadecimal:**
Mismo método dividiendo por 16.

**e) Binario a Hexadecimal:**
Se divide el número binario en grupos de cuatro dígitos, comenzando desde la derecha y se reemplaza cada grupo por el símbolo hexadecimal correspondiente.

**Ejemplo:** 111110011011010011 = 0011/1110/0110/1101/0011 = **3E6D3**

**f) Hexadecimal a Binario:**
Se reemplaza cada símbolo hexadecimal por el grupo de cuatro dígitos binarios correspondiente.

**Ejemplo:** 6C4F2E = 0110/1100/0100/1111/0010/1110 = **11011000100111100101110**

---

## 2.5 Operaciones Aritméticas

### Suma Binaria

**Reglas de suma binaria:**
- 0 + 0 = 0
- 0 + 1 = 1
- 1 + 0 = 1
- 1 + 1 = 10 (0 con acarreo de 1)

**Tabla de sumar binaria:**
| + | 0 | 1 |
|---|---|---|
| 0 | 0 | 1 |
| 1 | 1 | 10 |

### Resta Binaria

**Reglas básicas:**
- 0 - 0 = 0
- 0 - 1 = 1 (con acarreo negativo de 1, es decir, 10 – 1 = 1)
- 1 - 0 = 1
- 1 - 1 = 0

### Resta Binaria por Complemento

> "Este es el método más eficiente para realizar sustracciones, y consiste en sumar al minuendo el complemento del sustraendo. Luego, la unidad que excede la longitud del minuendo, se elimina de la izquierda y se suma a la cifra de las unidades."

**Pasos:**
1. Si la cantidad de dígitos del sustraendo es menor que la del minuendo, se completa con ceros.
2. Sehalla el complemento del sustraendo (restando del máximo valor binario con la misma longitud).
3. Se suma al minuendo el complemento del sustraendo.
4. Se elimina el 1 de la izquierda y se suma al último dígito.

### Suma Hexadecimal

> "La suma en el sistema hexadecimal sigue las mismas reglas que la suma decimal y la binaria."

> "Cada vez que la suma de dos dígitos sobrepasa F (el símbolo hexadecimal de mayor valor), se genera el acarreo de un 1 hacia la posición de dígito inmediatamente superior."

---

# UNIDAD III: ALGORITMOS Y RESOLUCIÓN DE PROBLEMAS

## 3.1 Concepto de Algoritmo

> "Llamamos 'algoritmo' al conjunto finito y ordenado de acciones con las que podemos resolver un determinado problema."

> "Un algoritmo es un método para resolver un problema."

**Origen del término:**
> "Aunque la popularización del término ha llegado con el advenimiento de la era informática, algoritmo proviene de Mohammed al-KhoWârizmi, matemático persa que vivió durante el siglo IX y alcanzó gran reputación por el enunciado de las reglas paso a paso para sumar, restar, multiplicar y dividir números decimales."

> "Euclides, el gran matemático griego (del siglo IV a.c.) que inventó un método para encontrar el máximo común divisor de dos números, se considera con Al-Khowârizmi el otro gran padre de la algoritmia."

**Definición de "Problema":**
> "Llamamos 'problema' a una situación que se nos presenta y que, mediante la aplicación de un algoritmo, pretendemos resolver."

**Características:**
> "Los algoritmos son independientes del lenguaje de programación y de la computadora que se vaya a emplear para ejecutarlo."

> "Un algoritmo es univoco, lo que implica que, si se ejecuta varias veces el mismo algoritmo sobre el mismo conjunto de datos de entrada, siempre se obtienen los mismos datos de salida."

**Ejemplo de algoritmo cotidiano (preparar café con leche):**
1. Encender una hornalla.
2. Colocar una jarra con leche sobre la hornalla.
3. Esperar a que la leche hierva.
4. Colocar café en una taza.
5. Verter un poco de leche en la taza y batir.
6. Verter más leche en la taza hasta llenarla.
7. Agregar azúcar a gusto.

---

## 3.2 Características de los Algoritmos

Todo algoritmo debe ser:

**1. FINITO:**
> "En tamaño o número de instrucciones (tiene un primer paso y un último paso) y tiempo de ejecución (debe terminar en algún momento). Por lo tanto, debe tener un punto particular de inicio y fin."

**2. PRECISO:**
> "Debe tener un orden entre los pasos."

**3. DEFINIDO:**
> "No debe ser ambiguo (dobles interpretaciones); si se ejecuta el mismo algoritmo el resultado siempre será el mismo, sin importar las entradas proporcionadas."

**4. GENERAL:**
> "Debe tolerar cambios que se puedan presentar en la definición del problema."

**Características adicionales para calidad del algoritmo:**

- **Validez:** El algoritmo construido hace exactamente lo que se pretende hacer.
- **Eficiencia:** El algoritmo debe dar una solución en un tiempo razonable.
- **Optimización:** Se trata de dar respuesta a la cuestión de si el algoritmo diseñado para resolver el problema es el mejor.

**Partes fundamentales de una solución informática:**
- **Entrada:** información dada al algoritmo.
- **Proceso:** cálculos necesarios para encontrar la solución del problema.
- **Salida:** resultados finales de los cálculos.

---

## 3.3 Fases en la Resolución de Problemas

Las fases de resolución de un problema con computadora son:

1. **Análisis del problema**
2. **Diseño del algoritmo**
3. **Codificación**
4. **Compilación y ejecución**
5. **Verificación**
6. **Depuración**
7. **Mantenimiento**
8. **Documentación**

### 1. Análisis del Problema

> "La primera fase de la resolución de un problema con computadora es el análisis del problema. Esta fase requiere una clara definición, donde se contemple exactamente lo que debe hacer el programa y el resultado o solución deseada."

**Preguntas para identificar y definir bien un problema:**
- ¿Qué entradas se requieren?
- ¿Cuál es la salida deseada?
- ¿Qué método produce la salida deseada?
- ¿Requisitos o requerimientos adicionales y restricciones a la solución?

### 2. Diseño del Algoritmo

> "En la etapa de análisis del proceso de programación se determina qué hace el programa. En la etapa de diseño se determina cómo hace el programa la tarea solicitada."

> "Los métodos más eficaces para el proceso de diseño se basan en el conocido divide y vencerás."

> "Este método se conoce técnicamente como diseño descendente (top-down) o modular. El proceso de romper el problema en cada etapa y expresar cada paso en forma más detallada se denomina refinamiento sucesivo."

> "El proceso que convierte los resultados del análisis del problema en un diseño modular con refinamientos sucesivos que permitan una posterior traducción a un lenguaje se denomina diseño del algoritmo."

### 3. Herramientas de Programación

Las dos herramientas más utilizadas comúnmente para diseñar algoritmos son:
- Diagramas de flujo
- Pseudocódigos

### 4. Codificación

> "Codificar es escribir, en lenguaje de programación de alto nivel, la representación del algoritmo desarrollado en las etapas precedentes."

### 5. Compilación y Ejecución

> "Una vez que el algoritmo se convirtió en programa mediante el proceso de codificación, es preciso traducirlo a código o lenguaje máquina, el único que la computadora es capaz de entender y ejecutar. El encargado de realizar esta función es un programa traductor (compilador o intérprete)."

**Errores de tiempo de ejecución:** intento de división por cero, raíces cuadradas de números negativos, intento de apertura de archivos inexistentes, dispositivos periféricos no conectados, etc.

### 6. Verificación y Depuración

> "La verificación o compilación de un programa es el proceso de ejecución del programa con una amplia variedad de datos de entrada, llamados datos de test o prueba, que determinarán si el programa tiene o no errores ('bugs')."

> "La depuración es el proceso de encontrar los errores del programa y corregir o eliminar dichos errores."

**Tipos de errores:**
- **Errores de compilación:** Se producen normalmente por un uso incorrecto de las reglas del lenguaje de programación y suelen ser errores de sintaxis.
- **Errores de ejecución:** Estos errores se producen por instrucciones que la computadora puede comprender, pero no ejecutar.
- **Errores lógicos:** Se producen en la lógica del programa y la fuente del error suele ser el diseño del algoritmo.

### 7. Documentación y Mantenimiento

> "La documentación de un problema consta de las descripciones de los pasos a dar en el proceso de resolución de dicho problema."

> "La documentación es vital cuando se desea corregir posibles errores futuros o bien cambiar el programa."

---

## 3.4 Herramientas de Programación

### Diagramas de Flujo

> "Un diagrama de flujo (flowchart) es una representación gráfica de un algoritmo. Los símbolos utilizados han sido normalizados por el Instituto Norteamericano de Normalización (ANSI)."

**Ventajas:**
- Rápida comprensión de las relaciones.
- Comunicación: es más visual, "una imagen dice más que mil palabras".
- Documentación.

**Limitaciones:**
- Los diagramas complejos y detallados pueden ser muy laboriosos de realizar y de consultar.
- No existen normas que indiquen el nivel de detalles que debe incluirse en un diagrama.

### Pseudocódigo

> "El pseudocódigo es una herramienta de programación en la que las instrucciones se escriben en palabras similares al inglés o español, que facilitan tanto la escritura como la lectura de programas."

> "En esencia, el pseudocódigo se puede definir como un lenguaje de especificaciones de algoritmos."

**Ventajas:**
- El programador puede concentrarse en la lógica y en las estructuras de control del programa sin preocuparse por las reglas de un lenguaje de programación específico.
- Facilita la modificación del algoritmo si se descubren errores.
- Puede ser traducido fácilmente a lenguajes de programación estructurados tales como Pascal, Fortran, C, C#, etc.

---

## 3.5 Diagramas de Flujo

> "Un diagrama de flujo es una representación gráfica de un algoritmo o proceso. Se utiliza fundamentalmente en disciplinas como la programación, la economía y los procesos industriales."

> "Los diagramas de flujo tienen un único punto de inicio y un único punto de término. Además, todo camino de ejecución debe permitir llegar desde el inicio hasta el final."

> "Los diagramas de flujo favorecen la comprensión del algoritmo o proceso, puesto que el cerebro humano reconoce fácilmente los dibujos."

### Símbolos principales (ANSI):

| Símbolo | Función |
|---------|---------|
| Óvalo | Terminal (Inicio/Fin) |
| Rectángulo | Proceso |
| Paralelogramo | Entrada/Salida |
| Rombo | Decisión |
| Flechas | Flujo de ejecución |

### Elementos de los diagramas de flujo:

**Acumulador:**
> "Un acumulador es una variable, definida por el programador, que hace referencia a una dirección de memoria que almacenará un 'total móvil' de valores individuales a medida que vayan apareciendo en el proceso."

**Contador:**
> "Es una variable que se incrementa en un valor constante y se utiliza para registrar el número de veces que se presenta un evento."

**Iteración o bucle (loop):**
> "Es un conjunto de instrucciones que se procesa repetidamente hasta que se cumpla la condición de salida."

---

## 3.6 Pseudocódigo

### Formato de Pseudocódigo

> "El pseudocódigo consta de dos componentes: una cabecera y un bloque de algoritmo."

**a) Cabecera:**
> "Es una acción simple que comienza con la palabra ALGORITMO, seguida del nombre asignado al programa."

**b) Bloque de algoritmo:**
> "Es el resto del programa y consta de dos secciones: las acciones de declaraciones y las acciones ejecutables."

### Estructura:

```
ALGORITMO nombre
VAR
   tipo de datos: lista de variables
CONST
   lista de identificadores = valor
INICIO
   sentencia_1
   sentencia_2
   ...
FIN
```

### Ejemplo de pseudocódigo:

```
ALGORITMO calcula-salario
VAR
   REAL: horas, precio_hora, salario_bruto, impuesto, salario_neto
   STRING: nombre[30]
INICIO
   LEER nombre, horas, precio_hora
   salario_bruto = horas * precio_hora
   impuesto = 0,25 * salario_bruto
   salario_neto = salario_neto – impuesto
   ESCRIBIR nombre, salario_bruto, impuesto, salario_neto
FIN
```

**Ejemplo de algoritmo con acumulador (suma 1+2+3+...+100):**
```
1. Establecer Contador a 1
2. Establecer Suma a 0
3. mientras Contador <= 100 hacer
   Sumar Contador a Suma
   Incrementar Contador en 1
fin_mientras
4. Visualizar Suma
```

---

# UNIDAD IV: DATOS, TIPOS DE DATOS Y OPERADORES

## 4.1 Tipos de Datos

> "Un tipo de datos es un conjunto de valores que tienen una característica en común y que responden a unas operaciones determinadas."

> "El tipo de un dato es un conjunto de valores que el dato puede tomar durante la ejecución del programa. Si se intenta asignar un valor fuera del rango se producirá un error."

### Clasificación de Tipos de Datos

### Datos Simples

> "Los tipos de datos simples, también llamados tipos de datos primitivos o básicos, son aquellos que contienen un elemento único de un tipo de datos particular y no se pueden descomponer en varios datos independientes."

**Tipos más comunes:**

**Numéricos:**
- **Enteros (integer):** Los enteros son números completos, no tienen componentes fraccionarios o decimales y pueden ser positivos y negativos. Ej: 375; -15.
- **Reales o flotantes (real):** Estos números siempre tienen un punto decimal y pueden ser positivos o negativos. Ej: -174.52; 12.7.

**Lógicos (Booleanos):**
> "Son aquellos que solo pueden tener dos valores: cierto (true) o falso (false)."

> "Llamamos a estos tipos de datos 'boleanos' por la palabra en inglés 'Boolean'."

**Carácter (char):**
> "Este tipo de dato acepta un solo carácter, alfanumérico (un dígito o una letra mayúscula o minúscula), símbolo o carácter especial. El valor debe ir entre apóstrofos."

Ejemplos: 'A', 'b', '9', '/'

### Datos Compuestos (Cadenas)

> "Este tipo de dato aloja un valor formado por una sucesión de caracteres (letras, dígitos y caracteres especiales). El valor debe ir entre comillas dobles."

Ejemplos: "Universidad Tecnológica", "$123.67", "17/03/2003"

---

## 4.2 Operadores

> "Un operador es el símbolo que determina el tipo de operación o relación que habrá de establecerse entre los operándos para alcanzar un resultado."

> "Un operador es un símbolo que le indica al compilador desarrollar una operación matemática o lógica específica."

### Operadores Aritméticos

**Jerarquía de operaciones:**
1. ( ) paréntesis
2. ** exponenciación
3. * / multiplicación, división
4. + – suma, resta

> "Las operaciones con igual jerarquía, se resuelven de izquierda a derecha."

### Operadores Relacionales

> "Permiten realizar comparaciones de valores de tipo numérico o carácter. Estos operadores sirven para expresar las condiciones en los algoritmos. Proporcionan resultados lógicos."

| Operador | Significado |
|----------|-------------|
| = | Igual a |
| <> | Distinto de |
| < | Menor que |
| > | Mayor que |
| <= | Menor o igual que |
| >= | Mayor o igual que |

### Operadores Lógicos

> "Son aquellos que permiten la combinación de condiciones para formar una sola expresión lógica. Proporcionan resultados lógicos."

**Reglas de prioridad:**
1. Las operaciones encerradas entre paréntesis se resuelven primero.
2. Luego la negación (NOT)
3. A continuación sigue la conjunción Y (AND)
4. La última operación que se ejecuta es la disyunción O (OR)

**Tablas de verdad:**

| A | B | A AND B | A OR B | NOT A |
|---|---|---------|--------|-------|
| V | V | V | V | F |
| V | F | F | V | F |
| F | V | F | V | V |
| F | F | F | F | V |

**Ejemplo de expresión lógica:**
> "Libros publicados entre los años 2010 y 2020, que tengan más de 300 páginas y que pertenezcan al género 'Ciencia ficción' o 'Fantasía'."

Expresión: `(año >= 2010 && año <= 2020) && (paginas > 300) && (genero = "Ciencia ficción" || genero = "Fantasía")`

---

# UNIDAD V: PROGRAMACIÓN ESTRUCTURADA

## 5.1 Teorema de Böhm y Jacopini

> "La Programación estructurada es un conjunto de técnicas para desarrollar algoritmos fáciles de describir, verificar, leer y modificar que utilizan:"
> - **Diseño descendente:** Consiste en diseñar los algoritmos en etapas, Yendo de los conceptos generales a los de detalle.
> - **Recursos abstractos:** En cada descomposición de una acción compleja se supone que todas las partes resultantes están ya resueltas, posponiendo su realización para el siguiente refinamiento.
> - **Estructuras básicas:** Los algoritmos deberán ser escritos utilizando únicamente 3 tipos de estructuras básicas.

### Teorema de Böhm y Jacopini

> "Un programa propio se define como propio si cumple las siguientes características:"
> - Tiene un solo punto de entrada y uno de salida.
> - Toda la acción del algoritmo es accessible, es decir, existe al menos un camino que va desde el inicio hasta el fin del algoritmo, se puede seguir y pasa a través de dicha acción.
> - No posee lazos o bucles Infinitos.

> "El Teorema de Böhm y Jacopini dice que: 'Un programa propio puede ser escrito utilizando únicamente tres tipos de estructuras: Secuencial, selectiva y repetitiva'"

---

## 5.2 Estructuras de Control Secuenciales

> "Se caracteriza porque una acción se ejecuta detrás de otra. El flujo del programa coincide con el orden físico en el que se han ido poniendo las instrucciones."

```
Acción 1
Acción 2
Acción 3
...
```

---

## 5.3 Estructuras de Control Selectivas

> "Se ejecutan unas acciones u otras según se cumpla o no una determinada condición. Pueden ser simples, dobles o múltiples."

### Selectiva Simple (SI-ENTONCES / IF-THEN)

> "Se evalúa la condición y si esta da como resultado verdad se ejecuta una determinada opción o grupo de acciones; en caso contrario se saltan dichos grupos de acciones."

```
SI (condición) ENTONCES
   acciones
FIN SI
```

### Selectiva Doble (SI-ENTONCES-SINO / IF-THEN-ELSE)

> "Cuando el resultado de evaluar la condición es verdad se ejecutará una determinada acción o grupo de acciones y si el resultado es falso otra acción o grupo de acciones diferentes."

```
SI (condición) ENTONCES
   acciones_verdad
SINO
   acciones_falso
FIN SI
```

### Selectiva Múltiple (SEGÚN CASO / SWITCH)

> "Se ejecutarán unas acciones u otras según el resultado que se obtenga al evaluar una expresión."

> "Cada grupo de acciones se encontrará ligado con un valor o una serie de valores expresados mediante una constante, varias constantes separadas por comas, un rango expresado como valor_inicial... valor_final, o una mezcla de constantes y rangos."

```
SEGÚN SEA expresión hacer
   valor1, valor2: acciones1
   valor3...valor5: acciones2
   SINO: acciones_por_defecto
FIN SEGÚN
```

---

## 5.4 Estructuras de Control Repetitivas

> "Una estructura de control que permite la repetición de una serie determinada de sentencias se denomina bucle (Lazo o ciclo)."

> "El cuerpo del bucle contiene las sentencias que se repiten mientras o hasta que se cumpla una determinada condición."

> "Es frecuente el uso de contadores o banderas para controlar un bucle. También se utilizan con esta finalidad los centinelas."

### Centinela

> "Un centinela es un valor anómalo dado a una variable que permite detectar cuando se desea terminar de repetir las acciones que constituyen el cuerpo del bucle."

### Bandera o Interruptor (Flag)

> "Una bandera o interruptor (flag) es una variable lógica que se utiliza para conservar el estado (verdadero o falso) de una condición."

> "Se denomina bandera o interruptor por asociarse a un interruptor (encendido - apagado) o a una bandera (arriba - abajo)."

### Estructura MIENTRAS (WHILE)

> "Es aquella en la que el número de interacciones no se conoce por anticipado y el cuerpo del bucle se repite mientras se cumple una determinada condición."

> "Por esta razón a estos bucles se los denominan bucles condicionales."

```
MIENTRAS (condición) HACER
   acciones
FIN MIENTRAS
```

> "Cuando la sentencia while se ejecuta, la primera cosa que sucede es la evaluación de la expresión lógica. Si se evalúa falso (false), ninguna acción se realiza y el programa prosigue en las siguientes sentencias después del bucle."

### Estructura HACER-HASTA (DO-WHILE)

> "Se utiliza para especificar un bucle condicional que se ejecuta al menos una vez. Se emplea cuando se tiene la seguridad de que una determinada acción se ejecutará una o varias veces, pero al menos una vez."

```
HACER
   acciones
HASTA (condición)
```

### Estructura PARA (FOR)

> "Se utiliza cuando se conoce con anticipación a que empieza a ejecutarse el bucle, el número de veces que se va a iterar."

```
PARA variable = valor_inicial HASTA valor_final [PASO paso] HACER
   acciones
FIN PARA
```

> "variable es el nombre de una variable de tipo numérico, en particular entero."
> "inicial es el valor que toma la variable en la primera repetición."
> "final es el valor que toma la variable en la última repetición."
> "incremento es el valor que se le sumará a variable cada vez que se termine una repetición. Si se omite, se considera que vale 1. También puede tomar valores negativos."

---

## 5.5 Estructuras Anidadas

> "Tanto en estructuras selectivas como las repetitivas pueden ser anidadas e introducidas unas en el interior de otras."

> "Las estructuras selectivas múltiples es un caso especial de varias estructuras selectivas dobles anidadas en la rama else."

---

# UNIDAD VI: ESTRUCTURAS DE DATOS

## 6.1 Concepto de Estructura de Datos

> "Una estructura de datos es una colección de datos organizados de un modo particular."

**Tipos:**
> "Las estructuras de datos estáticas son aquellas en las que se asignan una cantidad fija de memoria cuando se declara una variable."

> "Las estructuras dinámicas de datos son estructuras de datos, cuya ocupación en memoria pueda aumentar o disminuir en tiempo de ejecución."

---

## 6.2 Arreglos Unidimensionales (Vectores)

> "Un arreglo o array es una estructura de datos en la que se almacena una colección de datos del mismo tipo."

> "Un array es una lista de un número finito de elementos del mismo tipo que se caracteriza por:"
> 1. Almacenar los elementos del array en posiciones de memoria continua.
> 2. Tener un único nombre de variable, por ejemplo, salarios que representa a todos los elementos. Y estos, a su vez, se diferencian por un índice o subíndice.
> 3. Acceso directo o aleatorio a los elementos individuales del array.

### Vector (Array Unidimensional)

> "Un array de una dimensión o unidimensional (Vector) es un tipo de datos estructurado compuesto de un número de elementos finitos, tamaño fijo y elementos homogéneos."

> "Finitos indica que hay un último elemento."
> "Tamaño fijo significa que el tamaño del array debe ser conocido en tiempo de compilación."
> "Homogéneo significa que todos los elementos son del mismo tipo."

### Declaración en C:

```
tipo nombreArray[numerodeElementos];
```

**Ejemplo:** `int números[10];`

> "Esta declaración hace que el compilador reserve espacio suficiente para contener a 10 valores enteros."

### Valores Máximo y Mínimo de un Vector

**Algoritmo para mínimo:**
1. Se supone que el primer elemento del vector es el menor.
2. Para cada elemento del vector, si el elemento actual es menor que el menor, guarda el subíndice del elemento actual como subíndice del menor (utilizar una variable auxiliar).

**Algoritmo para máximo:**
1. Se supone que el primer elemento del vector es el mayor.
2. Para cada elemento del vector, si el elemento actual es mayor que el mayor, guarda el subíndice del elemento actual como subíndice del mayor (utilizar una variable auxiliar).

---

## 6.3 Arreglos Bidimensionales (Matrices)

> "Un array de dos dimensiones (matriz) es un tipo de datos estructurado compuesto de un número de elementos finitos y homogéneos organizados en filas y columnas."

### Declaración en C:

```
tipo nombreArray[filas][columnas];
```

**Ejemplo:** `int matriz[3][4];` (3 filas, 4 columnas)

---

## 6.4 Operaciones con Arreglos

> "Las operaciones que intervienen en arreglos se clasifican de la siguiente manera:"
> 1. Lectura / escritura
> 2. Recorrido
> 3. Asignación
> 4. Actualización (añadir, eliminar, insertar)
> 5. Ordenación
> 6. Búsqueda

> "Como los arreglos son datos estructurados, muchas de estas operaciones no pueden llevarse a cabo de manera global, sino que se debe trabajar sobre cada componente."

---

# UNIDAD VII: CADENAS DE CARACTERES

## 7.1 Definición de Cadena

> "Cadena de caracteres (string) es una estructura de datos compuesta y homogenea."
> "Datos primitivos de tipo carácter (char)."
> "Estática."
> "Organizada."
> "Finaliza con un carácter nulo (\0)."

**Ejemplo:** Para guardar "hola mundo":
```
char saludo[11];
```

### Acceder a elementos de una cadena
> "El primer elemento se encuentra en la posición 0 (cero)."
> "Utilizamos un índice."

### Longitud de una cadena
> "Leer carácter hasta encontrar '\0'."
> "Usar función 'strlen' de librería 'string'."

---

## 7.2 Operaciones con Cadenas

### Entrada y Salida de Cadenas
> "scanf solo lee hasta el primer espacio en blanco."
> "Leer una cadena completa sin parar en el primer espacio en blanco: gets()."
> "Imprimir una cadena y avanzar a la siguiente línea: puts()."

### Asignar a una cadena un valor
> "texto = 'cadena' NO FUNCIONA."
> "Para asignar una cadena usamos: strcpy(destino,origen)."
> "Para copiar N cantidad de bytes: strncpy(destino,origen,n)."
> "Para concatenar cadenas: strcat(destino,origen)."

### Comparar cadenas
> "Para poder comparar alfabéticamente dos cadenas: strcmp(cad1,cad2)."
> "Devuelve: 0 si son iguales, un número negativo si cad1 < cad2, un número positivo si cad1 > cad2."

### Inicializar una cadena
```
char cadena[10]={'h','o','l','a'};
char cadena[10]="hola";
```

---

# UNIDAD VIII: SISTEMAS OPERATIVOS

## 8.1 Definición y Propósito

**Definición según William Stallings:**
> "Un S.O. es un conjunto de instrucciones de programa detalladas que controlan y coordinan los componentes hardware de un computadoray controlan las operaciones de un sistema informativo."

> "El sistema operativo actúa como un intermediario entre el usuario de una computadora y el hardware. Su propósito fundamental es proporcionar un entorno en el que el usuario pueda ejecutar programas de manera práctica y eficiente."

**Funciones del Sistema Operativo:**

**Como asignador de recursos:**
> "El SO es el administrador del hardware (CPU, memoria, espacio de archivos, dispositivos de E/S). Ante solicitudes conflictivas, debe decidir cómo asignar estos recursos para asegurar una operación equitativa y eficiente."

**Como programa de control:**
> "Gestiona la ejecución de programas de usuario para prevenir errores y el uso indebido del sistema, controlando especialmente la operación de los periféricos."

**Definición basada en el núcleo (Kernel):**
> "Técnicamente, el SO es el único programa que se ejecuta continuamente en la computadora (el kernel), mientras que todos los demás componentes se consideran programas del sistema o de aplicación."

---

## 8.2 Componentes de un Sistema Informático

La arquitectura de un sistema se divide en cuatro elementos interdependientes:

1. **Hardware:** Recursos básicos de cómputo, como la Unidad Central de Procesamiento (CPU), la memoria y los dispositivos de entrada/salida (E/S).

2. **Sistema Operativo:** El software que controla y coordina el uso del hardware entre los diversos programas y usuarios.

3. **Programas de aplicación:** Software que utiliza los recursos para resolver problemas específicos del usuario. Ejemplos: compiladores, sistemas de bases de datos, exploradores web y procesadores de texto.

4. **Usuarios:** Personas, máquinas u otras computadoras que interactúan con el sistema.

### Evolución de las Arquitecturas de Sistemas

**Sistemas de un solo procesador:** Poseen una única CPU de propósito general.

**Sistemas multiprocesador:** Sistemas con dos o más CPU que comparten bus, reloj y memoria.

**Multiprocesamiento Simétrico (SMP):** Cada procesador ejecuta una copia idéntica del SO y se comunican entre sí.

**Multiprocesamiento Asimétrico:** Relación maestro-esclavo; el maestro planifica y asigna trabajo a los procesadores subordinados.

**Sistemas en clúster:** Conjunto de sistemas individuales (nodos) acoplados que comparten almacenamiento y se conectan por red.

### Operación en Modo Dual

> "Para garantizar la integridad, el hardware implementa un bit de modo:"

- **Modo Usuario (1):** Ejecución de aplicaciones. Ciertas instrucciones están restringidas.
- **Modo Kernel (0):** También llamado privilegiado o de supervisor. Se activa ante interrupciones o llamadas al sistema.

### Temporizador (Timer)

> "Es fundamental para prevenir que un programa monopolice la CPU o entre en un bucle infinito."

> "El SO carga un contador antes de ceder el control al usuario; al llegar a cero, se genera una interrupción que devuelve el control al núcleo."

---

## 8.3 Modelo de Capas

> "El modelo de capas (o estructura en niveles) es un enfoque de diseño para sistemas operativos que consiste en organizar el sistema de manera jerárquica mediante una serie de capas o anillos concéntricos."

> "En esta arquitectura, el nivel inferior (nivel 0) corresponde al hardware, mientras que el nivel superior (nivel N) conforma la interfaz de usuario."

> "El principio fundamental de esta estructura es que cada capa se construye sobre la anterior y posee una interfaz bien definida."

> "Un nivel cualquiera está formado por un conjunto de estructuras de datos y rutinas, y tiene la restricción de que sólo puede invocar o utilizar las funciones, operaciones y servicios de los niveles inferiores."

### Ventajas del Modelo de Capas

> "Simplicidad de construcción, depuración y verificación: Al estar estructurado en niveles, el sistema se depura capa por capa."

> "Modularidad: Cada capa realiza un subconjunto de funciones y es independiente de la implementación interna de las demás."

### Desventajas del Modelo de Capas

> "Complejidad en la planificación: La mayor dificultad técnica es definir correctamente qué va en cada nivel."

> "Menor eficiencia: Estos sistemas tienden a ser menos eficientes que aquellos con estructuras más simples o monolíticas."

### Sistemas con Estructura de Capas

**Ventajas:**
- Modularidad
- Facilidad de depuración
- Mantenimiento simplificado

**Desventajas:**
- Diseño complejo
- Menor eficiencia
- Mayor sobrecarga

---

## 8.4 Servicios del Sistema Operativo

### Servicios para el Usuario

- **Interfaz de usuario:** CLI (línea de comandos), GUI (gráfica) o interfaces por lotes.
- **Ejecución de programas:** Carga de archivos ejecutables en memoria y gestión de su finalización.
- **Operaciones de E/S:** Gestión de dispositivos.
- **Manipulación de archivos:** Lectura, escritura, creación, borrado y gestión de permisos.
- **Comunicaciones:** Intercambio de información entre procesos.

### Servicios para la Eficiencia del Sistema

- **Asignación de recursos:** Gestión de ciclos de CPU, memoria y periféricos.
- **Contabilidad:** Seguimiento del uso de recursos.
- **Detección de errores:** Monitoreo constante de fallos.
- **Protección y Seguridad:** Control de acceso a los recursos.

### Tabla de Resumen de Actividades de Gestión

| GESTIÓN | ACTIVIDADES PRINCIPALES |
|---------|------------------------|
| **PROCESOS** | Creación y borrado de procesos; suspensión y reanudación; provisión de mecanismos para sincronización, comunicación y manejo de interbloqueos (deadlocks). |
| **MEMORIA** | Seguimiento de qué partes de la memoria están en uso; decisión de qué procesos cargar cuando hay espacio; asignación y liberación dinámica de espacio de memoria. |
| **ALMACENAMIENTO** | Abstracción de propiedades físicas en archivos y directorios; soporte de primitivas para manipulación de datos; mapeo de archivos en soportes físicos y realización de copias de seguridad. |

---

# UNIDAD IX: CALIDAD Y DOCUMENTACIÓN

## 9.1 Documentación

> "Un programa de computadora necesita siempre de una documentación que permita a sus usuarios aprender a utilizarlos y mantenerlo."

> "La documentación de un programa se produce para dos fines:"
> 1. "Explicar las características del software y describir cómo utilizarlos." → **Documentación del usuario.**
> 2. "Describir la composición interna del software, de modo que el sistema pueda ser mantenido a lo largo de su ciclo de vida." → **Documentación del sistema.**

**Grupos que necesitan documentación:**
- Programadores → Manual de mantenimiento
- Operadores
- Usuarios → Manual de usuario

> "La documentación sirve para que el código fuente sea más comprensible para el programador o para otros programadores, así como para facilitar futuras modificaciones (mantenimiento)."

### Tipos de Documentación

**Interna:** Se genera en el mismo código y generalmente es mediante comentarios.

**Externa:** Incluye análisis, diagramas de flujo y/o pseudocódigos, manuales de usuario.

### Reglas de la Documentación

> "Asegúrese de que siempre se correspondan los comentarios y el código. Si se hace un cambio importante en el código, asegúrese de que se realiza un cambio similar en el comentario."

---

## 9.2 Eficiencia

> "Objetivo: es hacer un uso óptimo de los recursos del programa."

> "Un sistema eficiente es aquel cuya velocidad es mayor con el menor espacio de memoria ocupada."

> "Hoy día debe existir un compromiso entre legibilidad, modificabilidad y eficiencia, aunque, con excepciones, prevalecerá la legibilidad y facilidad de modificación."

> "La eficiencia de un programa es una medida de cantidad de recursos consumidos por el programa."

**Recursos a optimizar:**
- Tiempo de ejecución
- Almacenamiento (memoria)

### Eficiencia vs Legibilidad (Claridad)

> "En programas grandes la legibilidad suele ser más importante que el ahorro en tiempo y en almacenamiento en memoria."

> "Como norma general, cuando la elección en un programa se debe hacer entre claridad y eficiencia, generalmente se elegirá la claridad o la legibilidad del programa."

---

## 9.3 Calidad de Software

### Definición de Calidad

**Según Crosby (1979):**
> "La primera suposición errónea es que la calidad significa bondad, lujo, brillo o peso. La palabra calidad se utiliza para significar el valor relativo de las cosas. Esta es precisamente la razón por la que debemos definir calidad como conformidad con los requisitos si queremos gestionarla."

**Según Joseph M. Juran (1988):**
> "Calidad consiste en ausencia de deficiencias... Es conveniente estandarizar en una corta definición la palabra calidad como adecuación al uso."

### Calidad de Software

> "La calidad de software es la concordancia con los requisitos funcionales y de rendimiento, con los estándares de desarrollo y con las características implícitas que se espera del software desarrollado profesionalmente."

> "Los requisitos del software son la base de las medidas de calidad. La falta de concordancia con los requisitos es una falta de calidad."

### Modelo de McCall

**Revisión del Producto:**
- **Mantenibilidad:** esfuerzo requerido para localizar y corregir fallas.
- **Flexibilidad:** facilidad de realizar cambios.
- **Testeabilidad:** facilidad para realizar el testing.

**Transición del Producto:**
- **Portabilidad:** esfuerzo requerido para transferir entre distintos ambientes de operación.
- **Reusabilidad:** facilidad de reusar el software en diferentes contextos.
- **Interoperabilidad:** esfuerzo requerido para acoplar el producto con otros sistemas.

**Operación del Producto:**
- **Correctitud:** el grado en el que el producto cumple con su especificación.
- **Confiabilidad:** la habilidad del producto de responder ante situaciones no esperadas.
- **Eficiencia:** el uso de los recursos tales como tiempo de ejecución y memoria de ejecución.
- **Integridad:** protección del programa y sus datos de accesos no autorizados.
- **Usabilidad:** facilidad de operación del producto por parte de los usuarios.

### Corrección de Programas

> "La Corrección es la capacidad de los productos software de realizar exactamente las tareas definidas por su especificación."

### Verificación

> "La verificación formal, implica la construcción de pruebas matemáticas que ayudan a determinar si los programas hacen lo que se suppose han de hacer."

> "La verificación formal funciona bien en programas pequeños, pero es compleja cuando se utiliza en programas grandes."

---

# BIBLIOGRAFÍA

- **Tanenbaum, Andrew.** "Organización de Computadoras". Prentice Hall. 4ta ed.
- **Stallings, William.** "Organización y Arquitectura de Computadores". Prentice Hall. 5ta ed.
- **Norton, Peter.** "Introducción a la Computación", 6ª Edición, McGraw-Hill, 2006.
- **De Giusti, Armando.** "Algoritmos, Datos y Programas, Conceptos Básicos". Editorial Pearson, 2001.
- **Murdocca, Miles y Heuring, Vincent.** "Principios de Arquitectura de Computadoras", Prentice Hall, 2002.
- **Prieto, A.; Lloris, A. y Torres, Juan.** "Introducción a la Informática", 4ª Edición, McGraw-Hill, 2006.
- **Joyanes, Luis.** "Problemas de Metodología de la Programación", McGraw Hill. 1995.
- **Joyanes Aguilar, Luis.** "Fundamentos de Programación. Algoritmos. Estructuras de Datos y Objetos". McGraw-Hill. 3ra. Edición.
- **Lage, Fernando y Cataldi, Zulma.** "Fundamentos de algoritmos y programación". Nueva Librería. 2008.
- **Llamas Bello, César.** "Introducción a la Informática". Ed. Thomson. 2004.
- **Perez Berró, Miriam y Cristina.** "Algoritmos y Programación". Nueva Librería. 2007.
- **Silberschatz, A., Galvin, P. B., y Gagne, G.** "Fundamentos de sistemas operativos" (7.ª ed.). McGraw-Hill.
- **Gustavo López – Ismael Jeder – Augusto Vega.** "Análisis y Diseño de Algoritmos. Implementaciones en C y Pascal". Alfaomega. 2009.
- **Pablo Augusto Sznajdleder.** "Algoritmos a fondo con implementaciones en C y JAVA". Alfaomega. 2012.
- **María Adriana Corona Nakamura – Maria de los Angeles Ancona Valdez.** "Diseño de algoritmos y su codificación en lenguaje C". MacGraw-Hill. 2011.
- **Gladys Noemí Dapozo.** "Apuntes de clase. Algoritmos y Estructuras de Datos I". Universidad Nacional del Nordeste. 2015.

---

*Documento compilado para estudio de examen final - Introducción a la Programación*
*Universidad de la Cuenca del Plata - Facultad de Ingeniería, Tecnología y Arquitectura*
*Ingeniería en Sistemas de Información*