# RESUMEN AMPLIO Y DESARROLLADO DE INTRODUCCIÓN A LA PROGRAMACIÓN
## Guía completa de estudio para Examen Final — basada en el material de cátedra de la Universidad de la Cuenca del Plata

> **Asignatura:** Introducción a la Programación
> **Carrera:** Ingeniería en Sistemas de Información
> **Facultad:** Ingeniería, Tecnología y Arquitectura
> **Cátedra:** Introducción a la Programación

---

# ÍNDICE GENERAL

1. [Conceptos Fundamentales — Informática y Computadora](#tema-1-conceptos-fundamentales--informática-y-computadora)
   - 1.1 Informática: definición, origen y alcances
   - 1.2 Computación: origen etimológico y diferenciación con Informática
   - 1.3 El computador y su clasificación (modo de operación, propósito y potencia)
   - 1.4 Datos, información y el proceso de decisión
   - 1.5 Sistema y Sistema de Información
   - 1.6 Evolución del Hardware y del Software
   - 1.7 Las cinco generaciones de computadoras

2. [Representación de la Información en Computadoras](#tema-2-representación-de-la-información-en-computadoras)
   - 2.1 Concepto de BIT y BYTE
   - 2.2 Unidades de medida de almacenamiento
   - 2.3 Sistemas numéricos (decimal, binario y hexadecimal)
   - 2.4 Teorema Fundamental de la Numeración
   - 2.5 Conversiones entre sistemas
   - 2.6 Operaciones aritméticas en distintos sistemas

3. [Algoritmos y Resolución de Problemas](#tema-3-algoritmos-y-resolución-de-problemas)
   - 3.1 Concepto y origen histórico del término "algoritmo"
   - 3.2 Características fundamentales de los algoritmos
   - 3.3 Fases en la resolución de un problema con computadora
   - 3.4 Herramientas de programación: diagramas de flujo y pseudocódigo

4. [Datos, Tipos de Datos y Operadores](#tema-4-datos-tipos-de-datos-y-operadores)
   - 4.1 Tipos de datos simples y compuestos
   - 4.2 Operadores: aritméticos, relacionales y lógicos

5. [Programación Estructurada](#tema-5-programación-estructurada)
   - 5.1 Concepto y características
   - 5.2 Teorema de Böhm y Jacopini
   - 5.3 Estructuras de control: secuenciales, selectivas y repetitivas
   - 5.4 Centinelas, banderas y estructuras anidadas

6. [Estructuras de Datos — Arreglos](#tema-6-estructuras-de-datos--arreglos)
   - 6.1 Concepto de estructura de datos
   - 6.2 Arreglos unidimensionales (vectores)
   - 6.3 Arreglos bidimensionales (matrices)
   - 6.4 Operaciones y algoritmos típicos sobre arreglos

7. [Cadenas de Caracteres](#tema-7-cadenas-de-caracteres)
   - 7.1 Definición y características
   - 7.2 Operaciones con cadenas (entrada, salida, asignación, comparación)

8. [Sistemas Operativos](#tema-8-sistemas-operativos)
   - 8.1 Definición, propósito y funciones
   - 8.2 Componentes de un sistema informático
   - 8.3 Arquitectura, multiprocesamiento y modos de operación
   - 8.4 Modelo de capas
   - 8.5 Servicios y actividades de gestión del sistema operativo

---

# TEMA 1: CONCEPTOS FUNDAMENTALES — INFORMÁTICA Y COMPUTADORA

## 1.1 Informática: definición, origen y alcances

La **Informática** es una disciplina cuyo término surge en **Francia en 1962** como síntesis de las palabras *Información* y *Automática*, y como traducción del inglés *data processing* (procesamiento de datos). Esta definición se encuentra formalizada en el material de cátedra de la UCP:

> "Conjunto de conocimientos científicos y técnicas que hacen posible el tratamiento automático y racional de la información por medio de computadoras." — *Unidad I — Teoría, UCP, pág. 1*

En esta definición se destacan dos términos que no pueden confundirse:

- **Tratamiento automático:** se refiere a que son las propias máquinas (las computadoras) las que realizan las tareas de captura, proceso y presentación de la información, sin la intervención manual del operador paso a paso.
- **Tratamiento racional:** se refiere a que todo el proceso está regulado por una **secuencia de instrucciones (programa)** que sigue el razonamiento humano previamente codificado.

Para comprender plenamente qué es la Informática, es imprescindible conocer cuatro aspectos fundamentales:

1. Las características técnicas de las computadoras y sus componentes asociados (periféricos).
2. Los distintos tipos de información y datos que se manejarán (sistemas de representación, archivos y bases de datos).
3. Los procesos y métodos aplicados a la información o a los datos (programas).
4. Los sistemas de comunicación que permitirán tratar la información a distancia y compartirla de forma confiable (redes de comunicación de datos).

### Importancia social de la Informática

> "En menos de 75 años de constante desarrollo tecnológico hayamos pasado de aquellos primeros computadores de tamaños descomunales (MARK I, MARK II, ENIAC, etc.) y de uso exclusivo para investigación científica o militar, a computadores que pueden colocarse fácilmente en la palma de la mano, fáciles de manipular, por lo que cualquier persona lo puede utilizar y para diversos propósitos." — *Unidad I — Teoría, pág. 2*

La Informática tiene como objetivo principal **proporcionar información en forma automatizada**. Esta información confiable, precisa y oportuna permite a empresas y organizaciones tomar mejores decisiones, logrando eficientemente sus objetivos.

---

## 1.2 Computación: origen etimológico y diferenciación con Informática

El término **computación** tiene su origen en el vocablo en latín ***computatio***, que permite abordar la noción de cómputo como cuenta o cálculo. Aunque se usa generalmente como sinónimo de informática, conviene diferenciarlos:

- En los países de habla inglesa se utiliza "**Computación**" (*Computing*).
- En gran parte de Europa y en nuestra región se utiliza "**Informática**".

> "Si hubiera que diferenciar los términos, *Computación* hace referencia directa a procesos numéricos, es decir cálculos, lo que sea computable, mientras que *Informática* está más relacionada con la aplicación de las tecnologías de la computación." — *Unidad I — Teoría, pág. 2*

---

## 1.3 El computador y su clasificación

### Definición de computador

> "Una máquina compuesta de elementos físicos (hardware), en su mayoría de origen eléctrico-electrónico, capaz de realizar una gran variedad de trabajos a gran velocidad y con gran precisión." — *Unidad I — Teoría, pág. 2*

Un computador está formado por un conjunto de **componentes electrónicos** que por sí mismos no son capaces de realizar demasiadas funciones. Estos componentes necesitan de otros componentes no físicos — los **programas (software)** — para ponerse en funcionamiento. Para que los componentes electrónicos sean capaces de funcionar y realizar un proceso determinado, es necesario ejecutar un conjunto de **órdenes o instrucciones**. Estas instrucciones, ordenadas y agrupadas de forma adecuada, constituyen un **programa**.

> Sin embargo, un programa no funciona por sí solo. El componente que falta — y que también es un componente software — es el **sistema operativo**, capaz de hacer que los programas procesen información (datos) sobre los componentes electrónicos del computador.

### Clasificación de las computadoras

#### Según su modo de operación

| Tipo           | Descripción                                                                                                                                                                                                                                                            |
|----------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Digitales**  | Procesan datos representados por **señales discretas** que solo pueden tomar valores enteros. Funcionan secuencialmente, instrucción por instrucción.                                                                                                                  |
| **Analógicas** | Procesan datos representados por **señales físicas** (eléctricas, generalmente) proporcionales a los valores de las variables (tensión, intensidad, presión). Se utilizan para resolver ecuaciones matemáticas (generalmente ecuaciones diferenciales) por simulación. |
| **Híbridas**   | Combinan características de las dos anteriores. Emplean partes digitales para los cálculos de precisión y partes analógicas para cálculos que no requieran precisión. **Ejemplo:** computadoras que realizan el cálculo de trayectorias de vehículos espaciales.       |

> "Mientras que las computadoras digitales funcionan secuencialmente, instrucción por instrucción, las analógicas actúan de manera simultánea por lo que pueden resolver cualquier problema rápidamente, pero son propensas a errores, que pueden llegar hasta el 1 %." — *Unidad I — Teoría, pág. 3*

#### Según sus propósitos

- **De propósito general:** Pueden ser usadas en cualquier tipo de proceso de datos, tales como gestión administrativa, cálculo científico o cálculos técnicos.
- **De propósito específico:** Se construyen para una aplicación concreta (control de horno, control de tráfico aéreo, videojuegos, guía de trayectoria de misiles, etc.). Se caracterizan porque ejecutan uno o muy pocos programas. Las unidades de entrada y salida están perfectamente adaptadas a las aplicaciones específicas (por ejemplo, en robots las entradas suelen ser sensores o detectores y las salidas servomotores o motores de paso, como los del *Curiosity* que visitó el planeta Marte).

#### Según su potencia

- **Supercomputadoras:** Se distinguen por su velocidad. Son de longitud de palabra grande (64 bits), algunas pueden operar con vectores de datos (procesadores vectoriales) y están constituidas por varios procesadores trabajando en paralelo. Se utilizan para realizar cálculos a gran velocidad con grandes cantidades de datos. Aplicación típica: **predicciones meteorológicas**.

  *Ejemplos concretos mencionados en el material:*
  - **Tianhe-2 / Milky Way-2:** Supercomputadora desarrollada por la Universidad Nacional de Tecnología de Defensa de China (NUDT) y la empresa Inspur. Está equipada con 16.000 nodos, cada uno con dos procesadores Intel Xeon IvyBridge E5-2692 y tres Intel Xeon Phi 31S1P, para un total de **3.120.000 núcleos**. Rendimiento de 33,86 petaFLOPS. Capacidad de almacenamiento de 12,4 PB. Costo estimado entre 200 y 300 millones de dólares. Sistema operativo: Kylin Linux.
  - **Cray Titan:** Cray XK7 creada por Cray Inc. Equipada con CPUs AMD x86-64 Opteron 6274 de 16 núcleos y GPUs Nvidia Tesla K20. Pico teórico de 24,8 petaFLOPS.

- **Macrocomputadoras (Mainframes):** De uso general, con amplias posibilidades de procesamiento, memoria y unidades de E/S. Requieren instalaciones especiales (aire acondicionado, suelo elevado, sistemas especiales de seguridad). Son utilizadas por entidades bancarias, empresas de transporte aéreo e instituciones gubernamentales. Procesan grandes cantidades de datos y pueden ser utilizadas concurrentemente por una gran cantidad de usuarios conectados a través de redes. **Ejemplo actual:** IBM z Systems.

- **Minicomputadoras:** Surgieron como consecuencia de abaratar los costos de los mainframes con prestaciones disminuidas. Son ordenadores con rendimiento y potencia intermedia entre un mainframe y un microordenador, capaces de permitir el acceso a múltiples usuarios. Los usuarios acceden a través de un terminal o un PC con tarjeta de red, conectados por cables.

- **Microcomputadoras:** Dispositivos de computación de sobremesa o portátil que utilizan un microprocesador como unidad central de procesamiento (CPU). Los más comunes son las PC, notebook, computadoras domésticas y computadoras para la pequeña empresa. Reciben ese nombre porque poseen uno o varios (pocos) circuitos integrados que realizan las operaciones de la **Unidad de Control (UC)** y la **Unidad Aritmético-Lógica (UAL)**. **El prefijo *micro* hace referencia al tamaño de la CPU y no a las prestaciones de la misma.**

---

## 1.4 Datos, información y el proceso de decisión

### Dato

Cada objeto en el universo posee **datos** inmersos en él. Como seres humanos poseemos innumerables datos: peso, altura, color del cabello, edad. Hasta un simple objeto como una piedra tiene peso, ancho, altura y nivel de aspereza.

> "Un dato es una representación de un objeto del mundo real mediante la cual se puede modelar aspectos de un problema que se desea resolver con un programa en una computadora." — *Unidad I — Teoría, pág. 7*

Un dato está formado por uno o varios **caracteres**. Un carácter es cualquier símbolo numérico, alfabético o especial que se emplea en la escritura y en el cálculo:

- **Numéricos:** 0, 1, 2, ..., 9
- **Alfabéticos:** a, b, c, ..., z, A, B, C, ..., Z
- **Especiales:** *, /, +, #, ...
- **De control:** salto de línea, fin de archivo (EOF), ...

**Tipos básicos de datos:**
- **Numéricos:** formados exclusivamente por dígitos. Ej.: 123, 33.420.
- **Alfabéticos:** formados exclusivamente por letras del alfabeto. Ej.: Ana, x, Altura.
- **Alfanuméricos:** formados por caracteres numéricos, alfabéticos y especiales. Ej.: Valor12, cont5, Lavalle 70.

### Información

El matemático estadounidense **Claude E. Shannon** es el creador de la **teoría moderna de la información**. De acuerdo con él:

> "La información es todo lo que reduce la incertidumbre entre varias alternativas posibles. Son los datos que necesitamos conocer para tomar decisiones de manera más efectiva." — *Unidad I — Teoría, pág. 7*

Algunos autores definen información como el **"conjunto de símbolos con los que se representan convencionalmente hechos, objetos e ideas"**. Este enfoque es más material y podría llevar a pensar que cualquier conjunto de símbolos es información, aunque no tenga sentido (por ejemplo, un archivo de datos de alumnos almacenado en el disco rígido).

Desde la Informática resulta más pertinente considerar a la información como **una realización del conocimiento**, conocimiento como objeto, aunque unido a los símbolos del mensaje que soporta la información. La computadora trata solo con la parte física de los símbolos: **la representación de la información**. Cuando se dice que una computadora procesa información se debe entender que manipula las cadenas de símbolos que portan la información. Es decir, recibe como entrada una representación simbólica de ciertos datos de un problema y proporciona como producto cierta secuencia de símbolos que, convenientemente interpretada, dará la solución del problema.

### Proceso de información

```
DATOS DEL PROBLEMA → PROCESO INFORMÁTICO → SOLUCIÓN
(Símbolos de entrada)              (Símbolos de salida)
```

En el contexto genérico de procesamiento de información, se denomina **dato** a la información de entrada e **información** a la salida o resultado del procesamiento.

### Proceso de decisión

> "El conocimiento o información obtenida en el procesamiento se utiliza para tomar decisiones con vistas a un accionar concreto. Esta es la importancia que tiene la Informática en la actualidad: permite obtener información confiable, precisa y oportuna que permitirá tomar mejores decisiones." — *Unidad I — Teoría, pág. 8*

---

## 1.5 Sistema y Sistema de Información

### Sistema

Del latín ***systema***, un sistema es un **módulo ordenado de elementos que se encuentran interrelacionados y que interactúan entre sí**.

> "Un sistema es un conjunto de partes o elementos organizadas y relacionadas que interactúan entre sí para lograr un objetivo. Los sistemas reciben (entrada) datos, energía o materia del ambiente y proveen (salida) información, energía o materia." — *Unidad I — Teoría, pág. 8*

### Sistema de Información

> "Un sistema de información se puede definir técnicamente como un conjunto de componentes relacionados que recolectan (o recuperan), procesan, almacenan y distribuyen información para apoyar la toma de decisiones y el control en una organización." — *Unidad I — Teoría, pág. 9*

**Según Peralta (2008):**

> "Conjunto de elementos que interactúan entre sí con el fin de apoyar las actividades de una empresa o negocio. Teniendo muy en cuenta el equipo computacional necesario para que el sistema de información pueda operar y el recurso humano que interactúa con el Sistema de Información, el cual está formado por las personas que utilizan el sistema."

Un sistema de información realiza **cuatro actividades básicas**: **entrada, almacenamiento, procesamiento y salida de información**.

---

## 1.6 Evolución del Hardware y del Software

### Hardware

> "Se refiere a la parte FÍSICA de la computadora (HARD significa *duro*), es decir, al conjunto de partes y piezas que se ensamblan para conformar lo que las personas llaman computadoras y demás dispositivos. Se utilizará el término para generalizar *todo aquello que se puede ver, palpar y comprobar su estructura física*." — *Unidad I — Teoría, pág. 9*

### Software

> "SOFT significa *blando*. Software es el conjunto de PROGRAMAS que controlan la computadora y la forma en la que ella trabaja. El componente de software fundamental que se encuentra a disposición del usuario es el sistema operativo." — *Unidad I — Teoría, pág. 9*

---

## 1.7 Las cinco generaciones de computadoras

Es difícil señalar con exactitud el final de una generación y el inicio de otra; sin embargo, los grandes cambios tecnológicos que tuvieron lugar en la segunda mitad del siglo XX, especialmente en los campos de la **microelectrónica** y las **telecomunicaciones**, son los que marcan el inicio y el fin de cada una de ellas. Otro elemento que permite distinguir entre generaciones son los avances en la programación y el desarrollo de los sistemas operativos, así como los dispositivos de almacenamiento masivo de información. **El software ha evolucionado a la par del hardware.**

### Primera Generación (finales de los años 40' a 1958)
- Computadoras construidas con **relevadores electromecánicos** o **tubos de vacío**.
- Sumamente grandes, consumían gran cantidad de electricidad, generaban mucho calor y eran muy lentas. Eran máquinas costosas.
- Uso exclusivo del **lenguaje de máquina**.
- Se usaban **tarjetas perforadas** para entrar los datos y los programas.
- Usaban **cilindros magnéticos** para almacenar información e instrucciones internas.
- Se comenzó a utilizar el **sistema binario** para representar los datos.
- **Método de explotación:** ejecución de trabajos en forma secuencial en tres tiempos: 1) Perforación del programa en tarjetas o cintas de papel; 2) Ejecución del programa; 3) Impresión de los resultados.

### Segunda Generación (finales de los 50' a mediados de los 60')
- Se incorpora el **transistor**, más rápido, pequeño y confiable que el tubo al vacío. *200 transistores podían acomodarse en la misma cantidad de espacio que un tubo al vacío.*
- Usaban pequeños **anillos magnéticos** para almacenar información e instrucciones.
- En 1954, **John Bardee, Walter Brattain y William Shockley**, de los Laboratorios Bell, construyeron la primera computadora transistorizada.
- Se desarrollaron nuevos lenguajes de programación como **COBOL** y **FORTRAN**, comercialmente accesibles.
- **Método de explotación:** procesamiento en lotes. Se utiliza un ordenador auxiliar para gestión de entradas y salidas.
- Aplicaciones típicas: sistemas de reservaciones de líneas aéreas, control del tráfico aéreo y simulaciones de propósito general.
- La Marina de los Estados Unidos desarrolla el primer simulador de vuelo, **"Whirlwind I"**.
- Surgieron las **minicomputadoras** y los **terminales a distancia**.
- Se comenzó a disminuir el tamaño de las computadoras.

### Tercera Generación (1964 hasta 1971)
- Se desarrollan los **circuitos integrados** para procesar información. El circuito consta de muchos elementos electrónicos (resistencias, condensadores, diodos y transistores) que se colocan sobre una pastilla de silicio y se diseñan con un propósito definido.
- Se desarrollan los **"chips"** para almacenar y procesar la información (piezas de silicio que contienen componentes electrónicos en miniatura llamados semiconductores).
- El ordenador **IBM-360** dominó las ventas desde su presentación en 1965.
- Surge la **multiprogramación**: varios programas se procesan simultáneamente en una única unidad central.
- Surge el **teleprocesamiento**: varias terminales remotas tienen acceso a una única unidad central.
- **Emerge la industria del software.**
- Se crean los lenguajes **Basic** y **Pascal**.
- Se incorporan los **sistemas operativos**.
- Las computadoras se tornan más pequeñas, más ligeras y más eficientes. Consumían menos electricidad y generaban menos calor.

### Cuarta Generación (1971 a 1988)
> "El circuito integrado marca el principio de la miniaturización en la computación." — *Unidad I — Teoría, pág. 12*

- Marcada por la aparición, en 1971, del **primer microprocesador** fabricado por la empresa **Intel Corporation** (Silicon Valley). El microprocesador (chip) de 4 bits se conoce como **"4004"**.
- Se reemplaza la memoria de anillos magnéticos por la **memoria de chips de silicio**.
- Se desarrollan las **microcomputadoras**, las computadoras personales o PC.
- Se desarrollan las **supercomputadoras**.
- **Apple** marca el rumbo en el desarrollo de las computadoras de escritorio de interfaz gráfica: en 1983 presenta a Lisa y un año después produce la **Macintosh**, con sistema operativo de ambiente gráfico y ratón (mouse).
- Se crean las **redes de transmisión de datos** (telemática).
- Los lenguajes de alto nivel se vuelven más complejos.
- El sistema operativo **MS-DOS** de Microsoft se instala en la mayor parte de las PCs.
- Se crean las **memorias virtuales**, aparecen los **paquetes integrados de software** y surgen los **videojuegos**.
- **Método de explotación:** procesamiento distribuido, utilización de redes de microcomputadoras o PC.

### Quinta Generación (1988 a la actualidad)
- Aparece la **microelectrónica**, el software para actividades profesionales asistidas por computadora, la estructura **cliente-servidor**, los lenguajes que integran objetos, los **sistemas expertos**, la **robótica** y la **inteligencia artificial**.
- Surgen las **redes neuronales**, la **teoría del caos**, las **curvas fractales**, las **fibras ópticas**, las telecomunicaciones y los satélites.
- En 1982 **Seymour Cray** crea la primera **supercomputadora con capacidad de procesamiento en paralelo**.
- En el mismo año, el gobierno japonés anuncia el proyecto de "inteligencia artificial" para que las computadoras puedan reconocer voz e imagen y se comuniquen en lenguaje natural.
- Una de las principales características de esta generación es la **simplificación y miniaturización del ordenador**, además de mejor desempeño y mayor capacidad de almacenamiento.
- Se sustituyen lenguajes de alto nivel (COBOL, FORTRAN) por lenguajes con mayor capacidad para manejar símbolos y mayores recursos, como **LISP** y **PROLOG**.

---

# TEMA 2: REPRESENTACIÓN DE LA INFORMACIÓN EN COMPUTADORAS

## 2.1 Concepto de BIT y BYTE

En el mundo de las computadoras la información es **digital**, es decir, está constituida por unidades contables (dígitos) que pueden subdividirse. Una computadora no entiende palabras, cifras numéricas, imágenes, notas musicales o letras del alfabeto. **Solo es capaz de digerir la información que se ha dividido en bits.**

> "Un bit o dígito binario, es la unidad más pequeña de información que puede procesar una computadora. Puede tener uno de dos valores: 0 ó 1. Representa la información correspondiente a la ocurrencia de un suceso de entre dos posibilidades distintas: prendido o apagado, abierto o cerrado, blanco o negro." — *Unidad II — Teoría, pág. 1*

Si imaginamos el interior de una computadora como una colección de microscópicos conmutadores ON/OFF, como si fueran lámparas eléctricas, entenderemos por qué la información se procesa bit a bit. Cada conmutador puede estar prendido o apagado, indicando dos posibles estados: **0 o 1**. Este código sencillo permite transmitir información. Por ejemplo, si una lámpara prendida en la puerta de una habitación significa "no se puede entrar", estaremos recibiendo un mensaje perfectamente definido. Una sola lámpara permite codificar **dos** informaciones distintas.

Con **dos lámparas** podríamos codificar **cuatro** (4 = 2²) situaciones distintas:
- a) las dos lámparas están apagadas (0, 0)
- b) la primera está encendida y la segunda apagada (1, 0)
- c) la primera está apagada y la segunda encendida (0, 1)
- d) las dos están encendidas (1, 1)

Una colección de **8 bits**, llamada **byte**, puede representar **256 mensajes diferentes** (256 = 2⁸). Esta codificación permite representar, por ejemplo, las letras del alfabeto, los dígitos decimales y símbolos especiales.

> "Un byte es el número de bits necesarios para almacenar un carácter. Este número depende del código utilizado por la computadora, siendo generalmente 8, por lo que habitualmente byte se utiliza como sinónimo de 8 bits." — *Unidad II — Teoría, pág. 4*

### Ejemplo de codificación
La letra **A** corresponde al decimal **65** y se representa internamente con 8 bits: el primero y el último prendidos, los restantes apagados → **01000001**.

### Las computadoras reducen toda la información a ceros y unos
Representan todos los datos, procesos e información con el **código binario**, un sistema que denota todos los números con combinaciones de dos dígitos: el 0 y el 1. El potencial de la computadora se basa en sólo dos estados electrónicos: encendido y apagado. Las características físicas permiten combinar estos dos estados para representar letras, números y colores.

---

## 2.2 Unidades de medida de almacenamiento

Para medir longitudes se usan los metros, para medir capacidad los litros, para medir el peso los gramos y el tiempo en horas, minutos y segundos. **Para medir la capacidad de almacenamiento de información se utilizan los bytes.** La capacidad de almacenamiento de una computadora o de un soporte de información (disco rígido, CD, pendrive) se mide en bytes. Como es una unidad relativamente pequeña, se utilizan múltiplos (las denominaciones derivan del Sistema Internacional de Unidades):

| Medida           | Equivalencia                              | Ejemplo                                                                                           |
|------------------|-------------------------------------------|---------------------------------------------------------------------------------------------------|
| 1 Byte           | 8 bits                                    | Una letra, un número o un símbolo                                                                 |
| 1 Kilobyte (KB)  | 1024 bytes = 2¹⁰ bytes                    | Un archivo de texto, 20 KB                                                                        |
| 1 Megabyte (MB)  | 1024 KB = 2²⁰ bytes = 1.048.576 bytes     | Un archivo mp3, 3 MB                                                                              |
| 1 Gigabyte (GB)  | 1024 MB = 2³⁰ bytes = 1.073.741.824 bytes | Una película en DivX, 1 GB                                                                        |
| 1 Terabyte (TB)  | 1024 GB = 2⁴⁰ bytes                       | 800 películas, 1 TB                                                                               |
| 1 Petabyte (PB)  | 1024 TB = 2⁵⁰ bytes                       | Google procesa alrededor de 24 Petabytes de información por día                                   |
| 1 Exabyte (EB)   | 1024 PB = 2⁶⁰ bytes                       | El tráfico anual en 2015 se estima en 2021 exabytes                                               |
| 1 Zettabyte (ZB) | 1024 EB = 2⁷⁰ bytes                       | Según Cisco, el tráfico total de datos en Internet en 2016 superaría por primera vez el zettabyte |
| 1 YottaByte (YB) | 1024 ZB = 2⁸⁰ bytes                       | No existe ejemplo real                                                                            |

> "Se utiliza el factor multiplicador 1024 en lugar de 1000 por ser la potencia de 2 más próxima a 1000, cuestión importante desde el punto de vista electrónico." — *Unidad II — Teoría, pág. 5*

---

## 2.3 Sistemas numéricos (decimal, binario y hexadecimal)

El estudio de las computadoras y del procesamiento de datos requiere algún conocimiento de los sistemas numéricos, ya que constituyen la base de todas las transformaciones de información que ocurren en el interior de la computadora. Los sistemas numéricos que interesa conocer son:

- **Sistema binario:** Compuesto por los símbolos **1 y 0**. La computadora opera en binario porque sus componentes físicos pueden representar solamente dos estados: apagado/prendido, abierto/cerrado, magnetizado/no magnetizado, etc. A estos estados se les asigna el valor 1 ó 0.
- **Sistema decimal:** Compuesto por los símbolos **0 al 9**, es el sistema numérico que utilizamos a diario.
- **Sistema hexadecimal:** Con **16 símbolos**, ofrece la posibilidad de comprimir los números binarios para hacerlos más sencillos de tratar.

### Sistema decimal
> "El factor más importante en el desarrollo de la ciencia y la matemática fue la invención del sistema decimal de numeración. Este sistema utiliza diez símbolos: 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, denominados generalmente 'cifras decimales'. Quizás deriva de la cantidad de dedos de las manos que se puede utilizar como un ábaco primitivo." — *Unidad II — Teoría, pág. 6*

### Sistema binario
> "El sistema numérico binario (de base 2) usa solamente dos símbolos diferentes, 0 y 1, que significan 'ninguna unidad' y 'una unidad' respectivamente. A diferencia del sistema decimal, el valor relativo de los dígitos binarios a la izquierda del dígito menos significativo aumenta en una potencia de dos cada vez, en lugar de hacerlo en potencias de diez." — *Unidad II — Teoría, pág. 7*

**Valores de posición (parte entera):** 2⁴, 2³, 2², 2¹, 2⁰ (de derecha a izquierda).
**Valores de posición (parte fraccionaria):** 2⁻¹, 2⁻², 2⁻³, 2⁻⁴ (de izquierda a derecha).

**Ejemplo completo:** el número binario **101101,11** se descompone como:
= 1×2⁵ + 0×2⁴ + 1×2³ + 1×2² + 0×2¹ + 1×2⁰ + 1×2⁻¹ + 1×2⁻²
= 32 + 0 + 8 + 4 + 0 + 1 + 0,5 + 0,25
= **45,75** en el sistema decimal.

> "Para evitar confusiones, cuando se emplean varios sistemas de notación, se acostumbra encerrar cada número entre paréntesis y escribir la base como subíndice. Por ejemplo: (101101,11)₂, (45,75)₁₀, (2C87)₁₆." — *Unidad II — Teoría, pág. 7*

### Sistema hexadecimal
> "Los números binarios de gran magnitud consisten en largas series de ceros y unos, que son difíciles de interpretar y manejar. Como un medio conveniente para representar esos números binarios de gran magnitud se utiliza el sistema numérico hexadecimal (de base 16). Cada dígito hexadecimal representa cuatro dígitos binarios." — *Unidad II — Teoría, pág. 8*

La notación hexadecimal requiere 16 símbolos. Como el sistema decimal solo proporciona diez símbolos (0 a 9), se necesitan seis adicionales: **A, B, C, D, E, F**. La lista completa es: **0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F** (en orden ascendente de valor).

### Tabla de equivalencias (decimal, hexadecimal, binario)

| Decimal | Hexadecimal | Binario |
|---------|-------------|---------|
| 0       | 0           | 0000    |
| 1       | 1           | 0001    |
| 2       | 2           | 0010    |
| 3       | 3           | 0011    |
| 4       | 4           | 0100    |
| 5       | 5           | 0101    |
| 6       | 6           | 0110    |
| 7       | 7           | 0111    |
| 8       | 8           | 1000    |
| 9       | 9           | 1001    |
| 10      | A           | 1010    |
| 11      | B           | 1011    |
| 12      | C           | 1100    |
| 13      | D           | 1101    |
| 14      | E           | 1110    |
| 15      | F           | 1111    |
| 16      | 10          | 10000   |
| 17      | 11          | 10001   |
| 18      | 12          | 10010   |
| 19      | 13          | 10011   |
| 20      | 14          | 10100   |
| 21      | 15          | 10101   |
| 22      | 16          | 10110   |
| 23      | 17          | 10111   |
| 24      | 18          | 11000   |
| 25      | 19          | 11001   |
| 26      | 1A          | 11010   |
| 27      | 1B          | 11011   |
| 28      | 1C          | 11100   |
| 29      | 1D          | 11101   |
| 30      | 1E          | 11110   |
| 31      | 1F          | 11111   |

> "Nótese que al alcanzarse el número decimal 16, se terminan los símbolos hexadecimales y se coloca un '1 de acarreo' delante de cada símbolo hexadecimal en el segundo ciclo, que abarca los números decimales de 16 a 31." — *Unidad II — Teoría, pág. 8*

---

## 2.4 Teorema Fundamental de la Numeración

Supongamos una cantidad expresada en un sistema cuya base es **B**, y representamos por **Xᵢ** cada uno de los dígitos que contiene dicha cantidad. El subíndice indica la posición del dígito con respecto a la coma decimal: hacia la izquierda se numera desde 0 en adelante, de 1 en 1; hacia la derecha se enumera desde -1 con incremento -1.

> "El Teorema Fundamental de la Numeración relaciona una cantidad expresada en cualquier sistema de numeración, con la misma cantidad expresada en el sistema decimal:" — *Unidad II — Teoría, pág. 9*

**Fórmula general:**
N = ... + X₄ × B⁴ + X₃ × B³ + X₂ × B² + X₁ × B¹ + X₀ × B⁰ + X₋₁ × B⁻¹ + X₋₂ × B⁻² + X₋₃ × B⁻³ + X₋₄ × B⁻⁴ + ...

**Ejemplo:** 201,1₃ (base 3) representa:
201,1 = 2 × 3² + 0 × 3¹ + 1 × 3⁰ + 1 × 3⁻¹
= 2 × 9 + 0 + 1 + 0,333 = **19,333** (decimal)

---

## 2.5 Conversiones entre sistemas

### a) Binario a decimal
Se aplica el Teorema Fundamental: se suman los productos de todos los valores posicionales por el número que ocupa la posición. La suma de los productos = 8 + 4 + 0 + 1 + 0 + 0,25 = **13,25** (decimal).

> "Recuerde, el valor posicional es la base del sistema elevada al número de la posición que ocupa el número." — *Unidad II — Teoría, pág. 10*

### b) Hexadecimal a decimal
Se multiplica el número representado por el valor posicional que le corresponde y se suman los resultados.

**Ejemplo:** AE1B₁₆ = A × 16³ + E × 16² + 1 × 16¹ + B × 16⁰
= 10 × 4096 + 14 × 256 + 1 × 16 + 11 × 1
= 40.960 + 3.584 + 16 + 11
= **44.571** (decimal)

### c) Decimal a binario
Para cambiar de base decimal a cualquier otra base se divide el número que se quiere convertir por la base del sistema al que se quiere cambiar. Los resultados que se obtengan en el cociente deben seguir dividiéndose hasta que el resultado sea menor que la base. Los residuos de todas las divisiones en orden progresivo se toman **de derecha a izquierda** para conformar el número resultante.

**Ejemplo:** Convertir el número decimal **131** a binario:

| División | Cociente | Residuo |
|----------|----------|---------|
| 131 ÷ 2  | 65       | 1       |
| 65 ÷ 2   | 32       | 1       |
| 32 ÷ 2   | 16       | 0       |
| 16 ÷ 2   | 8        | 0       |
| 8 ÷ 2    | 4        | 0       |
| 4 ÷ 2    | 2        | 0       |
| 2 ÷ 2    | 1        | 0       |
| 1 ÷ 2    | 0        | 1       |

Ordenamos los restos del último al primero: **10000011**.

**Conversión de la parte fraccionaria (decimal a binario):** Se multiplica N y cada parte fraccionaria sucesiva por la base (2 en este caso), observando la parte entera del producto.

**Ejemplo:** Convertir **0,5821** a binario:

| Multiplicación      | Parte entera |
|---------------------|--------------|
| 0,5821 × 2 = 1,1642 | 1            |
| 0,1642 × 2 = 0,3284 | 0            |
| 0,3284 × 2 = 0,6568 | 0            |
| 0,6568 × 2 = 1,3136 | 1            |
| 0,3136 × 2 = 0,6272 | 0            |

N = 0,5821 es equivalente a **(0,10010)₂** (aproximadamente).

### d) Decimal a hexadecimal
El mecanismo de conversión es el mismo, pero dividiendo por **16**. Para convertir una fracción decimal a su equivalente hexadecimal se aplica el mismo algoritmo, con base 16.

### e) Binario a hexadecimal
Se divide el número binario en **grupos de cuatro dígitos binarios**, comenzando desde la derecha, y se reemplaza cada grupo por el correspondiente símbolo hexadecimal. Si el grupo de la extrema izquierda no tiene cuatro dígitos, se deben agregar ceros hasta completar 4 dígitos.

**Ejemplo:** (111110011011010011)₂ = 0011 / 1110 / 0110 / 1101 / 0011 = **(3E6D3)₁₆**

### f) Hexadecimal a binario
Se reemplaza cada símbolo hexadecimal por el correspondiente grupo de cuatro dígitos binarios, y se descartan los ceros innecesarios.

**Ejemplo:** (6C4F2E)₁₆ = 0110/1100/0100/1111/0010/1110 = **(11011000100111100101110)₂**

---

## 2.6 Operaciones aritméticas en distintos sistemas

> "Las reglas de la aritmética son las mismas en todos los sistemas numéricos de posiciones de valor relativo. Por ello, basta sólo recordar las reglas correspondientes de la aritmética decimal para poder efectuar operaciones aritméticas con números de cualquier otra base." — *Unidad II — Teoría, pág. 12*

En la computadora se implementa la operación de suma mediante **circuitos lógicos digitales combinatorios**.

### Suma binaria
Sumamos dos dígitos contando los valores de ambos en orden correlativo, o memorizando la suma de los dígitos mediante una tabla. Cuando la suma de los dos dígitos excede los símbolos disponibles en la notación, se lleva un **1 a la posición de dígito inmediatamente superior**.

**Reglas de suma binaria:**
- 0 + 0 = 0
- 0 + 1 = 1
- 1 + 0 = 1
- 1 + 1 = 10 (es decir, 0 con acarreo de 1) — *se lee "uno, cero"*

**Tabla de sumar binaria:**

| + | 0 | 1  |
|---|---|----|
| 0 | 0 | 1  |
| 1 | 1 | 10 |

**Ejemplos típicos:**
- *Suma sencilla sin acarreos:* 10011 + 11 = 10110
- *Suma con acarreo:* 001001 + 110011 = 111100
- *Suma con varios acarreos:* 00111011 (59) + 00100011 (35) = 01011110 (94)

### Resta binaria
**Reglas básicas:**
- 0 - 0 = 0
- 0 - 1 = 1 (con acarreo negativo de 1, es decir, 10 – 1 = 1)
- 1 - 0 = 1
- 1 - 1 = 0

**Ejemplo paso a paso de 101 – 011:**
- Columna derecha: 1 – 1 = 0
- Columna central: se toma prestado un 1 de la siguiente columna (queda en 0 y da lugar a 10 en la columna central). Luego, 10 – 1 = 1.
- Columna izquierda: 0 – 0 = 0
- Resultado: **010**

### Resta binaria por complemento
> "Este es el método más eficiente para realizar sustracciones, y consiste en sumar al minuendo el complemento del sustraendo. Luego, la unidad que excede la longitud del minuendo, se elimina de la izquierda y se suma a la cifra de las unidades. (Prestar atención siempre a las posiciones decimales)." — *Unidad II — Teoría, pág. 14*

**Pasos:**
1. Si la cantidad de dígitos del sustraendo es menor que la del minuendo, se completa con ceros a la izquierda de la parte entera y a la derecha de la parte decimal (encolumnar por la coma).
2. Se halla el complemento del sustraendo, restando este valor del máximo valor binario con la misma longitud que el minuendo. En el sistema binario, el complemento también puede hallarse **cambiando cada dígito del sustraendo por su opuesto** (1 → 0, 0 → 1).
3. Se suma al minuendo el complemento del sustraendo.
4. Se elimina el 1 de la izquierda y se suma encolumnado con el último dígito de la cifra, sin importar la coma decimal.

**Ejemplo completo (100011,101 – 10101):**
- a) Se completa el sustraendo: `000101,000`
- b) Complemento: `111111,111 – 000101,000 = 111010,111`
- c) Suma del complemento al minuendo: `100011,101 + 111010,111 = 1001110,100`
- d) Se elimina el 1 de la izquierda y se suma al último dígito: `001110,100 + 1 = 001110,101` (resultado)

