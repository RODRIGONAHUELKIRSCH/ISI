# RESUMEN COMPLETO PARA EL FINAL — Programación I / Programación Estructurada

> **Fuente única:** todos los contenidos provienen exclusivamente de los archivos de esta carpeta (PDF, PPTX, DOCX y HTML). Sin bibliografía externa ni material en la nube.
> **Foco:** Python (el ~80 % del material), con PSeInt/pseudocódigo como base conceptual.
> **Carácter del documento:** **teoría pura**. Los algoritmos se describen en lenguaje natural y tablas de especificación; los ejemplos son **mínimos** (una línea, solo para fijar el concepto). Sin ejercicios, sin preguntas, sin listados de consignas.

---

## ÍNDICE

**Bloque 1 — Fundamentos**
- [1.1 Algoritmo](#11-algoritmo)
- [1.2 Variable y constante](#12-variable-y-constante)
- [1.3 Tipos de datos básicos](#13-tipos-de-datos-básicos)
- [1.4 Estructuras de control](#14-estructuras-de-control)
- [1.5 Buenas prácticas](#15-buenas-prácticas)

**Bloque 2 — PSeInt**
- [2.1 Qué es PSeInt](#21-qué-es-pseint)
- [2.2 Estructura de un algoritmo](#22-estructura-de-un-algoritmo)
- [2.3 Comandos básicos](#23-comandos-básicos)
- [2.4 Condicionales](#24-condicionales)
- [2.5 Ciclos](#25-ciclos)
- [2.6 Funciones y subprocesos](#26-funciones-y-subprocesos)
- [2.7 Reglas del pseudolenguaje](#27-reglas-del-pseudolenguaje)
- [2.8 Correspondencia PSeInt → Python](#28-correspondencia-pseint--python)

**Bloque 3 — Fundamentos de Python**
- [3.1 Qué es Python](#31-qué-es-python)
- [3.2 Características](#32-características)
- [3.3 Ejecución de un programa](#33-ejecución-de-un-programa)
- [3.4 Flujo de ejecución](#34-flujo-de-ejecución)
- [3.5 Python 2 vs Python 3](#35-python-2-vs-python-3)

**Bloque 4 — Sintaxis y tipos de datos**
- [4.1 Literales](#41-literales)
- [4.2 Variables y asignación](#42-variables-y-asignación)
- [4.3 Tipado dinámico vs. estático](#43-tipado-dinámico-vs-estático)
- [4.4 Tipos de datos](#44-tipos-de-datos)
- [4.5 Conocer y convertir el tipo](#45-conocer-y-convertir-el-tipo)

**Bloque 5 — Entrada y salida**
- [5.1 `print()`](#51-print)
- [5.2 `input()`](#52-input)
- [5.3 Formato de cadenas](#53-formato-de-cadenas)
- [5.4 Cadenas](#54-cadenas)

**Bloque 6 — Operadores**
- [6.1 Aritméticos](#61-aritméticos)
- [6.2 De comparación](#62-de-comparación)
- [6.3 Lógicos](#63-lógicos)
- [6.4 Asignación, pertenencia e identidad](#64-asignación-pertenencia-e-identidad)

**Bloque 7 — Estructuras de control**
- [7.1 `if / elif / else`](#71-if--elif--else)
- [7.2 Condicionales anidados](#72-condicionales-anidados)
- [7.3 `while`](#73-while)
- [7.4 `for` y `range()`](#74-for-y-range)
- [7.5 `break` y `continue`](#75-break-y-continue)
- [7.6 Contadores, acumuladores y centinelas](#76-contadores-acumuladores-y-centinelas)

**Bloque 8 — Estructuras de datos**
- [8.1 Listas](#81-listas)
- [8.2 Tuplas](#82-tuplas)
- [8.3 Sets](#83-sets)
- [8.4 Diccionarios](#84-diccionarios)
- [8.5 Matrices](#85-matrices)
- [8.6 Arrays vs. registros](#86-arrays-vs-registros)
- [8.7 Cuadro comparativo](#87-cuadro-comparativo)

**Bloque 9 — Funciones**
- [9.1 Qué es una función](#91-qué-es-una-función)
- [9.2 `def` y `return`](#92-def-y-return)
- [9.3 Parámetros y llamada](#93-parámetros-y-llamada)
- [9.4 Ámbito](#94-ámbito)
- [9.5 Funciones sin retorno](#95-funciones-sin-retorno)

**Bloque 10 — Archivos y persistencia**
- [10.1 RAM vs. disco](#101-ram-vs-disco)
- [10.2 `open()` y modos](#102-open-y-modos)
- [10.3 Ciclo de vida del archivo](#103-ciclo-de-vida-del-archivo)
- [10.4 JSON](#104-json)
- [10.5 Flujo memoria ↔ archivo](#105-flujo-memoria--archivo)

**Bloque 11 — Bibliotecas**
- [11.1 Qué es una biblioteca](#111-qué-es-una-biblioteca)
- [11.2 Biblioteca estándar](#112-biblioteca-estándar)
- [11.3 Bibliotecas externas y `pip`](#113-bibliotecas-externas-y-pip)
- [11.4 Tkinter](#114-tkinter)

**Bloque 12 — Ordenamiento**
- [12.1 Qué es ordenar](#121-qué-es-ordenar)
- [12.2 Ordenación interna vs. externa](#122-ordenación-interna-vs-externa)
- [12.3 El intercambio](#123-el-intercambio)
- [12.4 Método de selección](#124-método-de-selección)
- [12.5 Método de burbuja](#125-método-de-burbuja)
- [12.6 Comparación de métodos](#126-comparación-de-métodos)
- [12.7 `sort()` y `sorted()`](#127-sort-y-sorted)
- [12.8 Intercalación](#128-intercalación)

**Bloque 13 — Búsqueda**
- [13.1 Búsqueda secuencial](#131-búsqueda-secuencial)
- [13.2 Búsqueda binaria](#132-búsqueda-binaria)

**Bloque 14 — Recursividad**
- [14.1 Concepto y requisitos](#141-concepto-y-requisitos)
- [14.2 Anatomía](#142-anatomía)
- [14.3 Pila de llamadas](#143-pila-de-llamadas)
- [14.4 Casos típicos](#144-casos-típicos)
- [14.5 Errores y `RecursionError`](#145-errores-y-recursionerror)
- [14.6 Eficiencia y memoización](#146-eficiencia-y-memoización)
- [14.7 Tipos de recursividad](#147-tipos-de-recursividad)

**Bloque 15 — Árboles**
- [15.1 Concepto y terminología](#151-concepto-y-terminología)
- [15.2 Árbol binario](#152-árbol-binario)
- [15.3 Representación en Python](#153-representación-en-python)
- [15.4 Recorridos](#154-recorridos)
- [15.5 Árbol binario de búsqueda](#155-árbol-binario-de-búsqueda)

**Bloque 16 — Grafos**
- [16.1 Concepto y terminología](#161-concepto-y-terminología)
- [16.2 Tipos de grafos](#162-tipos-de-grafos)
- [16.3 Matriz de adyacencia](#163-matriz-de-adyacencia)
- [16.4 Lista de adyacencia](#164-lista-de-adyacencia)
- [16.5 BFS y DFS](#165-bfs-y-dfs)

**Bloque 17 — Complejidad**
- [17.1 Notación O](#171-notación-o)
- [17.2 Tabla de complexidades](#172-tabla-de-complexidades)

**Bloque 18 — Cierre**
- [18.1 Errores conceptuales frecuentes](#181-errores-conceptuales-frecuentes)
- [18.2 Referencia de sintaxis](#182-referencia-de-sintaxis)
- [18.3 Glosario](#183-glosario)

---

# BLOQUE 1 — Fundamentos

## 1.1 Algoritmo

> **Conjunto ordenado y finito de pasos o instrucciones** que permiten **resolver un problema o realizar una tarea**. Debe ser **claro, preciso** y tener **un inicio y un fin definidos**.

**Propiedades:** ordenado (los pasos tienen secuencia lógica) · finito (termina en cantidad determinada de pasos) · claro y preciso (sin ambigüedad) · con inicio y fin definidos.

**Metáforas de la cátedra:** receta de cocina; instrucciones para armar un mueble; índice de un libro; árbol de decisiones.

**Jerarquía conceptual:** el algoritmo es la capa *conceptual*; el **pseudocódigo** es su escritura formal; el **código** es su implementación. El recorrido de la materia es **Problema → Algoritmo → Pseudocódigo (PSeInt) → Código (Python) → Prueba**.

## 1.2 Variable y constante

**Variable** — espacio reservado en la memoria donde se almacena un valor **que puede cambiar** durante la ejecución. Tiene **nombre** y **tipo de dato** asociado.
*Ej.:* la variable `edad` con valor `20` es de tipo numérico entero.

**Constante** — valor que **no cambia** durante toda la ejecución; garantiza consistencia de los datos.
*Ej.:* el valor de PI = 3.1416.

**Metáfora de la cátedra:** la variable es *"como una caja de zapatos: cualquier zapato puede ir adentro"*; la constante es *"un espacio de memoria reservado para un dato que no cambia"*.

> **En Python no existe la palabra clave `Constante`.** La convención es escribir los nombres en **MAYÚSCULAS** para las constantes (PEP 8): el valor sigue siendo técnicamente reasignable, pero la convención comunica "no lo toques".

## 1.3 Tipos de datos básicos

| Tipo         | Descripción             | Ejemplos             | En Python               |
|--------------|-------------------------|----------------------|-------------------------|
| **Entero**   | Números sin decimales   | `5`, `-12`           | `int`                   |
| **Real**     | Números con decimales   | `3.14`, `-0.5`       | `float`                 |
| **Lógico**   | Verdadero / Falso       | `Verdadero`, `Falso` | `bool` (`True`/`False`) |
| **Carácter** | Un solo símbolo o letra | `'A'`                | `str` de longitud 1     |
| **Cadena**   | Conjunto de caracteres  | `'Hola mundo'`       | `str`                   |

## 1.4 Estructuras de control

Definen el **flujo de ejecución**, determinando el orden en que se procesan las instrucciones.

| Tipo                        | Función                                                     | PSeInt                        | Python                  |
|-----------------------------|-------------------------------------------------------------|-------------------------------|-------------------------|
| **Secuencial**              | Instrucciones una tras otra                                 | —                             | Sentencias sueltas      |
| **Condicional (selectiva)** | Bloques según una condición                                 | `Si…Entonces…Sino`, `Segun`   | `if/elif/else`, `match` |
| **Repetitiva (iterativa)**  | Repite un bloque N veces o mientras se cumpla una condición | `Mientras`, `Repetir`, `Para` | `while`, `for`          |

## 1.5 Buenas prácticas

1. **Nombres descriptivos** — claros y significativos, para facilitar la lectura.
2. **Comentar el código** — en las partes importantes, documentando propósito y funcionamiento.
3. **Orden lógico** — secuencia estructurada de instrucciones.
4. **Probar el algoritmo** — con distintos conjuntos de datos.

**Refinamientos presentes en el material:** una **sola salida por ciclo** (el `while` con bandera de la burbuja mejorada; el patrón `pos == -1` de la búsqueda) · código **corto y claro** (ventaja de la recursión) · **consistencia de tipos** (no mezclar tipos sin conversión explícita) · documentar el propósito de cada función.

---

# BLOQUE 2 — PSeInt

## 2.1 Qué es PSeInt

> **Herramienta educativa** que facilita el aprendizaje inicial de la programación usando un **pseudolenguaje en español** y **diagramas de flujo**, para enfocarse en los conceptos de **algoritmia** y reducir la complejidad de los lenguajes formales.

- **Multiplataforma**, **gratuito y libre** (licencia **GPLv2**).
- Pseudolenguaje propuesto en **2001** por el responsable de *Fundamentos de Programación* de Ingeniería Informática de la FICH (UNL).
- **Premisas:** sintaxis sencilla, estructuras de control básicas, solo **3 tipos de datos** (numérico, carácter/cadena, lógico) y la estructura `Arreglos`.

| Grupo                  | Funcionalidades                                                                                                                                                                                                 |
|------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Representación**     | Pseudocódigo en español; diagramas de flujo (clásicos y **Nassi-Shneiderman**); conversión automática entre ambos; edición simultánea de varios algoritmos                                                      |
| **Ejecución**          | Ejecución de los algoritmos; modificación y ejecución inmediata; reejecución desde cualquier punto; paso a paso con control de velocidad; inspección de variables; tabla de prueba automática; modo descriptivo |
| **Lenguaje y edición** | Estructuras de control; funciones y subprocesos; arreglos multidimensionales; autocompletado; ayudas emergentes; plantillas; coloreado; indentado inteligente                                                   |
| **Errores**            | Detección de sintaxis en tiempo real; señalización de errores en ejecución; descripciones con causa y solución                                                                                                  |
| **Exportación**        | Conversión a **C, C++, C#, Java, JavaScript, Matlab, Pascal, PHP, Python 2/3, QBasic, Visual Basic**; lenguaje configurable                                                                                     |

> **Valor para la materia:** permite *aprender la lógica antes que la sintaxis*; todos los algoritmos se escriben primero en pseudocódigo y luego se traducen a Python.

## 2.2 Estructura de un algoritmo

Forma general: palabra reservada `Algoritmo` + nombre, cuerpo de acciones, cierre `FinAlgoritmo`. El nombre se guarda **sin espacios** (puede usarse un guion).

El cuerpo de un algoritmo de suma contiene, en orden: declaración de variables `a`, `b` y `suma` de tipo Entero (`Definir`); un mensaje pidiendo el primer número; la lectura de ese valor; un mensaje pidiendo el segundo número; la lectura; el cálculo de la suma con asignación (`<-`); y la impresión del mensaje final junto con el resultado.

## 2.3 Comandos básicos

| Comando             | Descripción                                                                 | Regla clave                                                                             |
|---------------------|-----------------------------------------------------------------------------|-----------------------------------------------------------------------------------------|
| **Escribir**        | Muestra mensajes o valores en pantalla (salida)                             | Con el comando o texto directo; siempre **entre comillas**; la línea termina en **`;`** |
| **Leer**            | Ingresa información desde el ambiente (teclado) y la guarda en una variable | Puede leer N valores para N variables                                                   |
| **Definir**         | Crea variables y especifica su tipo                                         | `Definir edad Como Entero`                                                              |
| **Asignación `<-`** | Asigna a una variable el resultado de una expresión                         | `suma <- a + b`                                                                         |

**Asignación:** primero se evalúa la expresión de la **derecha** y luego se asigna el resultado a la variable de la **izquierda**; el **tipo de la variable y el de la expresión deben coincidir**.

## 2.4 Condicionales

**Si-Entonces-Sino** — `Si <condición> Entonces` … `Sino` … `FinSi`. La condición debe ser una expresión lógica que retorna `Verdadero` o `Falso`; según su valor se ejecutan las instrucciones del `Si` o las del `Sino`.

**Selección múltiple (`Segun`)** — `Segun <variable> Hacer` … `FinSegun`. La secuencia ejecutada **depende del valor de una variable numérica**; permite ejecutar varias acciones posibles según ese valor, agrupando casos cuando varios valores comparten bloque.

**Operadores relacionales** (devuelven resultado lógico): `7 < 5` es FALSO · `7 > 5` es VERDADERO · `(3 + 4) > 12` es FALSO (7 es menor que 12).

## 2.5 Ciclos

| Comando                            | Tipo             | Semántica                                                                                            | Equivalente Python             |
|------------------------------------|------------------|------------------------------------------------------------------------------------------------------|--------------------------------|
| **Mientras … Hacer … FinMientras** | Pre-condicional  | Repite **mientras** la condición sea verdadera; si es falsa de entrada, **no se ejecuta ni una vez** | `while`                        |
| **Repetir … Hasta Que …**          | Post-condicional | Repite hasta que la condición sea verdadera; **se ejecuta al menos una vez**                         | `while True: … if cond: break` |
| **Para … (Con Paso) … FinPara**    | Controlado       | Repite un número **determinado** de veces; la variable numérica cuenta las iteraciones               | `for` + `range()`              |

**Detalles:** en `Para`, la variable de control recibe el valor inicial al entrar, luego se incrementa y se evalúa si superó el final; si se omite `Con Paso`, **el incremento es 1**.

**Error típico documentado:** en un `Mientras`, si la variable de control **nunca se modifica**, se genera un **bucle infinito** (*"porque `num` siempre vale 0, porque no se le asigna ningún valor"*).

## 2.6 Funciones y subprocesos

> *"Un pequeño subproceso que va a tener una función en específico. Lo que hace la función es dividir nuestro algoritmo en pequeños procesos o pequeños problemas para que cada una pueda resolver una parte de este problema."*

|                | Subproceso         | Función              |
|----------------|--------------------|----------------------|
| Devuelve valor | **No**             | **Sí**               |
| Ejemplo        | Mostrar un mensaje | Calcular un promedio |

**Anatomía de la declaración:** un **nombre de variable de retorno** (a la izquierda), el **nombre de la función**, y entre paréntesis los **parámetros** (opcionales); cuerpo entre la declaración y el cierre `FinFuncion`.

**Variantes:** sin parámetros; con un parámetro; con varios parámetros (invocada en el Proceso Principal indicando los argumentos); y **función lógica**, que devuelve `Verdadero`/`Falso` y se usa directamente dentro de un `Si`.

**Conceptos:** *argumentos* son las variables que la función recibe y sobre las que opera; *variable de retorno* es la que devuelve al proceso principal; una función **puede llamar a otra**; las definiciones deben **aparecer antes de usarse**.

**Menú con bucle (patrón de la cátedra):** mostrar opciones → pedir la elección → ejecutar con `Segun` o `Si…Sino` → volver a mostrar el menú hasta que elija salir.

## 2.7 Reglas del pseudolenguaje

1. Comentarios con **`//`**; todo lo que precede no se tiene en cuenta.
2. **No puede haber instrucciones fuera del programa** (sí comentarios).
3. Las estructuras no secuenciales **pueden anidarse**, pero la contenida debe comenzar y terminar dentro de la contenedora.
4. Los **identificadores** sólo llevan letras y números, **empiezan por letra** y **no pueden ser palabras reservadas** (`Para`, `Mientras`, `Y`, `No`…).
5. Las constantes de **carácter** van **entre comillas**.
6. En las constantes numéricas, el **punto** es el separador decimal.
7. Las constantes lógicas son `Verdadero` y `Falso`.

## 2.8 Correspondencia PSeInt → Python

| Concepto                   | PSeInt                                  | Python 3                        |
|----------------------------|-----------------------------------------|---------------------------------|
| Declarar variable con tipo | `Definir x Como Entero`                 | `x = 0`                         |
| Asignación                 | `x <- 5`                                | `x = 5`                         |
| Entrada                    | `Leer x`                                | `x = input("Mensaje: ")`        |
| Salida                     | `Escribir "Hola", x;`                   | `print("Hola", x)`              |
| Condicional doble          | `Si c Entonces … Sino … FinSi`          | `if c: … else: …`               |
| Condicional múltiple       | `Segun x Hacer … FinSegun`              | `if/elif/else` o `match`        |
| While                      | `Mientras c Hacer … FinMientras`        | `while c: …`                    |
| Do-while                   | `Repetir … Hasta Que c`                 | `while True: … if c: break`     |
| For controlado             | `Para i ← 0 Hasta n-1 Con Paso 1 Hacer` | `for i in range(n): …`          |
| Función con retorno        | `Funcion r ← F(x) … FinFuncion`         | `def F(x): return r`            |
| Subproceso                 | `Subproceso F(x) … FinSubproceso`       | `def F(x): pass`                |
| Arreglo                    | `Dimension A[10]`                       | `A = [0]*10` o `A = []`         |
| Matriz                     | `Dimension M[3,3]`                      | `M = [[0]*3 for _ in range(3)]` |
| Verdadero / Falso          | `Verdadero` / `Falso`                   | `True` / `False`                |
| Comentario                 | `// texto`                              | `# texto`                       |
| Salir del ciclo            | `Romper`                                | `break`                         |
| Continuar                  | `Continuar`                             | `continue`                      |

---

# BLOQUE 3 — Fundamentos de Python

## 3.1 Qué es Python

> Lenguaje de programación **de alto nivel, interpretado y de propósito general**, creado por **Guido van Rossum** y **lanzado en 1991**.

Se ejecuta **línea por línea**, sin compilación; tiene **sintaxis clara cercana al inglés**; sirve para **web, datos, IA, automatización y scripting**.

## 3.2 Características

| Característica       | Descripción                                         |
|----------------------|-----------------------------------------------------|
| **Legible**          | Usa **indentación** en lugar de llaves              |
| **Tipado dinámico**  | No hace falta **declarar** el tipo de cada variable |
| **Multiplataforma**  | Corre en **Windows, Linux y macOS**                 |
| **Gran ecosistema**  | Miles de librerías (`pandas`, `Django`, `NumPy`…)   |
| **Comunidad enorme** | Documentación y soporte abundantes                  |

## 3.3 Ejecución de un programa

**Modo interactivo (REPL):** al iniciar Python en la terminal se obtiene el intérprete con el prompt `>>>`; el intérprete lee, evalúa e imprime el resultado de cada expresión (de ahí el nombre REPL). Se sale con `exit()` o `Ctrl+Z` + `Enter` en Windows.

**Modo script (archivo `.py`):** el código se escribe en un archivo con extensión `.py` y se ejecuta desde la terminal, en la carpeta del archivo, con la orden `python` seguida del nombre del archivo; la salida aparece en la consola.
*Ej.:* la estructura de carpetas que muestra el material de árboles — `C:/ → Documentos → Facultad → TP1.py`.

**Editores / IDE:** cualquier editor o IDE (VS Code, IDLE incluido en la instalación de Python, PyCharm) sirve para escribir y ejecutar el archivo.

## 3.4 Flujo de ejecución

> *"El flujo de ejecución normal de Python es **de arriba a abajo**: primero lee la primera línea, después la segunda, hasta la última."*

Como la indentación es **sintaxis** (no estilo), la pertenencia de una instrucción a un bloque depende de la sangría: la línea indentada pertenece al bloque abierto por la instrucción anterior; la línea sin indentación lo cierra.

*Ej.:* una variable de "salud" de videojuego se inicializa en 100, baja 10 con cada ataque enemigo, sube 25 al ganar salud y se evalúa con un condicional para indicar la derrota al llegar a 0.

# BLOQUE 4 — Sintaxis y tipos de datos

## 4.1 Literales

> Valor completamente *"puro"* o *"primitivo"* del lenguaje, cuyo valor se toma **de forma literal**.

| Categoría         | Ejemplos                                   | Tipo asignado                  |
|-------------------|--------------------------------------------|--------------------------------|
| Numérico entero   | `42`, `-7`, `0`                            | `int`                          |
| Numérico flotante | `3.14`, `-0.5`                             | `float`                        |
| Numérico complejo | `2 + 3j`                                   | `complex`                      |
| Booleano          | `True`, `False`                            | `bool`                         |
| Texto             | `"Hola"`, `'Hola'`                         | `str`                          |
| Colecciones       | `[1,2,3]`, `(1,2,3)`, `{"a":1}`, `{1,2,3}` | `list`, `tuple`, `dict`, `set` |
| Nulo              | `None`                                     | `NoneType`                     |

**Regla:** el texto va **entre comillas** (simples o dobles); los números sin comillas; los booleanos con inicial en mayúscula.
*Ej.:* `"Hola mundo"` es literal de cadena; `42` es literal entero; `True` es literal lógico.

## 4.2 Variables y asignación

> Elementos que **pueden cambiar de valor**; en Python se les puede asignar distintos valores —incluso **distintos tipos**— dentro de un programa.

**Regla fundamental:** **no se declara el tipo** de la variable al crearla; el tipo se deduce del valor asignado.

| Tipo de asignación        | Comportamiento                                                                         |
|---------------------------|----------------------------------------------------------------------------------------|
| **Simple**                | Se asigna un literal a un identificador                                                |
| **Múltiple**              | Varios valores a varias variables en una sola instrucción (`a, b, c = 5, 3.2, "Hola"`) |
| **Valor compartido**      | El mismo valor a varias variables (`x = y = z = True`)                                 |
| **Reasignación**          | El valor anterior **se sustituye por completo**                                        |
| **Copia entre variables** | El valor queda **replicado** (no es un alias)                                          |

**Puntos clave:** solo cuenta el **último valor asignado**; una variable **puede cambiar de tipo** (aunque no es recomendable por claridad); la relación usual es *variable ← literal*.

## 4.3 Tipado dinámico vs. estático

|                 | **Estático**                                                      | **Dinámico**                                            |
|-----------------|-------------------------------------------------------------------|---------------------------------------------------------|
| El tipo…        | se **declara** y se fija antes de ejecutar; se revisa al compilar | se determina **en tiempo de ejecución**, según el valor |
| Ejemplos        | C, Java, C#                                                       | **Python**, JavaScript                                  |
| Cambiar el tipo | ❌ error de compilación                                            | ✔ válido                                                |

> **Python es de tipado dinámico y fuerte:** la variable puede cambiar de tipo, pero **no mezcla tipos incompatibles sin conversión explícita** (sumar un texto y un número sin convertir produce `TypeError`).

## 4.4 Tipos de datos

### Números

| Tipo      | Descripción                                    | Ejemplo         |
|-----------|------------------------------------------------|-----------------|
| `int`     | Enteros sin decimales, de precisión arbitraria | `42`, `-7`      |
| `float`   | Con punto decimal (IEEE 754, doble precisión)  | `3.14`, `-0.5`  |
| `complex` | Complejos (parte real + imaginaria)            | `2 + 3j`        |
| `bool`    | Verdadero/falso; **subtipo de `int`**          | `True`, `False` |

**División:** la barra `/` **siempre** da `float` en Python 3; la doble barra `//` da la división entera.

**Valores "falsy":** `False`, `0`, `0.0`, cadena/lista/diccionario/tupla vacíos y `None`.

### Texto (`str`)

> Cadenas de caracteres, entre comillas simples o dobles. Son **inmutables**.

| Método    | Qué hace                                       | Sobre `"hola mundo"` |
|-----------|------------------------------------------------|----------------------|
| `upper()` | Todos los caracteres a mayúsculas              | `"HOLA MUNDO"`       |
| `lower()` | Todos los caracteres a minúsculas              | `"hola mundo"`       |
| `title()` | Primera letra de **cada palabra** en mayúscula | `"Hola Mundo"`       |
| `len()`   | Longitud de la cadena                          | `10`                 |

Otros habituales: `strip()`, `split()`, `replace()`, `find()`, `count()`, `startswith()`, `endswith()`.

### Colecciones

| Tipo    | Descripción                     | Ejemplo        |
|---------|---------------------------------|----------------|
| `list`  | **Ordenada y modificable**      | `[1, 2, 3]`    |
| `tuple` | **Ordenada e inmutable**        | `(1, 2, 3)`    |
| `dict`  | **Pares clave–valor**           | `{"edad": 25}` |
| `set`   | **Elementos únicos, sin orden** | `{1, 2, 3}`    |

## 4.5 Conocer y convertir el tipo

- **`type(x)`** devuelve la clase del objeto (`int`, `float`, `str`, `list`, `dict`, `bool`…).
- **`isinstance(x, tipo)`** verifica la pertenencia a un tipo; es la forma más robusta (considera subclases).
- **Conversión** mediante las funciones constructoras homónimas: `int()`, `float()`, `str()`, `bool()`, `list()`, `tuple()`.
  *Ej.:* `int("5")` → 5 · `str(10)` → "10" · `float("2.5")` → 2.5.

> *"El tipo lo asigna Python solo. Con `type()` siempre podés verificarlo."*

---

# BLOQUE 5 — Entrada y salida

## 5.1 `print()`

Función predefinida que **muestra datos en pantalla**; lo que va entre paréntesis puede ser texto, números o resultados de operaciones.

- **`end`** — por defecto `print()` **agrega un salto de línea**; con `end` se cambia. Si se indica un espacio, las llamadas sucesivas quedan en la **misma línea**. El valor por defecto de `end` es el salto de línea (`"\n"`).
- **`sep`** — por defecto es un **espacio**; define el separador **entre** los valores. Al ser un parámetro especial, va después de los regulares, pero da igual el orden respecto de `end`.
- **`file`** — permite dirigir la salida a un **archivo abierto** en modo escritura, en lugar de la consola.

**Reglas:** cada parámetro se separa por **coma**; `end` debe ir **después de cualquier parámetro regular**; `print()` acepta cuantos valores se le pasen.
*Ej.:* `print("5", "x", "15", "=", 5*15)` muestra los factores como texto y el resultado 75.

## 5.2 `input()`

Función que **lee datos del teclado**; el programa se detiene hasta que se escriba algo y se pulse Intro.

- **Con mensaje:** se le pasa directamente el texto a mostrar al usuario (evita duplicar `print` + `input`).
- **Sin mensaje:** también funciona; el usuario ve solo el cursor.

> ⚠️ **`input()` siempre devuelve un `str`**, incluso si lo escrito es un número válido: hay que convertirlo con `int()` o `float()` según se necesite.

**Procedimiento de la cátedra:** leer el primer valor (queda como texto), leer el segundo (queda como texto), convertir explícitamente el que será entero con `int()` y el que será real con `float()`, y recién ahí operar.

*Ej.:* pedir una cantidad en pesos se convierte con `int()`; pedir una medida con hasta 2 decimales, con `float()`.

**Variante equivalente:** anidar la conversión dentro de la lectura (el `input()` dentro del `int()`).

**Robustez:** si el usuario escribe letras, la conversión lanza `ValueError`; un bloque `try/except ValueError` que reintente la lectura hace el programa tolerante.

## 5.3 Formato de cadenas

**Concatenación con `+`:** une dos trozos de texto; **no inserta espacios** y **falla** si se intenta unir texto con un número (hay que convertir con `str()`).

**Método `format()`** — se aplica sobre una cadena con **marcadores** `{}`:

| Modalidad    | Indicación                                       | Característica                                         |
|--------------|--------------------------------------------------|--------------------------------------------------------|
| Por posición | Marcadores `{}` sucesivos                        | Los valores se asignan en el **orden en que se pasan** |
| Por nombre   | Marcadores con el nombre y argumentos con nombre | **El orden de los argumentos deja de importar**        |
| Por índice   | Marcadores con el índice del argumento           | Permite **reordenar y repetir** valores                |

**f-Strings (Python 3.6+)** — cadena con prefijo `f` donde se interpola **directamente el nombre de la variable** entre llaves. Sin posiciones, sin nombres de argumentos, sin índices: el contenido de las llaves se evalúa como una expresión normal de Python. Es **más eficiente** que los métodos anteriores y es la forma preferida.

*Ej.:* con `nombre = "Ana"` y `edad = 25`, la cadena con prefijo `f` que interpola ambas produce el texto "Ana tiene 25 años".

| Técnica               | Legibilidad | Rendimiento |
|-----------------------|-------------|-------------|
| Concatenación con `+` | Baja        | Baja        |
| Formato con `%`       | Media       | Media       |
| `format()`            | Buena       | Media       |
| **f-string**          | **Alta**    | **Alta**    |

## 5.4 Cadenas

**Concatenación y espacios:** unir "Programación" y "fácil" sin espacio produce "Programaciónfácil"; el espacio puede agregarse en la expresión, al final de la primera variable o al inicio de la segunda — tres variantes, un mismo resultado correcto.

**Números:** con `+` los números **se suman** (10 + 15 = 25); para "juntarlos" literalmente hay que **convertirlos a texto** primero.

**Saltos de línea (`\n`):** equivalen a **una pulsación de ENTER**. Varios `print()` separados equivalen a **un solo `print()` con varios `\n`**, ahorrando código.

**Tabulaciones (`\t`):** equivalen a **una pulsación de TABULADOR**; pueden combinarse con los saltos de línea (por ejemplo, un título seguido de elementos sangrados).

**Otros escapes:** barra invertida, comilla doble, comilla simple literales y carácter nulo.

**Formato de texto:** `title()` pone en mayúscula la primera letra de cada palabra; `upper()` convierte todos los caracteres; `lower()` hace lo contrario y normaliza textos mezclados.

---

# BLOQUE 6 — Operadores

## 6.1 Aritméticos

| Operador     | Descripción                    | Ejemplo   | Resultado |
|--------------|--------------------------------|-----------|-----------|
| `+`          | Suma                           | `5 + 6`   | `11`      |
| `-`          | Resta                          | `10 - 5`  | `5`       |
| `-` (unario) | Negación                       | `-7`      | `-7`      |
| `*`          | Multiplicación                 | `3 * 2`   | `6`       |
| `**`         | Exponente                      | `2 ** 3`  | `8`       |
| `/`          | División (siempre real en Py3) | `20 / 10` | `2.0`     |
| `//`         | División entera                | `13 // 2` | `6`       |
| `%`          | Módulo (resto)                 | `17 % 3`  | `2`       |

**Precedencia** (de mayor a menor): `**` → `+`/`-` unario → `*`, `/`, `//`, `%` → `+`, `-` binarios → comparaciones → `not` → `and` → `or`. Los paréntesis alteran la precedencia.

**Aplicación del módulo:** si el residuo es **cero**, la división es exacta y el dividendo es múltiplo del divisor (99 módulo 33 da 0 porque 99 = 33×3).

## 6.2 De comparación

| Operador | Pregunta             | Ejemplo  | Resultado |
|----------|----------------------|----------|-----------|
| `==`     | ¿Son iguales?        | `5 == 3` | `False`   |
| `!=`     | ¿Son distintos?      | `5 != 3` | `True`    |
| `<`      | ¿Es a menor que b?   | `5 < 3`  | `False`   |
| `>`      | ¿Es a mayor que b?   | `5 > 3`  | `True`    |
| `<=`     | ¿Es a menor o igual? | `5 <= 5` | `True`    |
| `>=`     | ¿Es a mayor o igual? | `5 >= 3` | `True`    |

⚠️ **`=` asigna; `==` compara.**

## 6.3 Lógicos

| Operador | Significado            | Ejemplo          | Resultado |
|----------|------------------------|------------------|-----------|
| `and`    | ¿Se cumplen a **y** b? | `True and False` | `False`   |
| `or`     | ¿Se cumple a **o** b?  | `True or False`  | `True`    |
| `not`    | Negación de a          | `not True`       | `False`   |

**Cortocircuito:** Python evalúa de izquierda a derecha y **se detiene en el primer resultado decisivo** — en `A and B` no evalúa `B` si `A` es falsa; en `A or B` no evalúa `B` si `A` es verdadera.

## 6.4 Asignación, pertenencia e identidad

**Asignación compuesta:** `+=`, `-=`, `*=`, `/=`, `//=`, `%=`, `**=` equivalen a leer la variable, operar y volver a guardarla.

**Pertenencia (`in`, `not in`):** devuelven un booleano según el elemento esté o no en la colección; en diccionarios se comprueba la **existencia de la clave**.

**Identidad (`is`, `is not`):** comparan la **identidad del objeto**, no el valor; dos listas con el mismo contenido pero creadas por separado son iguales (`==`) pero no idénticas (`is`).

**Comparación en cascada:** admite el encadenado con significado implícito de "y" (por ejemplo, "mayor o igual que cero **y** menor que ciento veinte").

---

# BLOQUE 7 — Estructuras de control

## 7.1 `if / elif / else`

**Estructura:** la palabra reservada `if` con su condición terminada en dos puntos; debajo, **indentado**, el primer bloque. Si la primera condición no se cumple, se evalúa la del `elif` y su bloque; y si tampoco, se ejecuta el bloque del `else`.
*Ej.:* se evalúa una nota y se muestra "Excelente", "Bien" o "Reprobado" según cuál condición se cumpla primero.

**Anatomía:**
1. La **línea del condicional** contiene la condición entre paréntesis y **termina con dos puntos**.
2. Debajo, **indentadas**, las **instrucciones del bloque**: solo se ejecutan si la condición es verdadera.
3. A continuación, **sin indentación**, el **resto del programa**: se ejecuta **siempre**.

**`if` simple (caso simple):** un único flujo; si la condición es verdadera se ejecuta el bloque, si es falsa el programa continúa.

**`if/else` (caso doble):** define **ambas** posibilidades (si se cumple / si no) y genera una **bifurcación** de la ejecución.
*Ej.:* se lee una contraseña; si coincide con la esperada se muestra la bienvenida, si no, mensaje de error.

> ⚠️ **El `else` no puede existir solo**: siempre va inmediatamente después de un `if`.

## 7.2 Condicionales anidados

> *"Se pueden anidar cuantos condicionales requieras, aunque no se recomienda más de dos o tres niveles."*

Permiten reaccionar a **cada caso** por separado (por ejemplo, validar primero la longitud de una contraseña y luego si es la correcta). El **`elif`** simplifica el `if` que estaría dentro de un `else`, manteniendo la misma lógica con una forma plana y más legible.

## 7.3 `while`

> Ciclos **indeterminados**: *"con el `while` no conoces el cuándo sino el **cómo** — conoces la condición de finalización, pero no cuántas iteraciones tomará."*

**Anatomía:** la palabra reservada `while` con su **condición de finalización** terminada en dos puntos; debajo, indentado, el bloque que se repite; fuera de la indentación, las instrucciones que se ejecutan **una sola vez, al terminar**.

Es *"en esencia, lo mismo que un condicional `if`"* pero con repetición.

**Advertencia de eficiencia de la cátedra:** es recomendable **evitar los `while`** cuando exista una forma más efectiva; conviene preguntarse siempre si el ciclo es realmente necesario.

## 7.4 `for` y `range()`

> Ciclos con **control y conocimiento de las iteraciones**: se necesita un **valor inicial**, un **valor final** y opcionalmente el **tamaño del paso**.

| Llamada             | Significado                                   |
|---------------------|-----------------------------------------------|
| `range(n)`          | De `0` a `n-1`, de uno en uno                 |
| `range(a, b)`       | De `a` a `b-1`                                |
| `range(a, b, paso)` | De `a` a `b-1`, avanzando de `paso` en `paso` |

- **El límite superior se EXCLUYE siempre**: el ciclo va de `valor_inicial` a `valor_final - 1`.
- *Consecuencia:* al pedir los pares entre 500 y 1000 el ciclo **termina en 998**; para incluir el 1000 hay que **sumar 1 al límite**.
- Con **paso negativo** y límite inferior `-1` la cuenta regresiva **incluye el 0**.

**Sobre colecciones:** el `for` de Python **itera directamente sobre cualquier colección** (lista, tupla, cadena, diccionario, conjunto), tomando en cada vuelta el valor del elemento; es la forma recomendada de recorrer listas. Cuando se necesita además el **índice**, `enumerate()` proporciona ambos en una sola vuelta.

**Forma clásica:** recorrer por índice combinando `range()` con `len()`, o con un `while` y un **contador** de índice.

## 7.5 `break` y `continue`

| Sentencia                 | Efecto                                                            |
|---------------------------|-------------------------------------------------------------------|
| `break`                   | **Rompe** (detiene) el ciclo en el que se encuentra               |
| `continue`                | Salta a la **siguiente iteración**, ignorando el resto del cuerpo |
| `else` (en `for`/`while`) | Se ejecuta **solo si el ciclo terminó sin `break`**               |

En ciclos anidados, ambas sentencias afectan **solo al ciclo más interno**.

## 7.6 Contadores, acumuladores y centinelas

**Contador:** se inicializa **fuera** del ciclo y se incrementa dentro, ante la condición que se quiere contabilizar. *Ej.:* contar cuántos números entre 0 y 10000 son múltiplos de 33 (304).

**Acumulador:** acumula valores (suma, producto); se inicializa fuera con el **valor neutro** de la operación (cero para sumar, uno para multiplicar) y de él se deriva el resultado final (el promedio, por ejemplo, es el acumulador dividido por la cantidad de elementos).

**Valor centinela:** valor especial que **termina la carga de datos**. *Ej.:* se leen números hasta que se ingrese uno **negativo**; el negativo es el centinela, la condición del `while` es "mientras no sea negativo" y el centinela **no se agrega** a la lista.

---

# BLOQUE 8 — Estructuras de datos

> Tipos de dato **compuestos**: en una misma variable se almacena una estructura completa con información. Los más comunes son **listas, tablas (matrices) y diccionarios** — en otros lenguajes, **arreglos/vectores**, **matrices** y **arreglos indexados** respectivamente.

> *Sin estructuras de datos sería imposible o muy complicado manejar todos los datos de usuarios de un sistema: no tendría sentido crear 500 variables para 500 nombres.*

## 8.1 Listas

> Permiten **almacenar múltiples valores en una única variable**, de **cualquier tipo** (números, textos, booleanos, otras listas). Son un tipo de **array**; en otros lenguajes, **vectores**.

**Creación:** con **corchetes vacíos** o con el **constructor** `list()` se obtiene una lista vacía; también pueden crearse **con elementos desde el comienzo**, separados por comas y admitiendo tipos mixtos.

**Acceso por índice:**

| Regla              | Detalle                                                               |
|--------------------|-----------------------------------------------------------------------|
| Forma              | Nombre de la variable + **corchetes** con el índice                   |
| Numeración         | **Arranca en cero**: la primera es `[0]` y la última `len(lista) - 1` |
| Índices negativos  | Acceden **desde atrás**: `[-1]` es el último, `[-2]` el penúltimo     |
| Índice inexistente | El programa **falla** (error de índice fuera de rango)                |

*Ej.:* en `['Juan', 'Pedro', 'Laura', 'Carmen', 'Susana']` el índice 0 es "Juan", el -1 es "Susana" y el -2 es "Carmen".

**Recorrer:** (1) directamente sobre los elementos — la forma recomendada; (2) con `for` sobre `range(len(...))`; (3) con `while` y contador de índice.

**Agregar:** `append()` **agrega un elemento al final**; la **unión** (`+`) crea una lista nueva a partir de la original más otra y evita varios `append()` seguidos.

**Remover:**

| Forma           | Descripción      | Comportamiento clave                                                               |
|-----------------|------------------|------------------------------------------------------------------------------------|
| `pop(índice)`   | Por **posición** | La posición debe existir; acepta índices negativos; devuelve el elemento eliminado |
| `remove(valor)` | Por **valor**    | Busca el valor y borra **solo el primero** que encuentra; error si no existe       |

*Ej.:* en `['hola', 'hello', 'hello', 'ola']`, `remove('hello')` deja `['hola', 'hello', 'ola']`.

**Otras operaciones:** multiplicar por un entero **repite** los elementos; la rebanada con paso negativo **invierte** la lista; `sort()` **ordena** ascendente en el lugar; `clear()` la **vacía**.

**Métodos habituales:** `append`, `pop`, `remove`, `insert`, `index`, `count`, `sort`, `reverse`, `clear`, `copy`, `extend`.

## 8.2 Tuplas

> Similares a las listas pero **inmutables**: no pueden modificarse tras su creación. Se definen con **paréntesis** o con el constructor `tuple()`; el **acceso es igual** que en las listas.

| Aspecto     | `list`                             | `tuple`                                             |
|-------------|------------------------------------|-----------------------------------------------------|
| Sintaxis    | Corchetes                          | Paréntesis                                          |
| Mutabilidad | Modificable                        | **Inmutable**                                       |
| Métodos     | Muchos (agregar, quitar, ordenar…) | Solo de **consulta**                                |
| Uso típico  | Datos que cambian                  | Constantes, claves de diccionario, pares de retorno |
| Velocidad   | Más lenta                          | Más rápida                                          |

## 8.3 Sets

> Muy similares a las listas, pero **no permiten repetidos** (si se declaran valores repetidos, solo se guarda uno) y **no tienen orden garantizado**. Se definen con el constructor `set()` o con llaves.

| Operación         | Método           | Comportamiento                                     |
|-------------------|------------------|----------------------------------------------------|
| Agregar           | `add()`          | Inserta un valor nuevo                             |
| Eliminar          | `remove()`       | Elimina el valor; **lanza excepción** si no existe |
| Eliminar (segura) | `discard()`      | Igual, pero **sin excepción** si no está           |
| Vaciar            | `clear()`        | Elimina todo                                       |
| Fusionar          | `union()`        | Conjunto con los elementos de ambos                |
| Intersección      | `intersection()` | Los valores **compartidos**                        |
| Diferencia        | `difference()`   | Los del primero que **no están** en el segundo     |

**Operadores equivalentes:** `|` (unión), `&` (intersección), `-` (diferencia), `^` (diferencia simétrica).

## 8.4 Diccionarios

> **Listas asociativas** o **listas con llaves**, donde **cada llave es un identificador único** de una posición. En lugar de números de `0` a `N` se usan **llaves** (generalmente texto), lo que permite **organizar e identificar de manera única** las posiciones. Un diccionario puede contener **otros diccionarios, listas o datos primitivos**.

**Creación:** con **llaves vacías** (`{}`) o con **pares clave–valor** separados por coma; a diferencia de las listas se usan llaves.

**Acceso:** con **corchetes**, igual que en las listas, pero **indicando la llave** en lugar de un índice; si la llave no existe, el acceso directo produce error (de ahí la utilidad de `get()`).
*Ej.:* en `{"nombre": "Juan", "usuario": "jn123"}`, la llave "nombre" devuelve "Juan" y "usuario" devuelve "jn123".

**Recorrer:** la forma de la cátedra recorre **las llaves** e imprime cada una junto con su valor; las formas más idiomáticas recorren **pares (llave, valor)**, solo las llaves o solo los valores.

**Operaciones:**

| Operación                         | Descripción                                          |
|-----------------------------------|------------------------------------------------------|
| `clear()`                         | Vacía el diccionario                                 |
| `get(clave)`                      | Obtiene el valor; si no existe devuelve **`None`**   |
| `get(clave, valor)`               | Igual, devolviendo el **valor por defecto** indicado |
| `len()`                           | Cantidad de pares                                    |
| `in` / `not in`                   | Existencia de la **clave**                           |
| `list(diccionario)`               | Listado de **claves**                                |
| `keys()` / `values()` / `items()` | Vistas de claves, valores y pares                    |

## 8.5 Matrices

> Cuando un array tiene **dos o más dimensiones** adquiere forma de **tabla o grilla**; se accede a cada celda combinando **dos índices** (fila y columna).

- **Índice base 0:** el primer elemento **siempre** inicia en la posición cero, en filas y columnas.
- **Acceso directo:** llegar a cualquier índice cuesta el **mismo tiempo computacional**, sin importar la posición.
- **Recorrido:** requiere **bucles anidados**, uno por dimensión.
- **Construcción uniforme:** hay que evitar el error de **filas compartidas** (todas las filas serían la misma lista); la forma correcta construye cada fila de forma independiente.
- **N dimensiones:** el principio se generaliza; una estructura de N dimensiones es una colección de estructuras de N−1.

*Ej.:* en la matriz `[[1, 2, 3], [4, 5, 6]]` la celda de fila 1 y columna 0 vale 4.

## 8.6 Arrays vs. registros

|           | **Arrays (homogéneos)**        | **Registros (heterogéneos)** |
|-----------|--------------------------------|------------------------------|
| Contenido | Elementos del **mismo tipo**   | Datos de **distintos tipos** |
| Acceso    | Por **índice numérico**        | Por **nombre del campo**     |
| Uso       | Colecciones (lista de precios) | Entidades (ficha de alumno)  |
| Python    | `list` / `tuple`               | `dict` (o `dataclass`)       |

El **registro individual** agrupa los atributos de **un** objeto (por ejemplo, un libro con título, páginas y disponibilidad). El **vector de registros** es la forma estándar de modelar **bases de datos en memoria**: un array donde **cada elemento es un registro completo** (el catálogo entero de una biblioteca).

**Almacenamiento contiguo (nivel físico):** la RAM es lineal y los elementos de un array se ubican en bloques **estrictamente secuenciales**; la dirección se calcula con una fórmula simple (`base + índice × tamaño`). Por eso el acceso es directo (O(1)) y por eso las **matrices 2D se aplanan guardando una fila entera y luego la siguiente (row-major)**.

## 8.7 Cuadro comparativo

| Estructura | Sintaxis   | Ordenada       | Modificable | Acceso     | Únicos          | Tipos admitidos |
|------------|------------|----------------|-------------|------------|-----------------|-----------------|
| `list`     | `[1, 2]`   | Sí             | Sí          | por índice | No              | cualquiera      |
| `tuple`    | `(1, 2)`   | Sí             | No          | por índice | No              | cualquiera      |
| `set`      | `{1, 2}`   | No             | Sí          | por valor  | **Sí**          | hashables       |
| `dict`     | `{"k": 1}` | Sí (desde 3.7) | Sí          | por llave  | Sí (las llaves) | cualquiera      |
| `str`      | `"texto"`  | Sí             | No          | por índice | —               | caracteres      |

---

# BLOQUE 9 — Funciones

## 9.1 Qué es una función

> *"Un conjunto de procedimientos encapsulados en un bloque, usualmente reciben parámetros, cuyos valores se utilizan para efectuar operaciones y **opcionalmente retornar un valor**."* Proviene de la definición matemática (dominio y rango), pero en Python **no siempre se retorna un valor**.

**Utilidad:** **organizar** el código · **evitar repeticiones** · **facilitar la lectura** · **automatizar** tareas repetitivas · **modularidad** (componentes que resuelven tareas puntuales) · **reutilización** (componentes usables en cualquier momento: abrir, cerrar, actualizar, saludar, validar…).

## 9.2 `def` y `return`

**Anatomía:** la palabra reservada `def`, el **nombre de la función**, los **parámetros entre paréntesis** y los dos puntos; debajo, **indentado**, el bloque de instrucciones, que puede terminar con `return` devolviendo el resultado.

| Elemento   | Función                                                                                                               |
|------------|-----------------------------------------------------------------------------------------------------------------------|
| `def`      | Palabra reservada que introduce la declaración                                                                        |
| Nombre     | Identificador de la función                                                                                           |
| Parámetros | Valores que recibe (opcionales: 0, 2, 5 o más; habitualmente no más de 4 o 5), separados por coma y con nombre propio |
| `return`   | Devuelve un valor (opcional)                                                                                          |

La forma completa de la cátedra marca entre corchetes lo opcional: la serie de parámetros y el `return` **son opcionales**.

**Reglas del `return`:**
1. **Cualquier instrucción posterior al `return` NO se ejecuta.** Es común que una función tenga varios `return` dentro de condicionales: el primero que se ejecuta termina la función.
2. Puede devolver **cero o muchos valores**; si es más de uno, se separan por coma y el llamador los recibe como una tupla.

*Ej.:* una función que calcula el doble de un número y lo retorna; cualquier línea colocada **después** de ese `return` nunca se ejecuta.

## 9.3 Parámetros y llamada

**Invocación:** el **nombre** de la función seguido de paréntesis con los **argumentos** separados por comas.

**Reglas:**
1. El nombre debe coincidir **exactamente**.
2. El **orden** de los argumentos debe coincidir con el de la declaración.
3. Cada argumento va **separado por comas**.
4. Sin argumentos, los paréntesis se ponen **igualmente vacíos**.
5. El valor retornado **puede asignarse a una variable**.
6. Una función **puede llamar a otra** dentro de sí misma, o **ser enviada como argumento** de otra.

> ⚠️ **Las definiciones deben aparecer antes de que sean usadas.**

*Ej.:* si la función `sumar(a, b)` devuelve el total, la llamada con 3 y 4 devuelve 7, y asignar esa llamada a una variable guarda ese 7.

## 9.4 Ámbito

| Tipo          | Dónde se crea              | Alcance                                                                                    |
|---------------|----------------------------|--------------------------------------------------------------------------------------------|
| **Local**     | Dentro de una función      | Solo existe **mientras la función se ejecuta**; **no se puede usar fuera**                 |
| **Global**    | Fuera de cualquier función | Se usa en **todo el programa**; para modificarla dentro de una función se declara `global` |
| **Parámetro** | En la firma de la función  | Variable que **recibe como entrada**; existe solo dentro de la función                     |

Sin la declaración `global`, una asignación dentro de una función crea una **variable local nueva** (error `UnboundLocalError` al intentar modificarla antes de crearla).

> **Buena práctica:** preferir **variables locales** y pasar los datos por parámetro; el uso de `global` en exceso es fuente clásica de errores.

## 9.5 Funciones sin retorno

Como el `return` es opcional, existen funciones que **no retornan valor** (procedimientos). Aun así, `return` **sin valor** sirve para **interrumpir la ejecución** en ese punto.

---

# BLOQUE 10 — Archivos y persistencia

## 10.1 RAM vs. disco

> Las variables, arrays y registros operan en la **RAM** y **se borran al cerrar el sistema**; los **archivos** son el **puente hacia el almacenamiento permanente**.

| **RAM**                                        | **Disco**                                          |
|------------------------------------------------|----------------------------------------------------|
| Velocidad de acceso **extrema**                | Acceso mecánico o de estado sólido (**más lento**) |
| **Volátil**: pierde la información sin energía | **Permanente**: retiene datos a largo plazo        |
| Espacio de trabajo del programa                | Hogar de los archivos físicos                      |

## 10.2 `open()` y modos

`open()` recibe el **nombre del archivo** y el **modo**; si el archivo no existe, **lo crea**. Al abrirlo se lo prepara para lectura y, según el modo, para escritura.

| Modo | Significado         | Comportamiento                                                     |
|------|---------------------|--------------------------------------------------------------------|
| `r`  | Lectura (default)   | Solo leer; **falla si no existe**                                  |
| `r+` | Lectura y escritura | Leer y modificar; falla si no existe                               |
| `w`  | Escritura           | **Sustituye** el archivo; **se pierde el contenido original**      |
| `a`  | Append              | **Conserva** lo existente y **agrega al final**; crea si no existe |
| `a+` | Append + lectura    | Agregar al final y leer                                            |
| `x`  | Exclusión           | Crea el archivo; **falla si ya existe**                            |
| `b`  | Binario             | Se añade a los anteriores (lectura/escritura de bytes)             |

**Casos de la cátedra:** para **agregar sin eliminar el original y además poder leer**, `a+`; para **solo leer**, `r`.

**Rutas:** se calculan **desde la raíz del programa**; pueden incluir subcarpetas, pero **Python no las crea** (deben existir antes).

## 10.3 Ciclo de vida del archivo

1. **Abrir:** establecer conexión con el disco.
2. **Leer / Escribir:** transferir los datos.
3. **Cerrar:** liberar los recursos del sistema.

**Lectura:** se abre en modo solo lectura y se **recorre línea por línea** con un `for`, mostrando cada línea numerada con un contador.

**Escritura con `write()`:** se abre en modo escritura y se escribe cada dato. Advertencias del material:
1. ⚠️ **Hay que cerrar el archivo** con `close()`: de lo contrario el contenido queda **vacío** y el archivo no se libera para reutilizarlo o eliminarlo.
2. `write()` **no agrega saltos de línea**: deben incluirse explícitamente.
3. El archivo debe **abrirse con `open()`** y en un **modo de escritura** antes de escribir.

**Escritura con `print()` dirigido al archivo:** con el parámetro `file` se escribe en el archivo usando `print()`, con la ventaja de que **el salto de línea se agrega solo**.

**Bloque `with` (forma correcta y moderna):** *"maneja la apertura y el cierre de forma automática, garantizando la integridad"*. El archivo **se cierra siempre** al salir del bloque, **incluso si hay un error** dentro; desaparece el riesgo de olvidar el `close()`.

## 10.4 JSON

> Formato de **texto** que representa datos como **pares clave-valor**, con estructura semejante a los **diccionarios de Python** y a los objetos de JavaScript. Se maneja con la biblioteca estándar `json`, **incluida en la instalación** (no hay que instalar nada).

| Método         | Dirección        | Función                                            |
|----------------|------------------|----------------------------------------------------|
| `json.dumps()` | Python → texto   | **Codifica**: objeto Python → cadena JSON          |
| `json.loads()` | texto → Python   | **Decodifica**: cadena JSON → objeto Python        |
| `json.dump()`  | Python → archivo | Escribe un objeto como JSON **en un archivo**      |
| `json.load()`  | archivo → Python | Lee JSON **desde un archivo** y devuelve el objeto |

**Opciones:** el parámetro `indent` (por ejemplo 2) produce una **cadena legible** en lugar de una sola línea.

**Flujo típico:** crear el diccionario en Python → convertirlo a cadena JSON → guardarlo en un archivo (modo escritura); y a la inversa, abrir el archivo en modo lectura y **cargar** los datos.

## 10.5 Flujo memoria ↔ archivo

Aplicación real completa: **estructura base** (un vector aloja la información) → **detalle individual** (cada elemento es un registro heterogéneo) → **guardado** (se recorre el vector escribiendo las líneas físicas) → **carga** (se lee el archivo para repoblar la RAM).

El separador entre campos de cada línea es un **formato de serialización simple**; con JSON se evita ese problema porque el formato ya define la estructura.

---

# BLOQUE 11 — Bibliotecas

## 11.1 Qué es una biblioteca

> El término **"biblioteca"** es intercambiable con **"módulo"** o **"paquete"**: un **conjunto de módulos que proporcionan funcionalidades específicas**, con herramientas y funciones para tareas comunes de programación.

**Características:** **reutilización** de código (evita escribirlo desde cero) · **organización** (agrupa funcionalidades relacionadas y facilita mantener proyectos grandes) · **extensibilidad** (se pueden crear bibliotecas propias o instalar las de la comunidad) · **facilita el desarrollo** (el programador se centra en el problema, no en los detalles de implementación).

## 11.2 Biblioteca estándar

> Python incluye una **amplia biblioteca estándar**, desde operaciones básicas hasta **protocolos de red y manipulación de archivos**.

| Módulo        | Para qué sirve                                        |
|---------------|-------------------------------------------------------|
| `json`        | Codificar y decodificar JSON                          |
| `os`          | Operaciones del sistema (rutas, variables de entorno) |
| `math`        | Operaciones matemáticas (raíz, PI, piso, techo)       |
| `datetime`    | Fechas y horas                                        |
| `collections` | `deque` (cola), `Counter`, `defaultdict`              |
| `functools`   | `lru_cache` (memoización), `reduce`                   |
| `sys`         | Argumentos del intérprete, límite de recursión        |
| `random`      | Números aleatorios                                    |
| `tkinter`     | Interfaces gráficas                                   |

**Formas de importar:** el módulo completo (`import json`) o solo lo necesario (`from collections import deque`).

## 11.3 Bibliotecas externas y `pip`

| Biblioteca   | Para qué sirve                                           |
|--------------|----------------------------------------------------------|
| `requests`   | Solicitudes **HTTP**                                     |
| `numpy`      | Operaciones **numéricas** y manipulación de **matrices** |
| `pandas`     | Manipulación y **análisis de datos**                     |
| `matplotlib` | **Visualización** de datos                               |

# BLOQUE 12 — Ordenamiento

## 12.1 Qué es ordenar

> **Reorganizar** los elementos de una colección según un **criterio**: de menor a mayor (**creciente**) o de mayor a menor (**decreciente**).

**Para qué sirve:**
1. **La búsqueda binaria solo funciona si la lista está ordenada.**
2. Los listados **se leen mejor** (alfabéticos, rankings).
3. El **mínimo y el máximo quedan en los extremos** y los repetidos quedan juntos.

**Criterio:** números por su valor; letras y palabras en orden alfabético; registros por un campo (legajo, apellido, nota).

## 12.2 Ordenación interna vs. externa

|                       | **Interna**                    | **Externa**                                                       |
|-----------------------|--------------------------------|-------------------------------------------------------------------|
| Dónde están los datos | **RAM**, en un arreglo o lista | **Memoria secundaria (archivos)**, porque no entran en la memoria |
| Acceso                | Directo a cualquier posición   | Por bloques                                                       |
| Método                | El de esta unidad              | Se ordena **por partes** y las partes **se intercalan**           |

| Familia       | Ejemplos                                         | Costo          | Características                     |
|---------------|--------------------------------------------------|----------------|-------------------------------------|
| **Directos**  | Selección, Burbuja, Inserción                    | **O(n²)**      | Fáciles de programar; listas chicas |
| **Avanzados** | Quicksort, Mergesort, **Timsort** (el de Python) | **O(n log n)** | Más complejos; listas grandes       |

**Medición de la eficiencia:** contando **comparaciones** (veces que se comparan dos elementos) e **intercambios** (veces que se mueven datos).

## 12.3 El intercambio

> Operación básica de selección y burbuja: *"es como cambiar el contenido de dos vasos: necesitas un tercer vaso (una variable auxiliar), si no, pierdes un valor."*

**Procedimiento:** (1) guardar en la auxiliar el valor de la primera posición; (2) asignar a la primera posición el valor de la segunda; (3) asignar a la segunda posición el valor guardado en la auxiliar.

**Forma abreviada de Python:** la **asignación simultánea de dos variables**, que produce el mismo efecto en una sola instrucción.

**Error clásico:** hacer la asignación directa sin auxiliar deja **ambos valores iguales y uno se pierde** (por ejemplo, `[45, 12]` terminaría como `[12, 12]`).

## 12.4 Método de selección

> **Idea:** en cada pasada se busca el **menor** de la parte desordenada y se lo pone **al principio** de esa parte; la parte ordenada crece de izquierda a derecha.

**Algoritmo:**
1. Para cada posición `i`, de `0` hasta `n-2`:
   - inicializar la **posición del menor** en `i`;
   - recorrer las posiciones `j` de `i+1` al final; si el elemento en `j` es **menor**, **actualizar** la posición del menor;
   - **intercambiar** el elemento de `i` con el de la posición del menor.
2. Tras `n-1` pasadas, el último elemento **ya quedó en su lugar**.

*Ej.:* en `[45, 12, 77, 8, 27, 60]` la primera pasada ubica el 8 en la posición 0; al final quedan `[8, 12, 27, 45, 60, 77]`.

**Sobre el `return`:** no hace falta, porque la lista es **mutable** y **se pasa por referencia**; la función ordena la lista original (igual que `sort()`). En PSeInt los arreglos también se pasan por referencia.

**Costo:** comparaciones **siempre `n(n-1)/2`** (con 6 elementos, 15), obtenidas sumando `(n-1)+(n-2)+…+1`; intercambios **como mucho `n-1`**; orden **O(n²)**.

**Ventaja:** **pocos intercambios** (conviene si mover datos es costoso). **Desventaja:** hace **todas las comparaciones** aunque la lista ya esté ordenada, y es lento en listas grandes (con 1000 elementos, casi medio millón de comparaciones).

## 12.5 Método de burbuja

> **Idea:** se comparan elementos **vecinos de a pares** y, si están en el orden equivocado, se intercambian; en cada pasada el **mayor sube hasta el final**, como una burbuja.

**Algoritmo:**
1. Recorrer la lista comparando cada elemento con su vecino siguiente.
2. Si el primero **es mayor** que el segundo, **intercambiarlos**.
3. Al terminar la pasada, el **mayor quedó último**.
4. Repetir con **un elemento menos**, hasta `n-1` pasadas.

*Por qué el rango interior es `n-1-i`:* antes de la pasada `i` ya quedaron `i` elementos ubicados al final; no hace falta volver a compararlos. Y el índice interior llega hasta `n-2` porque se compara con el siguiente.

**Orden decreciente:** alcanza con invertir el signo de la comparación; con letras funciona igual que con números.

**Burbuja mejorada (bandera):** si en una pasada **no hubo ningún intercambio**, la lista ya está ordenada y se puede terminar antes. Se usa un indicador que se pone en falso al comenzar cada pasada y en verdadero ante cualquier intercambio; el `while` continua **mientras queden pasadas y el indicador esté activo**, lo que además da **una sola salida** al ciclo (como pide la programación estructurada).

## 12.6 Comparación de métodos

|                     | Selección                    | Burbuja básica       | Burbuja mejorada                       |
|---------------------|------------------------------|----------------------|----------------------------------------|
| Comparaciones       | `n(n-1)/2` siempre           | `n(n-1)/2`           | de `n-1` a `n(n-1)/2`                  |
| Intercambios        | `n-1`                        | hasta `n(n-1)/2`     | de 0 a `n(n-1)/2`                      |
| Si ya está ordenada | Hace todas las comparaciones | Hace todo el trabajo | **Una sola pasada**                    |
| Orden               | **O(n²)**                    | **O(n²)**            | **O(n²)** y **O(n)** en el mejor caso  |
| Conviene cuando     | Mover los datos es costoso   | —                    | La lista está ordenada o casi ordenada |

**Medición con la lista de 6 elementos** (`[45, 12, 77, 8, 27, 60]`):

| Método                                          | Ya ordenada | Del ejemplo | Invertida |
|-------------------------------------------------|-------------|-------------|-----------|
| Selección (comparaciones / intercambios)        | 15 / 5      | 15 / 5      | 15 / 5    |
| Burbuja mejorada (comparaciones / intercambios) | 5 / 0       | 14 / 7      | 15 / 15   |

**Escalamiento:** 6 elementos → 15 comparaciones · 60 → 1.770 · 600 → 179.700 · 1000 → 499.500.

> *"Cuando la lista se hace 10 veces más grande, las comparaciones crecen unas 100 veces: eso es O(n²). Por eso para listas grandes se usan los métodos avanzados, de orden O(n log n)."*

**Nota práctica:** *"cada intercambio son 3 asignaciones, por eso con listas desordenadas burbuja suele tardar más que selección, aunque las dos sean O(n²)."*

## 12.7 `sort()` y `sorted()`

| Operación       | Efecto                                                     | Devuelve          |
|-----------------|------------------------------------------------------------|-------------------|
| `lista.sort()`  | Ordena **la misma lista** (in situ)                        | **`None`**        |
| `sorted(lista)` | Crea una **lista nueva** ordenada y deja la original igual | La lista ordenada |

**Opciones:** `reverse` invertido para orden **decreciente**; `key` recibe una función que se aplica a cada elemento antes de comparar (por ejemplo `str.lower` para ordenar palabras ignorando mayúsculas).

> **Python usa Timsort, O(n log n).** En la materia se programan selección y burbuja a mano para entender cómo funcionan; `sort` y `sorted` sirven para **verificar** el resultado.

## 12.8 Intercalación

> **Combinar dos listas ya ordenadas** en una tercera **también ordenada**, sin volver a ordenar nada: se comparan los primeros de cada lista y se copia el menor; cuando una se termina, se copia lo que sobra de la otra.

**Algoritmo:** (1) lista de salida vacía y un índice por cada lista; (2) **mientras ambas tengan elementos**, comparar los primeros pendientes, **copiar el menor** a la salida y avanzar el índice de esa lista; (3) cuando una se agote, **copiar todo lo que sobra** de la otra (dos bloques finales, de los cuales solo entra al ciclo el de la lista con elementos restantes).

**Propiedades:** cada elemento se copia **una sola vez** → a lo sumo `n + m - 1` comparaciones → **O(n + m)**; es la **base de la ordenación externa** y del **mergesort**; **A y B deben estar ordenadas** previamente.

---

# BLOQUE 13 — Búsqueda

## 13.1 Búsqueda secuencial

> También **lineal**: recorre la lista **elemento por elemento** hasta encontrar el dato. Es la base de la búsqueda del menor en el método de selección.

**Comportamiento:** recorre las posiciones; en cada una compara el elemento con el buscado y, si coincide, **devuelve la posición** y termina; si se agota la lista **devuelve -1**.

**Propiedades:** **O(n)** en el peor caso · **no requiere lista ordenada** · el valor **-1** es el centinela de "no existe" y permite conservar la **única salida** de la programación estructurada.

## 13.2 Búsqueda binaria

> Requiere lista **ordenada**; en cada paso **se descarta una mitad** del espacio de búsqueda.

**Algoritmo:** (1) límites inferior (0) y superior (última posición); (2) mientras el intervalo sea válido, calcular el **elemento medio**; (3) si coincide, devolver la posición; si el valor del medio es **menor**, el intervalo se reduce a la **mitad derecha**; si es **mayor**, a la **mitad izquierda**; (4) si el intervalo queda vacío, devolver **-1**.

**Propiedades:** **O(log n)** (unas 10 comparaciones para 1000 elementos) · **precondición:** lista ordenada · **postcondición:** devuelve el índice o -1.

*Ej.:* en la lista ordenada `[8, 12, 27, 45, 60]`, buscar 27 descarta la mitad izquierda y termina en la posición 2.

---

# BLOQUE 14 — Recursividad

## 14.1 Concepto y requisitos

> Una función es **recursiva** cuando, para resolver un problema, **se llama a sí misma con una versión más chica del mismo problema**, hasta llegar a un caso tan simple que se resuelve directamente.

> **Idea clave:** resolver un problema grande usando la solución de uno más chico de la misma forma.

- **Cotidiano:** para subir una escalera de 10 escalones, subo uno y después subo una escalera de 9. (Muñecas eslovacas: dentro de una hay otra más pequeña, hasta llegar a la que ya no se abre.)
- **Matemático:** `n! = n × (n-1)!` y `0! = 1`.
- **En la materia:** ya se usa en los **recorridos de árboles binarios**.

| # | Requisito                  | Descripción                                                                                           |
|---|----------------------------|-------------------------------------------------------------------------------------------------------|
| 1 | **Caso base**              | Condición en la que la función **responde sin volver a llamarse**; es lo que **detiene** la recursión |
| 2 | **Caso recursivo**         | La función **se llama a sí misma** para resolver una parte del problema                               |
| 3 | **Acercarse al caso base** | Cada llamada recibe un problema **más chico** (`n-1`, una lista más corta…); si no, nunca termina     |

## 14.2 Anatomía

**Método de 5 pasos:**
1. **Definir qué devuelve** — el factorial de `n` devuelve el producto `1 × 2 × … × n`.
2. **Encontrar el caso base** — el caso más simple: `0! = 1`.
3. **Achicar el problema** — si se conoce `(n-1)!`, entonces `n! = n × (n-1)!`.
4. **Confiar en la llamada** — suponer que la llamada recursiva funciona y usar su resultado.
5. **Verificar que termina** — `n` baja de a 1 en cada llamada, así que llega a 0.

> **"La definición matemática se vuelve código":** el factorial de `n` vale **1** cuando `n` es `0`, y vale **n multiplicado por el factorial de n menos 1** cuando `n` es mayor que `0`. *Cada renglón de la definición es una rama del `if`.*

**El `return` recursivo** combina **el dato del caso actual** con **el resultado de la llamada recursiva** (por ejemplo, multiplicando `n` por el factorial de `n-1`).

## 14.3 Pila de llamadas

> Cada invocación guarda un **registro** con sus parámetros y el punto donde quedó; los registros se **apilan** (LIFO, como una pila de platos).

- **Al llamar:** se agrega un registro arriba (**apilar**).
- **Al llegar al caso base:** se devuelve un valor y empieza el regreso.
- **Al devolver:** se quita el registro de arriba (**desapilar**) y la llamada anterior continúa donde quedó.

**Ida:** se apilan las llamadas 4, 3, 2, 1 y 0, cada una esperando. **Vuelta:** al desapilar, cada llamada retoma con el resultado recibido y lo combina con su propio dato (1, luego 2, luego 6, luego 24).

> *"Ninguna multiplicación se hace en la ida: todas esperan a que llegue el caso base."*

| Característica          | Descripción                                                     |
|-------------------------|-----------------------------------------------------------------|
| **Se llama a sí misma** | En el cuerpo aparece una llamada a la misma función             |
| **Divide el problema**  | Cada llamada trabaja con una parte más chica                    |
| **Variables propias**   | Cada llamada tiene **su propia copia** de parámetros y locales  |
| **Usa la pila**         | Las llamadas pendientes quedan en memoria hasta que terminan    |
| **Ida y vuelta**        | Primero todas las llamadas, después se resuelven los resultados |

**Ventajas:** código corto y claro; natural para árboles; se parece a la definición matemática.
**Desventajas:** usa más memoria (la pila); puede ser más lenta que un ciclo; Python corta a las ~1000 llamadas anidadas.

> *"Todo lo que se resuelve con recursividad también se puede resolver con ciclos, y al revés."*

## 14.4 Casos típicos

| Problema                | Idea de la descomposición                                                                           | Resultado                                     |
|-------------------------|-----------------------------------------------------------------------------------------------------|-----------------------------------------------|
| **Suma de una lista**   | El **primer elemento** más la **suma del resto**                                                    | `[3, 5, 2, 7]` → **17**                       |
| **Potencia**            | `b` elevado a `e` es `b` por `b` elevado a `(e-1)`                                                  | `potencia(2, 5)` → **32**                     |
| **Contar dígitos**      | El número tiene **1 dígito más** que el mismo número **sin su última cifra**                        | `4096` → **4**                                |
| **Invertir una cadena** | La **inversión del resto** concatenada con el **primer carácter**                                   | `"hola"` → **"aloh"**                         |
| **Palíndromo**          | Si el primer y el último carácter **difieren**, no lo es; si coinciden, se verifica **el interior** | `"neuquen"` → **True**; `"padel"` → **False** |

## 14.5 Errores y `RecursionError`

**Síntoma:** sin caso base (o sin acercarse a él), la pila se llena de llamadas que nunca terminan y Python lanza `RecursionError` con el mensaje *"maximum recursion depth exceeded"*.

> *"Python corta en unas **1000 llamadas anidadas** (`sys.getrecursionlimit()`). Es una **protección, no un objetivo**: una buena recursión termina mucho antes."*

| Error típico                  | Síntoma                                                                                    |
|-------------------------------|--------------------------------------------------------------------------------------------|
| **Sin caso base**             | La función se llama para siempre → `RecursionError`                                        |
| **No se acerca al caso base** | Llamar con `n` en vez de `n-1`, o con `n+1`                                                |
| **Caso base inalcanzable**    | Si `n` empieza negativo, la condición `n == 0` nunca se cumple                             |
| **Olvidar el `return`**       | Se hace la llamada recursiva, pero **su resultado se pierde** y la función devuelve `None` |

**Variante robusta:** validar la entrada (por ejemplo, que `n` no sea negativo) **antes** de recursionar, para que el fallo sea explícito y controlado.

## 14.6 Eficiencia y memoización

**Fibonacci recursivo:** cada número es la suma de los dos anteriores y la función **se llama dos veces** en cada paso. El problema detectado: `fib(3)` se calcula **2 veces** y `fib(2)` **3 veces**; `fib(5)` devuelve 5 pero hace **15 llamadas**.

| n  | Llamadas recursivas | Pasos del ciclo iterativo |
|----|---------------------|---------------------------|
| 5  | 15                  | 5                         |
| 10 | 177                 | 10                        |
| 20 | 21.891              | 20                        |
| 30 | 2.692.537           | 30                        |

> *"La cantidad de llamadas crece muy rápido: casi se duplica cada vez que `n` aumenta en 1."*

**Versión iterativa:** dos variables consecutivas que se van actualizando en cada vuelta, sin recursión.

**¿Cuándo cada una?** *Recursiva:* árboles, problemas que se dividen solos, código más claro. *Iterativa:* cuando la recursión repite cálculos o es muy profunda.

**Memoización:** guardar el resultado de cada llamada la primera vez que se calcula; si se vuelve a pedir, se devuelve el valor guardado.

| Implementación          | Descripción                                                                                                                          |
|-------------------------|--------------------------------------------------------------------------------------------------------------------------------------|
| **Diccionario**         | Diccionario de resultados ya calculados; antes de calcular se consulta si la clave está y, si lo está, se devuelve el valor guardado |
| **Biblioteca estándar** | El decorador `lru_cache` de `functools`, con `maxsize=None` para cachear sin límite                                                  |

**Efecto:** `fib(30)` pasa de 2.692.537 llamadas a **31 cálculos distintos**; `fib(100)` se resuelve al instante.

## 14.7 Tipos de recursividad

| Tipo | Definición | Ejemplo |
|---|---|---|
| **Directa** | La función se llama a sí misma | factorial |
| **Indirecta** | Una función llama a otra, que a su vez llama a la primera | paridad (dos funciones mutuas, cada una con su caso base) |
| **Simple** | **Una sola** llamada recursiva en cada ejecución | factorial |
| **Múltiple** | **Más de una** llamada recursiva en cada ejecución | Fibonacci |

---

# BLOQUE 15 — Árboles

## 15.1 Concepto y terminología

> **Estructura de datos no lineal y jerárquica**: los elementos (**nodos**) se organizan en **niveles**; cada nodo puede tener **varios sucesores pero un único antecesor**.

| Tipo          | Característica                               | Ejemplos                       |
|---------------|----------------------------------------------|--------------------------------|
| **Lineal**    | Cada elemento tiene a lo sumo **un sucesor** | listas, pilas, colas, vectores |
| **No lineal** | Un elemento puede tener **varios sucesores** | árboles y grafos               |

**Propiedades:** el **árbol vacío** no tiene nodos; si no es vacío tiene un **único nodo raíz**; **sin ciclos** (desde la raíz hay un solo camino hasta cada nodo).

**Ejemplos reales:** sistema de archivos, organigramas, árbol genealógico, índice de un libro, árbol de decisiones.

| Término                         | Definición                                                                   |
|---------------------------------|------------------------------------------------------------------------------|
| **Nodo**                        | Cada elemento del árbol; guarda un dato                                      |
| **Raíz**                        | Nodo de arriba, sin padre                                                    |
| **Arista (rama)**               | Conexión entre dos nodos                                                     |
| **Padre / hijo**                | Relación directa entre nodos                                                 |
| **Hermanos**                    | Nodos con el mismo padre                                                     |
| **Hoja**                        | Nodo sin hijos                                                               |
| **Nodo interno**                | Tiene al menos un hijo                                                       |
| **Subárbol**                    | Un nodo junto con todos sus descendientes                                    |
| **Nivel / profundidad**         | Cantidad de aristas desde la raíz (la raíz está en el nivel 0)               |
| **Altura del árbol**            | **Nivel máximo de sus hojas**                                                |
| **Grado de un nodo**            | Cantidad de hijos                                                            |
| **Grado del árbol**             | El **mayor grado** entre sus nodos                                           |
| **Camino**                      | Secuencia de nodos unidos por aristas; su longitud es la cantidad de aristas |
| **Antecesores / descendientes** | Relación de jerarquía respecto de un nodo                                    |

> *Algunos autores cuentan los niveles desde 1; lo importante es usar siempre el mismo criterio.*

## 15.2 Árbol binario

> Árbol en el que cada nodo tiene **como máximo dos hijos**: el **izquierdo** y el **derecho**. **El orden importa**: no es lo mismo un hijo a la izquierda que a la derecha.

| Tipo           | Definición                                                                                 |
|----------------|--------------------------------------------------------------------------------------------|
| **Lleno**      | Todos los nodos internos tienen 2 hijos y **todas las hojas están en el mismo nivel**      |
| **Completo**   | Todos los niveles llenos salvo quizá el último, que se completa **de izquierda a derecha** |
| **Degenerado** | Cada nodo tiene un solo hijo; se comporta como una **lista enlazada**                      |

## 15.3 Representación en Python

> Cada nodo es un **objeto** que guarda el dato y **dos referencias** (subárbol izquierdo y subárbol derecho). **`None` indica que no hay hijo.**

**Elementos:** una **clase** con un **método constructor** que recibe el dato; tres **atributos de instancia** —el **dato**, la referencia **izquierda** y la referencia **derecha**, ambas inicialmente `None`—. La **construcción** se hace asignando nodos a esos atributos, primero la raíz y luego los subárboles. Los **campos de las hojas valen `None`**.

## 15.4 Recorridos

> Visitar **todos los nodos una sola vez**; como la estructura no es lineal, hay varias formas de hacerlo.

| Recorrido       | Orden                                    | Uso típico                                  |
|-----------------|------------------------------------------|---------------------------------------------|
| **Preorden**    | Raíz → Izquierdo → Derecho               | Copiar un árbol; notación **prefija**       |
| **Inorden**     | Izquierdo → Raíz → Derecho               | En un ABB, **devuelve los datos ordenados** |
| **Postorden**   | Izquierdo → Derecho → Raíz               | Liberar o borrar nodos; calcular tamaños    |
| **Por niveles** | Nivel 0, nivel 1, nivel 2… (izq. a der.) | Recorrido en **amplitud**; usa una **cola** |

> **Truco:** el nombre indica **cuándo** se visita la raíz: **PRE** (antes), **IN** (en el medio), **POST** (después). Los tres primeros son **en profundidad** y se programan con **recursividad**.

**Anatomía común de los tres en profundidad:** **caso base** = si el nodo es `None` (subárbol vacío) no se hace nada; **caso recursivo** = aplicar la misma función al subárbol izquierdo y al derecho; **lo único que cambia** es **en qué momento se imprime** el dato del nodo actual.

**Recorrido por niveles (amplitud):** se crea una **cola** (FIFO) con la raíz; mientras la cola no esté vacía se **extrae el primero**, se imprime su dato y se **agregan al final** los hijos izquierdo y derecho, si existen. La FIFO garantiza **terminar un nivel antes de pasar al siguiente**.

*Ejemplo (árbol con raíz 50, hijos 30 y 70, etc.):* preorden 50, 30, 20, 40, 70, 60, 80 · inorden 20, 30, 40, 50, 60, 70, 80 · postorden 20, 40, 30, 60, 80, 70, 50 · por niveles 50, 30, 70, 20, 40, 60, 80.

## 15.5 Árbol binario de búsqueda

> Árbol binario que cumple, **para cada nodo**: todo lo del **subárbol izquierdo es menor** que el nodo y todo lo del **subárbol derecho es mayor**. Normalmente **no se admiten repetidos**.

**Consecuencias:** el **inorden devuelve los datos ordenados**; se puede **buscar descartando una mitad** en cada paso.

**Inserción:** si se llega a una posición **vacía**, **se crea el nodo** con el dato; si el dato es **menor**, se inserta en el **subárbol izquierdo**; si es **mayor**, en el **derecho**; si es **igual**, **no se hace nada**. En todos los casos se devuelve el nodo para poder **reasignar** la referencia en el nivel superior.

*Ej.:* insertar 65 en el árbol de raíz 50: es mayor que 50 → derecha; menor que 70 → izquierda; mayor que 60 → derecha, donde estaba vacío.*

**Búsqueda:** caso base (nodo `None` → no está); si coincide → encontrado; si es menor → subárbol izquierdo; si es mayor → subárbol derecho.

**Altura:** caso base (`None` → -1); caso recursivo → 1 + el máximo de las alturas de los dos subárboles.

**Costo:** cada comparación **baja un nivel**, así que depende de la **altura**.

| Tipo de ABB                                     | Altura        | Con 1.000.000 de datos    |
|-------------------------------------------------|---------------|---------------------------|
| **Balanceado**                                  | `h ≈ log₂(n)` | unas **20** comparaciones |
| **Degenerado** (inserción en orden ya ordenado) | `h ≈ n`       | hasta **1.000.000**       |

> *"Por eso importa el orden en que se insertan los datos."*

---

# BLOQUE 16 — Grafos

## 16.1 Concepto y terminología

> **Estructura no lineal** formada por un conjunto de **vértices (nodos)** unidos por **aristas (arcos)**. Sirve para representar **relaciones entre elementos**. Se nota `G = (V, A)`.

- **Vértice:** cada elemento (ciudad, persona, computadora).
- **Arista:** la conexión entre dos vértices (ruta, amistad, cable).

**Dónde aparecen:** mapas y rutas (ciudades = vértices, rutas = aristas; el GPS busca el camino más corto) · redes sociales (personas = vértices) · redes de computadoras (equipos = vértices, enlaces = aristas) · plan de estudios (materias = vértices, correlatividades = aristas dirigidas).

> *"Siempre que el problema hable de elementos conectados entre sí, conviene pensar en un grafo."*

|                  | **Árbol**                                | **Grafo**                               |
|------------------|------------------------------------------|-----------------------------------------|
| Raíz / jerarquía | Tiene una **raíz** y relación padre-hijo | **No hay raíz** ni jerarquía            |
| Caminos          | **Un único camino** entre dos nodos      | Puede haber **varios caminos y ciclos** |
| Ciclos           | **No tiene ciclos**                      | **Sí puede tener ciclos**               |

> *"Un árbol es un **caso particular de grafo**: un grafo conexo y sin ciclos."*

| Término                 | Definición                                       |
|-------------------------|--------------------------------------------------|
| **Adyacentes**          | Dos vértices unidos por una arista               |
| **Incidente**           | Una arista es incidente a los vértices que une   |
| **Vecinos**             | Los vértices adyacentes a uno dado               |
| **Grado de un vértice** | Cantidad de aristas que llegan a él              |
| **Orden**               | Cantidad de vértices                             |
| **Tamaño**              | Cantidad de aristas                              |
| **Camino**              | Secuencia de vértices unidos por aristas         |
| **Longitud**            | Cantidad de aristas del camino                   |
| **Camino simple**       | No repite vértices                               |
| **Ciclo**               | Camino que empieza y termina en el mismo vértice |
| **Grafo conexo**        | Existe un camino entre cualquier par de vértices |

> **Teorema de la mano alzada:** la **suma de los grados** es igual al **doble del número de aristas** (en el ejemplo del material: 12 = 2 × 6).

## 16.2 Tipos de grafos

| Tipo                   | Definición                                                                                                                           |
|------------------------|--------------------------------------------------------------------------------------------------------------------------------------|
| **No dirigido**        | Las aristas **no tienen sentido**: (A,B) es lo mismo que (B,A). Ej.: amistad                                                         |
| **Dirigido (dígrafo)** | Cada arista **tiene un sentido**: A→B no implica B→A. Ej.: "seguir", calles de mano única                                            |
| **Ponderado**          | Cada arista lleva un **valor numérico (peso o costo)**: distancia, tiempo, precio; permite responder "¿cuál es el camino más corto?" |
| **Completo**           | Cada vértice unido con **todos** los demás; con `n` vértices tiene `n(n-1)/2` aristas                                                |
| **No conexo**          | Tiene **partes aisladas**                                                                                                            |
| **Con lazo**           | Una arista une un vértice consigo mismo; el lazo **cuenta 2** en el grado                                                            |

En un **dígrafo** cada vértice tiene **grado de entrada** y **grado de salida**.

**Grafo ponderado en Python:** un **diccionario de diccionarios** —clave = vértice, valor = diccionario de vecinos con su peso—; el acceso a una arista ponderada se hace en **dos niveles**.

## 16.3 Matriz de adyacencia

> Tabla de `n × n` (`n` = cantidad de vértices); la celda vale **1** si hay arista entre los vértices correspondientes y **0** si no la hay.

- En un grafo **no dirigido es simétrica** (`M[i][j] = M[j][i]`); en un **dígrafo** no tiene por qué serlo.
- En un grafo **ponderado** se guarda el **peso** en lugar del 1.
- **La suma de una fila da el grado** del vértice.

**Procedimiento:** se define la lista de vértices y con `len()` se obtiene `n`; se construye una matriz **n × n de ceros** (creando cada fila de forma independiente); la función **agregar arista** obtiene el índice de cada vértice con `index()`, pone 1 en `[i][j]` y también en `[j][i]` (simetría por ser no dirigido); luego se recorren las aristas del ejemplo y se muestran las filas y la existencia de aristas concretas.

*Ej.:* con la matriz del material, la celda `[1][3]` vale 1 (existe la arista B–D) y `[0][4]` vale 0 (no existe A–E).

## 16.4 Lista de adyacencia

> Para cada vértice se guarda **la lista de sus vecinos**; solo se almacenan las aristas que existen, por eso ocupa **menos memoria** en grafos con pocas conexiones. En Python se arma con un **diccionario** (clave = vértice, valor = lista de vecinos).

**Procedimiento:** diccionario vacío como grafo; función **agregar vértice** que crea la lista vacía solo si el vértice no existe; función **agregar arista** que asegura la existencia de ambos vértices, agrega el vecino en cada sentido (**esa segunda línea se quita si el grafo es dirigido**); y al final se muestran los vecinos de cada vértice y su **grado**, que es **la longitud de la lista**.

|                       | **Matriz**               | **Lista**                                 |
|-----------------------|--------------------------|-------------------------------------------|
| Memoria               | Siempre `n × n` celdas   | Solo vértices + aristas existentes        |
| ¿Existe la arista?    | **Inmediato**: una celda | Hay que **recorrer** la lista del vértice |
| Vecinos de un vértice | Recorrer la fila         | **Directo**: la lista                     |
| Agregar un vértice    | **Costoso**              | **Fácil**                                 |
| Conviene cuando       | Grafo **denso**          | Grafo **disperso**                        |

> *"En la práctica la mayoría de los grafos son dispersos, por eso la lista de adyacencia es la representación más usada."*

## 16.5 BFS y DFS

> Recorrer = visitar todos los vértices una vez. **A diferencia del árbol hay que marcar los visitados**, porque los ciclos podrían hacer volver a un vértice.

**BFS (en anchura, con cola FIFO):** se inicializa la lista de visitados con el vértice de inicio y se lo encola; mientras la cola no esté vacía se **extrae el primero**, se recorren sus vecinos y cada vecino **no visitado** se marca y **encola**; al final se devuelve la lista de visitados, que es también el **orden de recorrido**.

**DFS (en profundidad, recursivo):** se marca el vértice actual como visitado; se recorren sus vecinos y cada vecino **no visitado** se visita **recursivamente**; se devuelve la lista de visitados.

**DFS iterativo (con pila):** se apila el vértice inicial; mientras la pila no esté vacía se extrae el tope, se saltean los ya visitados, se marca y se apilan sus vecinos **en orden inverso**.

*Resultados sobre el grafo de ejemplo desde "A":* BFS → A, B, C, D, E · DFS → A, B, C, E, D.

> *"BFS se parece al recorrido por niveles del árbol; DFS, al preorden."*

---

# BLOQUE 17 — Complejidad

## 17.1 Notación O

Describe **cómo crece el costo** de un algoritmo en función del tamaño `n` de la entrada.

| Notación              | Significado                            | Ejemplo                                    |
|-----------------------|----------------------------------------|--------------------------------------------|
| **O(1)**              | **Constante**                          | Acceso `lista[i]`, `len(lista)`            |
| **O(log n)**          | **Logarítmica** (se reduce a la mitad) | Búsqueda binaria                           |
| **O(n)**              | **Lineal**                             | Búsqueda secuencial, recorrer una lista    |
| **O(n log n)**        | **Cuasi lineal**                       | Timsort (el `sort()` de Python), mergesort |
| **O(n²)**             | **Cuadrática**                         | Selección, burbuja                         |
| **O(2ⁿ)** / **O(n!)** | **Exponencial / factorial**            | Fibonacci recursivo ingenuo                |

**Consecuencia práctica con 1.000 de elementos:** lineal ≈ 1.000 operaciones · `O(n log n)` ≈ 10.000 · `O(n²)` = **1.000.000**. Con 1.000.000 de elementos, el cuadrático necesitaría **10¹²** operaciones.

## 17.2 Tabla de complexidades

| Operación                       | Complejidad                                   | Observación                      |
|---------------------------------|-----------------------------------------------|----------------------------------|
| Acceder a `lista[i]`            | **O(1)**                                      | Acceso directo                   |
| Agregar/eliminar al final       | **O(1)** amortizado                           |                                  |
| Insertar/eliminar en el medio   | **O(n)**                                      | Desplaza elementos               |
| Buscar en una lista             | **O(n)**                                      | Secuencial                       |
| Buscar en una lista ordenada    | **O(log n)**                                  | Binaria                          |
| Ordenar con selección/burbuja   | **O(n²)**                                     | Siempre las mismas comparaciones |
| Burbuja mejorada (mejor caso)   | **O(n)**                                      | Lista ya ordenada                |
| `sort()` / `sorted()` (Timsort) | **O(n log n)**                                |                                  |
| Intercalar dos listas ordenadas | **O(n + m)**                                  | Base del mergesort               |
| Recorrido de un árbol binario   | **O(n)**                                      | `n` = nodos                      |
| Buscar en un ABB                | **O(log n)** balanceado / **O(n)** degenerado | Depende de la altura             |
| BFS / DFS de un grafo           | **O(V + E)**                                  | Vértices + aristas               |
| Fibonacci recursivo             | **O(2ⁿ)**                                     | Explosivo                        |
| Fibonacci memoizado / iterativo | **O(n)**                                      |                                  |

---

# BLOQUE 18 — Cierre

## 18.1 Errores conceptuales frecuentes

| # | Trampa | Corrección |
|---|---|---|
| 1 | `print "Hola"` (sintaxis de Python 2) | `print("Hola")` |
| 2 | `input()` devuelto como número | **Siempre devuelve `str`**: convertir con `int()`/`float()` |
| 3 | `=` en lugar de `==` | `=` asigna; `==` compara |
| 4 | Concatenar texto con número | Convertir con `str()` o usar f-strings |
| 5 | Asignar a la variable el resultado de `sort()` | `sort()` devuelve `None`; usar `sorted()` |
| 6 | Confundir `remove()` con `pop()` | Por **valor** vs. por **posición** |
| 7 | Acceder a una clave inexistente del diccionario | Usar `get(clave, valor_por_defecto)` |
| 8 | Esperar el límite superior en `range()` | Siempre se **excluye** |
| 9 | Intercambiar sin auxiliar | Usar la asignación simultánea de dos variables |
| 10 | Matriz con filas compartidas | Construir cada fila de forma independiente |
| 11 | No cerrar el archivo | Usar el bloque `with` |
| 12 | `write()` sin salto de línea | Agregar el `\n` (o usar `print(..., file=...)`) |
| 13 | Recursión sin caso base | `RecursionError` |
| 14 | Olvidar el `return` en la recursión | Devuelve `None` |
| 15 | `while` sin modificar la variable de control | Bucle infinito |
| 16 | `else` sin `if` | El `else` siempre acompaña a un `if` |
| 17 | Indentación inconsistente | `IndentationError`; usar 4 espacios |
| 18 | Modificar una global sin `global` | `UnboundLocalError` |
| 19 | `sort()` sobre una tupla | Las tuplas son inmutables → `sorted()` |
| 20 | Confundir `is` con `==` | `is` compara identidad; `==`, valor |
| 21 | Recorrer un grafo sin marcar visitados | Bucle infinito por ciclos |

## 18.2 Referencia de sintaxis

| Constructo            | Forma                                                | Para qué sirve                                       |
|-----------------------|------------------------------------------------------|------------------------------------------------------|
| Salida                | `print(...)`                                         | Mostrar datos en pantalla                            |
| Entrada               | `input(mensaje)`                                     | Leer una línea del teclado (devuelve texto)          |
| Conversión            | `int()`, `float()`, `str()`, `bool()`                | Cambiar el tipo de un valor                          |
| Tipo de un valor      | `type(x)`, `isinstance(x, tipo)`                     | Consultar el tipo                                    |
| Condicional           | `if … elif … else`                                   | Selección de un bloque según una condición           |
| Ciclo condicional     | `while condición`                                    | Repetición indeterminada                             |
| Ciclo sobre rango     | `for i in range(a, b, paso)`                         | Repetición determinada por conteo                    |
| Ciclo sobre colección | `for elemento in colección`                          | Repetición sobre los elementos                       |
| Índices enumerados    | `enumerate(colección)`                               | Índice y valor en una sola vuelta                    |
| Salir del ciclo       | `break`                                              | Detener el ciclo                                     |
| Saltar iteración      | `continue`                                           | Ir a la siguiente vuelta                             |
| Función               | `def nombre(parámetros)`                             | Declarar una función                                 |
| Retorno               | `return valor`                                       | Devolver un valor (o varios, separados por coma)     |
| Ámbito global         | `global nombre`                                      | Referirse a la variable global dentro de una función |
| Lista                 | `[ ]`, `list()`                                      | Colección ordenada y modificable                     |
| Tupla                 | `( )`, `tuple()`                                     | Colección ordenada e inmutable                       |
| Conjunto              | `{ }`, `set()`                                       | Elementos únicos, sin orden                          |
| Diccionario           | `{ "clave": valor }`, `dict()`                       | Pares clave–valor                                    |
| Rebanada              | `lista[inicio:fin:paso]`                             | Extraer una porción (paso negativo invierte)         |
| Apertura de archivo   | `open(nombre, modo)`                                 | Abrir (o crear) un archivo                           |
| Bloque seguro         | `with open(...) as f:`                               | Abre, usa y cierra automáticamente                   |
| Codificación          | `json.dumps`, `json.loads`, `json.dump`, `json.load` | Serializar y deserializar JSON                       |
| Cola                  | `collections.deque`                                  | FIFO para BFS y recorridos por niveles               |
| Memoización           | `functools.lru_cache`                                | Cachear resultados recursivos                        |
| Importar              | `import módulo`, `from módulo import elemento`       | Usar una biblioteca                                  |

## 18.3 Glosario

| Término                  | Definición                                                              |
|--------------------------|-------------------------------------------------------------------------|
| **Algoritmo**            | Secuencia ordenada y finita de pasos para resolver un problema          |
| **Pseudocódigo**         | Escritura formal de un algoritmo en lenguaje natural estructurado       |
| **Literal**              | Valor primitivo escrito directamente en el programa                     |
| **Tipado dinámico**      | El tipo se determina en tiempo de ejecución, según el valor             |
| **Tipado fuerte**        | No permite mezclar tipos incompatibles sin conversión explícita         |
| **Indentación**          | Sangría que en Python define la pertenencia a un bloque                 |
| **Ámbito**               | Zona del programa donde un nombre es visible y válido                   |
| **Estructura de datos**  | Forma de organizar y relacionar datos                                   |
| **Estructura no lineal** | Donde un elemento puede tener varios sucesores (árboles, grafos)        |
| **Registro**             | Agrupación de campos heterogéneos identificados por nombre              |
| **Vector / array**       | Secuencia lineal de elementos del mismo tipo, acceso por índice         |
| **ABB**                  | Árbol binario de búsqueda: menores a la izquierda, mayores a la derecha |
| **Recorrido**            | Visita ordenada de todos los nodos/vértices de una estructura           |
| **Complejidad**          | Medida del crecimiento del costo de un algoritmo en función de `n`      |
| **Persistencia**         | Capacidad de conservar los datos más allá de la ejecución del programa  |
| **Serialización**        | Conversión de datos estructurados a texto (o a la inversa)              |

---