**Comprobación (decimal):** 35,625 (100011,101) − 28,000 (11100) = **7,625** (111,010).

> "Otro modo de controlar el resultado es sumar el mismo al sustraendo, debiendo obtenerse el minuendo." — *Unidad II — Teoría, pág. 16*

### Suma hexadecimal
Trabajar con símbolos alfanuméricos (números y letras) parece extraño al principio, dado que algunos resultados en la suma decimal tienen un significado diferente en notación hexadecimal. Por ejemplo, mientras 4+5 = 9 tanto en decimal como en hexadecimal, **7+8 = F (no 15) en hexadecimal**. Cada vez que la suma de dos dígitos sobrepasa F (el símbolo hexadecimal de mayor valor), se genera el acarreo de un 1 hacia la posición de dígito inmediatamente superior.

Así: 7+9 = 10 (es decir, 0 con acarreo de un 1), 9+9 = 12 (es decir, 2 con acarreo de un 1), C+9 = 15, y así sucesivamente.

**Ejemplo a)** 9654 (38.484) + 4528 (17.704) = **DB7C** (56.188). Este ejemplo es sencillo y no implica ningún acarreo.

**Ejemplo b)** 6AE + 1FA con acarreo:
- A + E = 8 con acarreo de 1.
- F + A = 9 con acarreo de 1, más el acarreo anterior: 9 + 1 = A.
- 1 + 6 + acarreo = 8.
- Resultado: **8A8**.

**Ejemplo c)** 8F97 + D44C,F9E → resultado **163E3,F9E** (con múltiples acarreos encolumnados por la coma decimal).

### Resta hexadecimal
La resta hexadecimal sigue las mismas reglas que la resta decimal y la resta binaria, con la salvedad de que **un acarreo o un pedido de 1 en la notación hexadecimal representa el número decimal 16**.

- **Método tradicional:** 8A8 − 1FA. En la columna derecha: 8 − A = 8 − 10, se pide un 1 (que vale 16) → 24 − 10 = ... (siguiendo la mecánica de acarreo).
- **Método del complemento:** Se siguen los mismos pasos que los descriptos para la resta binaria. Ejemplo:
  - Minuendo: 8EAD,01 — Sustraendo: 3BE5 (se completa como 3BE5,00)
  - Complemento: FFFF,FF − 3BE5,00 = C41A,FF
  - Suma del complemento al minuendo: 8EAD,01 + C41A,FF = 152C8,00
  - Se elimina el 1 de la izquierda y se suma al último dígito: 52C8,00 + 1 = **52C8,01**

> "Se puede observar que en cada caso el procedimiento es el mismo por tratarse de sistemas posicionales, con lo cual solo varía el valor de la base." — *Unidad II — Teoría, pág. 18*

---

# TEMA 3: ALGORITMOS Y RESOLUCIÓN DE PROBLEMAS

## 3.1 Concepto y origen histórico del término "algoritmo"

> "Llamamos *algoritmo* al conjunto finito y ordenado de acciones con las que podemos resolver un determinado problema." — *Resumen_IntroProg_Final.md*

> "Un algoritmo es un método para resolver un problema." — *idem*

### Origen etimológico
Aunque la popularización del término ha llegado con el advenimiento de la era informática, la palabra proviene de **Mohammed al-Khowârizmi**, matemático persa que vivió durante el siglo IX y alcanzó gran reputación por el enunciado de las reglas paso a paso para sumar, restar, multiplicar y dividir números decimales.

> "Euclides, el gran matemático griego (del siglo IV a.C.) que inventó un método para encontrar el máximo común divisor de dos números, se considera con Al-Khowârizmi el otro gran padre de la algoritmia." — *Resumen_IntroProg_Final.md*

### Definición de "problema"
> "Llamamos *problema* a una situación que se nos presenta y que, mediante la aplicación de un algoritmo, pretendemos resolver."

### Propiedades de los algoritmos
> "Los algoritmos son independientes del lenguaje de programación y de la computadora que se vaya a emplear para ejecutarlo." — *Resumen_IntroProg_Final.md*

> "Un algoritmo es unívoco, lo que implica que, si se ejecuta varias veces el mismo algoritmo sobre el mismo conjunto de datos de entrada, siempre se obtienen los mismos datos de salida."

### Ejemplo de algoritmo cotidiano: preparar café con leche
1. Encender una hornalla.
2. Colocar una jarra con leche sobre la hornalla.
3. Esperar a que la leche hierva.
4. Colocar café en una taza.
5. Verter un poco de leche en la taza y batir.
6. Verter más leche en la taza hasta llenarla.
7. Agregar azúcar a gusto.

---

## 3.2 Características fundamentales de los algoritmos

Todo algoritmo debe ser:

**1. Finito**
> "En tamaño o número de instrucciones (tiene un primer paso y un último paso) y tiempo de ejecución (debe terminar en algún momento). Por lo tanto, debe tener un punto particular de inicio y fin."

**2. Preciso**
> "Debe tener un orden entre los pasos."

**3. Definido**
> "No debe ser ambiguo (dobles interpretaciones); si se ejecuta el mismo algoritmo el resultado siempre será el mismo, sin importar las entradas proporcionadas."

**4. General**
> "Debe tolerar cambios que se puedan presentar en la definición del problema."

### Características adicionales para medir la calidad del algoritmo
- **Validez:** El algoritmo construido hace exactamente lo que se pretende hacer.
- **Eficiencia:** El algoritmo debe dar una solución en un tiempo razonable.
- **Optimización:** Se trata de dar respuesta a la cuestión de si el algoritmo diseñado para resolver el problema es el mejor.

### Partes fundamentales de una solución informática
- **Entrada:** información dada al algoritmo.
- **Proceso:** cálculos necesarios para encontrar la solución del problema.
- **Salida:** resultados finales de los cálculos.

---

## 3.3 Fases en la resolución de un problema con computadora

Las fases de resolución de un problema con computadora son:
1. Análisis del problema
2. Diseño del algoritmo
3. Codificación
4. Compilación y ejecución
5. Verificación
6. Depuración
7. Mantenimiento
8. Documentación

### 1. Análisis del problema
> "La primera fase de la resolución de un problema con computadora es el análisis del problema. Esta fase requiere una clara definición, donde se contemple exactamente lo que debe hacer el programa y el resultado o solución deseada."

**Preguntas para identificar y definir bien un problema:**
- ¿Qué entradas se requieren?
- ¿Cuál es la salida deseada?
- ¿Qué método produce la salida deseada?
- ¿Requisitos o requerimientos adicionales y restricciones a la solución?

### 2. Diseño del algoritmo
> "En la etapa de análisis del proceso de programación se determina qué hace el programa. En la etapa de diseño se determina cómo hace el programa la tarea solicitada."

> "Los métodos más eficaces para el proceso de diseño se basan en el conocido *divide y vencerás*."

> "Este método se conoce técnicamente como **diseño descendente (top-down)** o modular. El proceso de romper el problema en cada etapa y expresar cada paso en forma más detallada se denomina **refinamiento sucesivo**."

> "El proceso que convierte los resultados del análisis del problema en un diseño modular con refinamientos sucesivos que permitan una posterior traducción a un lenguaje se denomina *diseño del algoritmo*."

### 3. Herramientas de programación
Las dos herramientas más utilizadas comúnmente para diseñar algoritmos son:
- **Diagramas de flujo**
- **Pseudocódigos**

### 4. Codificación
> "Codificar es escribir, en lenguaje de programación de alto nivel, la representación del algoritmo desarrollado en las etapas precedentes."

### 5. Compilación y ejecución
> "Una vez que el algoritmo se convirtió en programa mediante el proceso de codificación, es preciso traducirlo a código o lenguaje máquina, el único que la computadora es capaz de entender y ejecutar. El encargado de realizar esta función es un programa traductor (compilador o intérprete)."

**Errores de tiempo de ejecución:** intento de división por cero, raíces cuadradas de números negativos, intento de apertura de archivos inexistentes, dispositivos periféricos no conectados, etc.

### 6. Verificación y depuración
> "La verificación o compilación de un programa es el proceso de ejecución del programa con una amplia variedad de datos de entrada, llamados *datos de test o prueba*, que determinarán si el programa tiene o no errores ('bugs')."

> "La depuración es el proceso de encontrar los errores del programa y corregir o eliminar dichos errores."

**Tipos de errores:**
- **Errores de compilación:** Se producen normalmente por un uso incorrecto de las reglas del lenguaje de programación y suelen ser errores de sintaxis.
- **Errores de ejecución:** Se producen por instrucciones que la computadora puede comprender, pero no ejecutar.
- **Errores lógicos:** Se producen en la lógica del programa y la fuente del error suele ser el diseño del algoritmo.

### 7. Documentación y mantenimiento
> "La documentación de un problema consta de las descripciones de los pasos a dar en el proceso de resolución de dicho problema."

> "La documentación es vital cuando se desea corregir posibles errores futuros o bien cambiar el programa."

---

## 3.4 Herramientas de programación: diagramas de flujo y pseudocódigo

### Diagramas de flujo
> "Un diagrama de flujo (flowchart) es una representación gráfica de un algoritmo. Los símbolos utilizados han sido normalizados por el Instituto Norteamericano de Normalización (ANSI)." — *Resumen_IntroProg_Final.md*

> "Un diagrama de flujo es una representación gráfica de un algoritmo o proceso. Se utiliza fundamentalmente en disciplinas como la programación, la economía y los procesos industriales."

> "Los diagramas de flujo tienen un único punto de inicio y un único punto de término. Además, todo camino de ejecución debe permitir llegar desde el inicio hasta el final."

> "Los diagramas de flujo favorecen la comprensión del algoritmo o proceso, puesto que el cerebro humano reconoce fácilmente los dibujos."

**Símbolos principales (ANSI):**

| Símbolo       | Función               |
|---------------|-----------------------|
| Óvalo         | Terminal (Inicio/Fin) |
| Rectángulo    | Proceso               |
| Paralelogramo | Entrada/Salida        |
| Rombo         | Decisión              |
| Flechas       | Flujo de ejecución    |

**Ventajas:**
- Rápida comprensión de las relaciones.
- Comunicación: es más visual, *"una imagen dice más que mil palabras"*.
- Documentación.

**Limitaciones:**
- Los diagramas complejos y detallados pueden ser muy laboriosos de realizar y de consultar.
- No existen normas que indiquen el nivel de detalles que debe incluirse en un diagrama.

**Elementos auxiliares:**
- **Acumulador:** *"Una variable, definida por el programador, que hace referencia a una dirección de memoria que almacenará un 'total móvil' de valores individuales a medida que vayan apareciendo en el proceso."*
- **Contador:** *"Una variable que se incrementa en un valor constante y se utiliza para registrar el número de veces que se presenta un evento."*
- **Iteración o bucle (loop):** *"Un conjunto de instrucciones que se procesa repetidamente hasta que se cumpla la condición de salida."*

### Pseudocódigo
> "El pseudocódigo es una herramienta de programación en la que las instrucciones se escriben en palabras similares al inglés o español, que facilitan tanto la escritura como la lectura de programas." — *Resumen_IntroProg_Final.md*

> "En esencia, el pseudocódigo se puede definir como un lenguaje de especificaciones de algoritmos."

**Ventajas:**
- El programador puede concentrarse en la lógica y en las estructuras de control del programa sin preocuparse por las reglas de un lenguaje de programación específico.
- Facilita la modificación del algoritmo si se descubren errores.
- Puede ser traducido fácilmente a lenguajes de programación estructurados tales como Pascal, Fortran, C, C#, etc.

**Formato de pseudocódigo:**

> "El pseudocódigo consta de dos componentes: una cabecera y un bloque de algoritmo."

**a) Cabecera:** *"Una acción simple que comienza con la palabra ALGORITMO, seguida del nombre asignado al programa."*

**b) Bloque de algoritmo:** *"El resto del programa y consta de dos secciones: las acciones de declaraciones y las acciones ejecutables."*

**Estructura genérica:**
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

**Ejemplo de pseudocódigo (cálculo de salario):**
```
ALGORITMO calcula-salario
VAR
   REAL: horas, precio_hora, salario_bruto, impuesto, salario_neto
   STRING: nombre[30]
INICIO
   LEER nombre, horas, precio_hora
   salario_bruto = horas * precio_hora
   impuesto = 0,25 * salario_bruto
   salario_neto = salario_bruto - impuesto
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

# TEMA 4: DATOS, TIPOS DE DATOS Y OPERADORES

## 4.1 Tipos de datos simples y compuestos

> "Un tipo de datos es un conjunto de valores que tienen una característica en común y que responden a unas operaciones determinadas."

> "El tipo de un dato es un conjunto de valores que el dato puede tomar durante la ejecución del programa. Si se intenta asignar un valor fuera del rango se producirá un error."

### Clasificación general

### Datos Simples (primitivos o básicos)
> "Los tipos de datos simples, también llamados tipos de datos primitivos o básicos, son aquellos que contienen un elemento único de un tipo de datos particular y no se pueden descomponer en varios datos independientes."

**Numéricos:**
- **Enteros (integer):** Números completos, no tienen componentes fraccionarios o decimales y pueden ser positivos y negativos. Ej.: 375; -15.
- **Reales o flotantes (real):** Siempre tienen un punto decimal y pueden ser positivos o negativos. Ej.: -174.52; 12.7.

**Lógicos (Booleanos):**
> "Son aquellos que solo pueden tener dos valores: cierto (true) o falso (false)."

> "Llamamos a estos tipos de datos 'boleanos' por la palabra en inglés *Boolean*."

**Carácter (char):**
> "Este tipo de dato acepta un solo carácter, alfanumérico (un dígito o una letra mayúscula o minúscula), símbolo o carácter especial. El valor debe ir entre apóstrofos."

Ejemplos: `'A'`, `'b'`, `'9'`, `'/'`

### Datos Compuestos (Cadenas)
> "Este tipo de dato aloja un valor formado por una sucesión de caracteres (letras, dígitos y caracteres especiales). El valor debe ir entre comillas dobles."

Ejemplos: `"Universidad Tecnológica"`, `"$123.67"`, `"17/03/2003"`

---

## 4.2 Operadores: aritméticos, relacionales y lógicos

> "Un operador es el símbolo que determina el tipo de operación o relación que habrá de establecerse entre los operandos para alcanzar un resultado."

> "Un operador es un símbolo que le indica al compilador desarrollar una operación matemática o lógica específica."

### Operadores Aritméticos
**Jerarquía de operaciones (de mayor a menor prioridad):**
1. `( )` paréntesis
2. `**` exponenciación
3. `*`, `/` multiplicación, división
4. `+`, `–` suma, resta

> "Las operaciones con igual jerarquía, se resuelven de izquierda a derecha."

### Operadores Relacionales
> "Permiten realizar comparaciones de valores de tipo numérico o carácter. Estos operadores sirven para expresar las condiciones en los algoritmos. Proporcionan resultados lógicos."

| Operador | Significado       |
|----------|-------------------|
| `=`      | Igual a           |
| `<>`     | Distinto de       |
| `<`      | Menor que         |
| `>`      | Mayor que         |
| `<=`     | Menor o igual que |
| `>=`     | Mayor o igual que |

### Operadores Lógicos
> "Son aquellos que permiten la combinación de condiciones para formar una sola expresión lógica. Proporcionan resultados lógicos."

**Reglas de prioridad (de mayor a menor):**
1. Las operaciones encerradas entre paréntesis se resuelven primero.
2. Luego la negación (`NOT`).
3. A continuación sigue la conjunción `Y (AND)`.
4. La última operación que se ejecuta es la disyunción `O (OR)`.

**Tablas de verdad:**

| A | B | A AND B | A OR B | NOT A |
|---|---|---------|--------|-------|
| V | V | V       | V      | F     |
| V | F | F       | V      | F     |
| F | V | F       | V      | V     |
| F | F | F       | F      | V     |

**Ejemplo de expresión lógica compuesta:**
> "Libros publicados entre los años 2010 y 2020, que tengan más de 300 páginas y que pertenezcan al género 'Ciencia ficción' o 'Fantasía'."

Expresión: `(año >= 2010 && año <= 2020) && (paginas > 300) && (genero = "Ciencia ficción" || genero = "Fantasía")`

---

# TEMA 5: PROGRAMACIÓN ESTRUCTURADA

## 5.1 Concepto y características

> "La Programación estructurada es un conjunto de técnicas para desarrollar algoritmos fáciles de describir, verificar, leer y modificar que utilizan:
> - **Diseño descendente:** Consiste en diseñar los algoritmos en etapas, yendo de los conceptos generales a los de detalle.
> - **Recursos abstractos:** En cada descomposición de una acción compleja se supone que todas las partes resultantes están ya resueltas, posponiendo su realización para el siguiente refinamiento.
> - **Estructuras básicas:** Los algoritmos deberán ser escritos utilizando únicamente 3 tipos de estructuras básicas." — *Resumen_IntroProg_Final.md*

---

## 5.2 Teorema de Böhm y Jacopini

> "Un programa propio se define como propio si cumple las siguientes características:
> - Tiene un solo punto de entrada y uno de salida.
> - Toda la acción del algoritmo es accesible, es decir, existe al menos un camino que va desde el inicio hasta el fin del algoritmo, se puede seguir y pasa a través de dicha acción.
> - No posee lazos o bucles infinitos."

> "El **Teorema de Böhm y Jacopini** dice que: 'Un programa propio puede ser escrito utilizando únicamente tres tipos de estructuras: **secuencial, selectiva y repetitiva**'." — *Resumen_IntroProg_Final.md*

---

## 5.3 Estructuras de control: secuenciales, selectivas y repetitivas

### Estructuras Secuenciales
> "Se caracteriza porque una acción se ejecuta detrás de otra. El flujo del programa coincide con el orden físico en el que se han ido poniendo las instrucciones."

```
Acción 1
Acción 2
Acción 3
...
```

### Estructuras Selectivas
> "Se ejecutan unas acciones u otras según se cumpla o no una determinada condición. Pueden ser simples, dobles o múltiples."

#### Selectiva Simple (SI-ENTONCES / IF-THEN)
> "Se evalúa la condición y si esta da como resultado verdad se ejecuta una determinada opción o grupo de acciones; en caso contrario se saltan dichos grupos de acciones."

```
SI (condición) ENTONCES
   acciones
FIN SI
```

#### Selectiva Doble (SI-ENTONCES-SINO / IF-THEN-ELSE)
> "Cuando el resultado de evaluar la condición es verdad se ejecutará una determinada acción o grupo de acciones y si el resultado es falso otra acción o grupo de acciones diferentes."

```
SI (condición) ENTONCES
   acciones_verdad
SINO
   acciones_falso
FIN SI
```

#### Selectiva Múltiple (SEGÚN CASO / SWITCH)
> "Se ejecutarán unas acciones u otras según el resultado que se obtenga al evaluar una expresión."

> "Cada grupo de acciones se encontrará ligado con un valor o una serie de valores expresados mediante una constante, varias constantes separadas por comas, un rango expresado como valor_inicial...valor_final, o una mezcla de constantes y rangos."

```
SEGÚN SEA expresión hacer
   valor1, valor2: acciones1
   valor3...valor5: acciones2
   SINO: acciones_por_defecto
FIN SEGÚN
```

### Estructuras Repetitivas
> "Una estructura de control que permite la repetición de una serie determinada de sentencias se denomina **bucle** (lazo o ciclo)."

> "El cuerpo del bucle contiene las sentencias que se repiten mientras o hasta que se cumpla una determinada condición."

> "Es frecuente el uso de contadores o banderas para controlar un bucle. También se utilizan con esta finalidad los centinelas."

#### Centinela
> "Un centinela es un valor anómalo dado a una variable que permite detectar cuándo se desea terminar de repetir las acciones que constituyen el cuerpo del bucle."

#### Bandera o Interruptor (Flag)
> "Una bandera o interruptor (flag) es una variable lógica que se utiliza para conservar el estado (verdadero o falso) de una condición."

> "Se denomina bandera o interruptor por asociarse a un interruptor (encendido - apagado) o a una bandera (arriba - abajo)."

#### Estructura MIENTRAS (WHILE)
> "Es aquella en la que el número de interacciones no se conoce por anticipado y el cuerpo del bucle se repite mientras se cumple una determinada condición."

> "Por esta razón a estos bucles se los denominan **bucles condicionales**."

```
MIENTRAS (condición) HACER
   acciones
FIN MIENTRAS
```

> "Cuando la sentencia while se ejecuta, la primera cosa que sucede es la evaluación de la expresión lógica. Si se evalúa falso (false), ninguna acción se realiza y el programa prosigue en las siguientes sentencias después del bucle."

#### Estructura HACER-HASTA (DO-WHILE)
> "Se utiliza para especificar un bucle condicional que se ejecuta al menos una vez. Se emplea cuando se tiene la seguridad de que una determinada acción se ejecutará una o varias veces, pero al menos una vez."

```
HACER
   acciones
HASTA (condición)
```

#### Estructura PARA (FOR)
> "Se utiliza cuando se conoce con anticipación a qué empieza a ejecutarse el bucle, el número de veces que se va a iterar."

```
PARA variable = valor_inicial HASTA valor_final [PASO paso] HACER
   acciones
FIN PARA
```

> "*variable* es el nombre de una variable de tipo numérico, en particular entero.
> *inicial* es el valor que toma la variable en la primera repetición.
> *final* es el valor que toma la variable en la última repetición.
> *incremento* es el valor que se le sumará a *variable* cada vez que se termine una repetición. Si se omite, se considera que vale 1. También puede tomar valores negativos."

---

## 5.4 Centinelas, banderas y estructuras anidadas

> "Tanto en estructuras selectivas como las repetitivas pueden ser anidadas e introducidas unas en el interior de otras."

> "Las estructuras selectivas múltiples es un caso especial de varias estructuras selectivas dobles anidadas en la rama *else*."

---

# TEMA 6: ESTRUCTURAS DE DATOS — ARREGLOS

## 6.1 Concepto de estructura de datos

> "Una estructura de datos es una colección de datos organizados de un modo particular." — *Resumen_IntroProg_Final.md*

**Tipos:**
> "Las estructuras de datos estáticas son aquellas en las que se asignan una cantidad fija de memoria cuando se declara una variable."

> "Las estructuras dinámicas de datos son estructuras de datos cuya ocupación en memoria pueda aumentar o disminuir en tiempo de ejecución."

---

## 6.2 Arreglos unidimensionales (vectores)

> "Un arreglo o array es una estructura de datos en la que se almacena una colección de datos del mismo tipo."

> "Un array es una lista de un número finito de elementos del mismo tipo que se caracteriza por:
> 1. Almacenar los elementos del array en posiciones de memoria continua.
> 2. Tener un único nombre de variable, por ejemplo, *salarios*, que representa a todos los elementos. Y estos, a su vez, se diferencian por un índice o subíndice.
> 3. Acceso directo o aleatorio a los elementos individuales del array."

### Vector (Array Unidimensional)
> "Un array de una dimensión o unidimensional (Vector) es un tipo de datos estructurado compuesto de un número de elementos finitos, tamaño fijo y elementos homogéneos."

> "**Finitos** indica que hay un último elemento.
> **Tamaño fijo** significa que el tamaño del array debe ser conocido en tiempo de compilación.
> **Homogéneo** significa que todos los elementos son del mismo tipo."

**Declaración en C:**
```
tipo nombreArray[numeroDeElementos];
```
**Ejemplo:** `int numeros[10];`

> "Esta declaración hace que el compilador reserve espacio suficiente para contener a 10 valores enteros."

### Valores Máximo y Mínimo de un Vector

**Algoritmo para mínimo:**
1. Se supone que el primer elemento del vector es el menor.
2. Para cada elemento del vector, si el elemento actual es menor que el menor, guarda el subíndice del elemento actual como subíndice del menor (utilizar una variable auxiliar).

**Algoritmo para máximo:**
1. Se supone que el primer elemento del vector es el mayor.
2. Para cada elemento del vector, si el elemento actual es mayor que el mayor, guarda el subíndice del elemento actual como subíndice del mayor (utilizar una variable auxiliar).

---

## 6.3 Arreglos bidimensionales (matrices)

> "Un array de dos dimensiones (matriz) es un tipo de datos estructurado compuesto de un número de elementos finitos y homogéneos organizados en filas y columnas." — *Resumen_IntroProg_Final.md*

**Declaración en C:**
```
tipo nombreArray[filas][columnas];
```
**Ejemplo:** `int matriz[3][4];` (3 filas, 4 columnas).

Una matriz permite representar información tabulada, donde cada celda se identifica por dos subíndices: el de la **fila** y el de la **columna**. Ejemplos típicos son las calificaciones de alumnos por materia, las tablas de distancias entre ciudades, las planillas contables, etc.

---

## 6.4 Operaciones y algoritmos típicos sobre arreglos

> "Las operaciones que intervienen en arreglos se clasifican de la siguiente manera:
> 1. Lectura / escritura
> 2. Recorrido
> 3. Asignación
> 4. Actualización (añadir, eliminar, insertar)
> 5. Ordenación
> 6. Búsqueda" — *Resumen_IntroProg_Final.md*

> "Como los arreglos son datos estructurados, muchas de estas operaciones no pueden llevarse a cabo de manera global, sino que se debe trabajar sobre cada componente."

### Recorrido
Consiste en visitar **todos los elementos** del arreglo, generalmente en forma secuencial (del primer al último elemento o viceversa). Ejemplo típico: mostrar todos los elementos del vector en pantalla.

### Asignación
Consiste en guardar un valor en una posición específica del arreglo. Ej.: `vector[3] = 25;`

### Actualización
- **Añadir:** Incorporar un nuevo elemento (cuando el arreglo no está completo).
- **Insertar:** Colocar un elemento en una posición específica, desplazando los siguientes.
- **Eliminar:** Quitar un elemento de una posición específica, desplazando los siguientes para mantener la continuidad.

### Ordenación
Algoritmos clásicos: **Burbuja**, **Selección**, **Inserción**, **Quicksort**, **Mergesort**. Permiten colocar los elementos en un orden determinado (ascendente o descendente).

### Búsqueda
- **Búsqueda Secuencial o Lineal:** Recorre el arreglo elemento por elemento hasta encontrar el valor buscado o determinar que no existe. Útil en arreglos pequeños o desordenados.
- **Búsqueda Binaria:** Requiere que el arreglo esté **ordenado**. Compara el valor buscado con el elemento central; si no coinciden, descarta la mitad donde no puede estar el valor y repite el proceso.

---

# TEMA 7: CADENAS DE CARACTERES

## 7.1 Definición y características

> "Cadena de caracteres (*string*) es una estructura de datos:
> - **Compuesta y homogénea.**
> - Datos primitivos de tipo carácter (*char*).
> - **Estática.**
> - **Organizada.**
> - Finaliza con un carácter nulo (`\0`)."

**Ejemplo:** Para guardar `"hola mundo"` se necesita un vector de caracteres de tamaño **11** (10 caracteres + 1 para el `\0`):
```
char saludo[11];
```

### Características detalladas
- Es **homogénea** porque todos sus elementos son del mismo tipo: caracteres (`char`).
- Es **estática** porque su tamaño se define en tiempo de compilación y no puede cambiar durante la ejecución.
- Es **organizada** porque cada carácter ocupa una posición fija e identificable dentro de la cadena.
- **Finaliza con un carácter nulo (`\0`)**, que el lenguaje utiliza para marcar el final de la cadena. Por eso, al declarar una cadena para *n* caracteres se reservan *n+1* posiciones.

### Acceder a elementos de una cadena
> "El primer elemento se encuentra en la posición 0 (cero)."

Se accede mediante un **índice**, igual que en un vector. Ejemplo: `saludo[0]` devuelve `'h'`, `saludo[1]` devuelve `'o'`, etc.

### Longitud de una cadena
> "Leer carácter hasta encontrar '\0'."

> "Usar función `strlen` de librería `string`."

---

## 7.2 Operaciones con cadenas

### Entrada y Salida de Cadenas
> "`scanf` solo lee hasta el primer espacio en blanco."

> "Leer una cadena completa sin parar en el primer espacio en blanco: `gets()`."

> "Leer una cadena completa limitando la cantidad de caracteres leídos (forma más segura que `gets()`): `fgets(nombreCadena, tamaño, stdin)`. El parámetro `tamaño` indica la cantidad máxima de caracteres que se leerán (incluido el carácter nulo `\0`), y `stdin` indica que la lectura se realiza desde la entrada estándar (teclado). Esta función es la recomendada actualmente porque **evita el desbordamiento del buffer** (buffer overflow), problema habitual de `gets()`."

> "Imprimir una cadena y avanzar a la siguiente línea: `puts()`."

**Resumen de funciones de entrada/salida de cadenas:**

| Función                | Comportamiento                                                                                                         |
|------------------------|------------------------------------------------------------------------------------------------------------------------|
| `scanf("%s", cad)`     | Lee hasta el primer espacio en blanco.                                                                                 |
| `gets(cad)`            | Lee una cadena completa incluyendo espacios. ⚠️ **No limita la cantidad de caracteres** (puede causar desbordamiento). |
| `fgets(cad, n, stdin)` | Lee como máximo `n-1` caracteres y agrega `\0`. **Es la forma segura de leer cadenas** con espacios.                   |
| `puts(cad)`            | Imprime la cadena y avanza a la siguiente línea.                                                                       |

### Asignar a una cadena un valor
> "`texto = 'cadena'` NO FUNCIONA." (No se puede asignar una cadena a otra con el operador de asignación usual.)

> "Para asignar una cadena usamos: `strcpy(destino, origen)`."

> "Para copiar *N* cantidad de bytes: `strncpy(destino, origen, n)`."

> "Para concatenar cadenas: `strcat(destino, origen)`."

### Comparar cadenas
> "Para poder comparar alfabéticamente dos cadenas: `strcmp(cad1, cad2)`."

> "Devuelve:
> - **0** si son iguales.
> - Un número **negativo** si `cad1 < cad2`.
> - Un número **positivo** si `cad1 > cad2`."

### Inicializar una cadena
```
char cadena[10] = {'h', 'o', 'l', 'a'};
char cadena[10] = "hola";
```

Ambas formas son equivalentes; en la segunda el compilador agrega automáticamente el carácter nulo `\0` al final.

---

# TEMA 8: SISTEMAS OPERATIVOS

## 8.1 Definición, propósito y funciones

### Definición según William Stallings
> "Un S.O. es un conjunto de instrucciones de programa detalladas que controlan y coordinan los componentes hardware de una computadora y controlan las operaciones de un sistema informático." — *Resumen_IntroProg_Final.md*

> "El sistema operativo actúa como un intermediario entre el usuario de una computadora y el hardware. Su propósito fundamental es proporcionar un entorno en el que el usuario pueda ejecutar programas de manera práctica y eficiente." — *Introducción a Sistemas Operativos — Teoría*

### Las dos funciones principales del sistema operativo

**Como asignador de recursos:**
> "El SO es el administrador del hardware (CPU, memoria, espacio de archivos, dispositivos de E/S). Ante solicitudes conflictivas, debe decidir cómo asignar estos recursos para asegurar una operación equitativa y eficiente."

**Como programa de control:**
> "Gestiona la ejecución de programas de usuario para prevenir errores y el uso indebido del sistema, controlando especialmente la operación de los periféricos."

### Definición basada en el núcleo (Kernel)
> "Técnicamente, el SO es el único programa que se ejecuta continuamente en la computadora (el kernel), mientras que todos los demás componentes se consideran programas del sistema o de aplicación."

---

## 8.2 Componentes de un sistema informático

La arquitectura de un sistema se divide en **cuatro elementos interdependientes:**

1. **Hardware:** Recursos básicos de cómputo, como la Unidad Central de Procesamiento (CPU), la memoria y los dispositivos de entrada/salida (E/S).
2. **Sistema Operativo:** El software que controla y coordina el uso del hardware entre los diversos programas y usuarios.
3. **Programas de aplicación:** Software que utiliza los recursos para resolver problemas específicos del usuario. Ejemplos: compiladores, sistemas de bases de datos, exploradores web y procesadores de texto.
4. **Usuarios:** Personas, máquinas u otras computadoras que interactúan con el sistema.

### Evolución de las Arquitecturas de Sistemas

- **Sistemas de un solo procesador:** Poseen una única CPU de propósito general.
- **Sistemas multiprocesador:** Sistemas con dos o más CPU que comparten bus, reloj y memoria.
- **Multiprocesamiento Simétrico (SMP):** Cada procesador ejecuta una copia idéntica del SO y se comunican entre sí.
- **Multiprocesamiento Asimétrico:** Relación maestro-esclavo; el maestro planifica y asigna trabajo a los procesadores subordinados.
- **Sistemas en clúster:** Conjunto de sistemas individuales (nodos) acoplados que comparten almacenamiento y se conectan por red.

### Operación en Modo Dual

> "Para garantizar la integridad, el hardware implementa un bit de modo:"

- **Modo Usuario (1):** Ejecución de aplicaciones. Ciertas instrucciones están restringidas.
- **Modo Kernel (0):** También llamado *privilegiado* o de *supervisor*. Se activa ante interrupciones o llamadas al sistema.

### Temporizador (Timer)
> "Es fundamental para prevenir que un programa monopolice la CPU o entre en un bucle infinito."

> "El SO carga un contador antes de ceder el control al usuario; al llegar a cero, se genera una interrupción que devuelve el control al núcleo."

---

## 8.3 Modelo de capas

> "El modelo de capas (o estructura en niveles) es un enfoque de diseño para sistemas operativos que consiste en organizar el sistema de manera jerárquica mediante una serie de capas o anillos concéntricos." — *Resumen_IntroProg_Final.md*

> "En esta arquitectura, el nivel inferior (nivel 0) corresponde al hardware, mientras que el nivel superior (nivel N) conforma la interfaz de usuario."

> "El principio fundamental de esta estructura es que cada capa se construye sobre la anterior y posee una interfaz bien definida."

> "Un nivel cualquiera está formado por un conjunto de estructuras de datos y rutinas, y tiene la restricción de que sólo puede invocar o utilizar las funciones, operaciones y servicios de los niveles inferiores."

### Ventajas del Modelo de Capas
> "Simplicidad de construcción, depuración y verificación: Al estar estructurado en niveles, el sistema se depura capa por capa."

> "Modularidad: Cada capa realiza un subconjunto de funciones y es independiente de la implementación interna de las demás."

### Desventajas del Modelo de Capas
> "Complejidad en la planificación: La mayor dificultad técnica es definir correctamente qué va en cada nivel."

> "Menor eficiencia: Estos sistemas tienden a ser menos eficientes que aquellos con estructuras más simples o monolíticas."

### Sistemas con Estructura de Capas — resumen

| Ventajas                   | Desventajas      |
|----------------------------|------------------|
| Modularidad                | Diseño complejo  |
| Facilidad de depuración    | Menor eficiencia |
| Mantenimiento simplificado | Mayor sobrecarga |

---

## 8.4 Servicios y actividades de gestión del sistema operativo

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

### Tabla resumen de actividades de gestión

| Gestión            | Actividades principales                                                                                                                                                                     |
|--------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **PROCESOS**       | Creación y borrado de procesos; suspensión y reanudación; provisión de mecanismos para sincronización, comunicación y manejo de interbloqueos (deadlocks).                                  |
| **MEMORIA**        | Seguimiento de qué partes de la memoria están en uso; decisión de qué procesos cargar cuando hay espacio; asignación y liberación dinámica de espacio de memoria.                           |
| **ALMACENAMIENTO** | Abstracción de propiedades físicas en archivos y directorios; soporte de primitivas para manipulación de datos; mapeo de archivos en soportes físicos y realización de copias de seguridad. |

---

*Documento ampliado de estudio — Introducción a la Programación*
*Cátedra Introducción a la Programación — Universidad de la Cuenca del Plata*
*Facultad de Ingeniería, Tecnología y Arquitectura — Ingeniería en Sistemas de Información*