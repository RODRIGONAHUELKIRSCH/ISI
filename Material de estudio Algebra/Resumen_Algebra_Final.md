# RESUMEN COMPLETO DE ÁLGEBRA PARA EXAMEN FINAL

## ÍNDICE

1. [Lógica Matemática](#1-lógica-matemática)
2. [Producto Cartesiano y Relaciones](#2-producto-cartesiano-y-relaciones)
3. [Sistemas de Numeración e Inducción](#3-sistemas-de-numeración-e-inducción)
4. [Funciones y Sucesiones](#4-funciones-y-sucesiones)
5. [Ecuaciones, Inecuaciones y Recursividad](#5-ecuaciones-inecuaciones-y-recursividad)
6. [Trigonometría Plana](#6-trigonometría-plana)
7. [Geometría Analítica (ℝ², ℝ³ e ℝⁿ)](#7-geometría-analítica-ℝ²-ℝ³-e-ℝⁿ)
8. [Matrices y Determinantes](#8-matrices-y-determinantes)

---

## SIMBOLOGÍA MATEMÁTICA BÁSICA (GLOSARIO)

Antes de comenzar, aquí está la explicación de los símbolos más utilizados:

| Símbolo  | Se Lee                                    | Significado                                        | Ejemplo                                                                |
|----------|-------------------------------------------|----------------------------------------------------|------------------------------------------------------------------------|
| ∈        | "pertenece a"                             | Un elemento está dentro de un conjunto             | 3 ∈ ℕ (3 pertenece a los naturales)                                    |
| ∉        | "no pertenece a"                          | Un elemento NO está en un conjunto                 | -2 ∉ ℕ (menos 2 no es natural)                                         |
| ⊆        | "está contenido en" o "es subconjunto de" | Todos los elementos de un conjunto están en otro   | ℕ ⊆ ℤ (los naturales están contenidos en los enteros)                  |
| ∪        | "unión"                                   | Se combinan dos conjuntos sin repetir elementos    | ℚ ∪ I = ℝ (racionales union irracionales = reales)                     |
| ∩        | "intersección"                            | Elementos que están en AMBOS conjuntos             | ℤ ∩ ℚ = ℤ (la intersección de enteros y racionales son los enteros)    |
| ×        | "por" o "producto cartesiano"             | Producto entre conjuntos generando pares ordenados | ℝ × ℝ = ℝ² (el plano cartesiano)                                       |
| ∅ o {}   | "conjunto vacío"                          | Un conjunto que no tiene elementos                 | El conjunto de personas de más de 200 años es vacío                    |
| ∀        | "para todo" o "cualquiera que sea"        | Indica universalidad                               | ∀x ∈ ℝ: x² ≥ 0 (para todo real, x al cuadrado es mayor o igual a cero) |
| ∃        | "existe"                                  | Indica existencia de al menos un elemento          | ∃x ∈ ℝ: x + 2 = 5 (existe un número que satisface esta ecuación)       |
| ∃!       | "existe único"                            | Indica que existe exactamente un elemento          | ∃!x ∈ ℝ: x + 2 = 5 (el único valor es x = 3)                           |
| →        | "implica" o "entonces"                    | Si se cumple la primera, se cumple la segunda      | x > 4 → x > 2 (si x es mayor que 4, entonces es mayor que 2)           |
| ↔        | "si y solo si" o "equivale"               | Ambas direcciones implican lo mismo                | x > 0 ↔ x² > 0 (x positivo equivale a x al cuadrado positivo)          |
| ≡        | "equivale" o "es idéntico a"              | Dos expresiones son lógicamente equivalentes       | p → q ≡ ¬p ∨ q                                                         |
| ∧        | "y" (conjunción)                          | Ambas condiciones deben cumplirse                  | x > 0 ∧ x < 5 (x entre 0 y 5)                                          |
| ∨        | "o" (disyunción)                          | Al menos una condición debe cumplirse              | x < 0 ∨ x > 10 (x menor que 0 o mayor que 10)                          |
| ¬        | "no" (negación)                           | Invierte el valor de verdad                        | ¬(p ∧ q) ≡ ¬p ∨ ¬q                                                     |
| /        | "tal que" o "dado que"                    | Condición o restricción                            | {x ∈ ℝ / x² = 4} = {-2, 2}                                             |
| ⇒        | "implica"                                 | Conclusión lógica                                  | p ⇒ q significa si p entonces q                                        |
| ℕ        | "números naturales"                       | {0, 1, 2, 3, 4, ...}                               | ℕ = {0, 1, 2, 3, ...}                                                  |
| ℤ        | "números enteros"                         | {...,-3, -2, -1, 0, 1, 2, 3,...}                   | ℤ incluye negativos y positivos                                        |
| ℚ        | "números racionales"                      | Fracciones de enteros                              | ℚ = {1/2, 3/4, -5/3, 0.25, ...}                                        |
| ℝ        | "números reales"                          | Todos los números en la recta                      | ℝ = {√2, π, 3, -1/2, 0.333..., ...}                                    |
| ℂ        | "números complejos"                       | a + bi donde i² = -1                               | ℂ = {3 + 2i, -1 + i, 5, ...}                                           |
| \|       | "tal que" o "divisible por"               | Depende del contexto                               | {x ∈ ℤ / x \| 6} = divisores de 6                                      |
| mcd(a,b) | "máximo común divisor de a y b"           | Mayor divisor común                                | mcd(12, 18) = 6                                                        |
| mcm(a,b) | "mínimo común múltiplo de a y b"          | Menor múltiplo común                               | mcm(4, 6) = 12                                                         |
| \|x\|    | "valor absoluto de x"                     | Distancia de x al cero                             | \|-5\| = 5, \|3\| = 3                                                  |
| f⁻¹      | "función inversa de f"                    | Función que deshace f                              | Si f(x) = 2x + 3, entonces f⁻¹(x) = (x-3)/2                            |
| ∘        | "composición"                             | Aplicar una función después de otra                | (f ∘ g)(x) = f(g(x))                                                   |
| sen      | "seno"                                    | Función trigonométrica                             | sen(90°) = 1                                                           |
| cos      | "coseno"                                  | Función trigonométrica                             | cos(0°) = 1                                                            |
| tan      | "tangente"                                | Función trigonométrica                             | tan(45°) = 1                                                           |
| logₐ(x)  | "logaritmo base a de x"                   | Exponente al que hay que elevar a para obtener x   | log₂(8) = 3 porque 2³ = 8                                              |
| lim      | "límite"                                  | Valor al que se aproxima una sucesión o función    | lim(x→0) sen(x)/x = 1                                                  |
| Σ        | "suma de"                                 | Sumatoria                                          | Σᵢ₌₁ⁿ i = 1 + 2 + 3 + ... + n                                          |
| ∏        | "producto de"                             | Productorio                                        | ∏ᵢ₌₁³ i = 1 × 2 × 3 = 6                                                |
| det(A)   | "determinante de A"                       | Número asociado a una matriz cuadrada              | det([[a,b],[c,d]]) = ad - bc                                           |
| Tr(A)    | "traza de A"                              | Suma de elementos diagonales                       | Tr([[1,2],[3,4]]) = 1 + 4 = 5                                          |
| dim      | "dimensión"                               | Tamaño o cantidad de elementos                     | dim(ℝ³) = 3                                                            |
| ∂        | "derivada parcial"                        | Derivada respecto a una variable                   | ∂f/∂x es la derivada parcial de f respecto a x                         |
| ∞        | "infinito"                                | Sin límite                                         | ℝ = (-∞, +∞)                                                           |
| ≤        | "menor o igual que"                       | Comparación                                        | 3 ≤ 5 es verdadero                                                     |
| ≥        | "mayor o igual que"                       | Comparación                                        | 7 ≥ 7 es verdadero                                                     |
| ≠        | "distinto de"                             | Diferencia                                         | 3 ≠ 4 es verdadero                                                     |
| ≈        | "aproximadamente igual"                   | Valor cercano                                      | π ≈ 3.1416                                                             |
| ∴        | "por lo tanto" o "entonces"               | Conclusión                                         | a = b y b = c ∴ a = c                                                  |
| ⊥        | "perpendicular a" o "ortogonal a"         | Forman ángulo de 90°                               | u ⊥ v significa u es perpendicular a v                                 |
| ∥        | "paralelo a"                              | No se cruzan (en plano) o misma dirección          | u ∥ v significa u es paralelo a v                                      |
| ⋅        | "producto punto" o "producto escalar"     | Multiplicación de vectores                         | u ⋅ v = \|u\|\|v\|cos(θ)                                               |
| ×        | "producto cruz" o "producto vectorial"    | Vector perpendicular a dos dados                   | u × v = vector perpendicular a u y v                                   |
| ∇        | "nabla" o "gradiente"                     | Operador vectorial                                 | ∇f es el gradiente de f                                                |
| ⇒        | "entonces" o "implica"                    | Consecuencia lógica                                | x = 2 ⇒ x² = 4                                                         |
| ⟺        | "si y solo si"                            | Equivalencia lógica                                | x² = 4 ⟺ x = 2 o x = -2                                                |
| ⊕        | "disyunción exclusiva" o "XOR"            | Es verdadero cuando exactamente una es verdadera   | 1 ⊕ 0 = 1, 1 ⊕ 1 = 0                                                   |
| ⇒        | "implicación"                             | Si...entonces                                      | p ⇒ q es falsa solo si p es V y q es F                                 |

---

## 1. LÓGICA MATEMÁTICA

### 1.1 Definición

La **Lógica Matemática** es la disciplina que estudia las estructuras formales de los razonamientos para determinar su validez. Se basa en el **Cálculo de Proposiciones**, donde una **proposición** es todo enunciado declarativo del cual se puede afirmar de forma unívoca si es **Verdadero (V)** o **Falso (F)**, pero nunca ambos simultáneamente.

**En palabras simples**: La lógica nos ayuda a determinar si un razonamiento es correcto o no, usando símbolos y reglas precisas.

### 1.2 Principios Fundamentales

- **Principio de Identidad**: Una proposición es siempre igual a sí misma (p ≡ p)
  - *Ejemplo*: "La luna es圆形" ≡ "La luna es圆形" (siempre vraie)

- **Principio de No Contradicción**: Una proposición no puede ser verdadera y falsa simultáneamente
  - *Ejemplo*: No puede ser verdad que "Llueve" Y "No llueve" al mismo tiempo

- **Principio del Tercer Excluido**: Una proposición es verdadera o falsa, no existe tercera opción
  - *Ejemplo*: Una puerta está abierta o cerrada. No hay estado intermedio.

### 1.3 Clasificación de Proposiciones

**Proposiciones Atómicas (Simples)**: Carecen de conectivos lógicos. Son las proposiciones más básicas.
- **Ejemplo**: "El cielo es azul" (solo tiene un componente, no se puede dividir)

**Proposiciones Moleculares (Compuestas)**: Están unidas por operadores lógicos (conectivos).
- **Conectivos básicos**:
  - ∧ (y): ambas deben ser verdaderas
  - ∨ (o): al menos una debe ser verdadera
  - → (implica): si la primera entonces la segunda
  - ↔ (sí y solo si): ambas tienen el mismo valor de verdad
  - ¬ (negación): invierte el valor de verdad

**Ejemplos de proposiciones compuestas**:
- p: "Hoy es lunes" ∧ q: "Tengo examen" → "Hoy es lunes y tengo examen"
- p: "Está soleado" ∨ q: "Está nublado" → "Está soleado o nublado"
- p: "Estudiaste" → q: "Aprobarás" → "Si estudiaste entonces aprobarás"

### 1.4 Tablas de Verdad de Conectivos Lógicos

Las tablas de verdad muestran TODOS los posibles valores de verdad de una proposición compuesta.

| p | q | p ∧ q | p ∨ q | p → q | p ↔ q | ¬p |
|---|---|-------|-------|-------|-------|----|
| V | V | V     | V     | V     | V     | F  |
| V | F | F     | V     | **F** | F     | F  |
| F | V | F     | V     | V     | F     | V  |
| F | F | F     | F     | V     | V     | V  |

**Interpretación con palabras**:
- **p ∧ q (p Y q)**: Solo es verdadero cuando AMBAS son verdaderas
  - *Ejemplo*: "Pedro es alto Y María es rubia" es verdadero solo si ambas condiciones se cumplen.
  
- **p ∨ q (p O q)**: Es verdadero cuando AL MENOS UNA es verdadera
  - *Ejemplo*: "Juan tiene café O Juan tiene té" es verdadero si tiene al menos una de las dos cosas.

- **p → q (Si p ENTONCES q)**: Solo es falso cuando p es verdadero Y q es falso
  - *Ejemplo*: "Si llueve, entonces el piso está mojado" es falso SOLO si llueve Y el piso NO está mojado.

- **p ↔ q (p SI Y SOLO SI q)**: Es verdadero cuando ambas tienen EL MISMO valor
  - *Ejemplo*: "Un número es par SI Y SOLO SI es divisible por 2"

### 1.5 Propiedades del Álgebra Proposicional (Álgebra de Boole)

Estas propiedades permiten simplificar expresiones lógicas complejas:

- **Idempotencia**: p ∧ p ≡ p | p ∨ p ≡ p
  - *Ejemplo*: "Hace frío Y hace frío" equivale a "Hace frío"
  
- **Conmutativa**: p ∧ q ≡ q ∧ p | p ∨ q ≡ q ∨ p
  - *Ejemplo*: "Es de día Y hace sol" equivale a "Hace sol Y es de día"

- **Asociativa**: (p ∧ q) ∧ r ≡ p ∧ (q ∧ r) | (p ∨ q) ∨ r ≡ p ∨ (q ∨ r)
  - *Ejemplo*: "(a > 0 ∧ b > 0) ∧ c > 0" equivale a "a > 0 ∧ (b > 0 ∧ c > 0)"

- **Distributiva**: p ∧ (q ∨ r) ≡ (p ∧ q) ∨ (p ∧ r) | p ∨ (q ∧ r) ≡ (p ∨ q) ∧ (p ∨ r)
  - *Ejemplo*: "Quiero café Y (quiero azúcar O quiero leche)" ≡ "(Quiero café Y quiero azúcar) O (Quiero café Y quiero leche)"

- **Absorción**: p ∧ (p ∨ q) ≡ p | p ∨ (p ∧ q) ≡ p
  - *Ejemplo*: "Es rojo Y (es rojo O es azul)" equivale a "Es rojo" (el "Y" es redundante)

- **Identidad**: p ∧ V ≡ p | p ∨ F ≡ p
  - *Ejemplo*: "Verdadero Y p" siempre es p; "Falso O p" siempre es p

- **Dominación**: p ∧ F ≡ F | p ∨ V ≡ V
  - *Ejemplo*: "p Y Falso" siempre es falso; "p O Verdadero" siempre es verdadero

### 1.6 Leyes de De Morgan

Las leyes de De Morgan indican cómo **negar correctamente** operaciones combinadas:

$$\neg(p \wedge q) \equiv \neg p \vee \neg q$$

**En palabras**: "NO (p Y q)" equivale a "(NO p) O (NO q)"

**Ejemplo con palabras**:
- p: "Tengo hambre" q: "Tengo sed"
- ¬(p ∧ q): "NO (tengo hambre Y tengo sed)"
- ≡ ¬p ∨ ¬q: "(NO tengo hambre) O (NO tengo sed)"
- En palabras: "No tengo hambre, o no tengo sed, o no tengo ninguno de los dos"

$$\neg(p \vee q) \equiv \neg p \wedge \neg q$$

**En palabras**: "NO (p O q)" equivale a "(NO p) Y (NO q)"

**Ejemplo**:
- ¬(es de día ∨ es de noche) ≡ (no es de día) ∧ (no es de noche)

### 1.7 Implicaciones y Condicionales Asociados

A partir de la condicional directa (p → q), se desprenden cuatro estructuras:

- **Directa**: p → q ("SI p ENTONCES q")
  - *Ejemplo*: "SI estudias ENTONCES aprendes"

- **Recíproca**: q → p ("SI q ENTONCES p")
  - *Ejemplo*: "SI aprendes ENTONCES estudias" (¡NO es lo mismo!)

- **Contraria**: ¬p → ¬q ("SI NO p ENTONCES NO q")
  - *Ejemplo*: "SI NO estudias ENTONCES NO aprendes"

- **Contrarrecíproca**: ¬q → ¬p ("SI NO q ENTONCES NO p") - **ÚNICA EQUIVALENTE a la directa**
  - *Ejemplo*: "SI NO aprendes ENTONCES NO estudias" (¡esto SÍ es equivalente!)

**Observación importante**: p → q ≡ ¬p ∨ q
- "Si estudia entonces aprueba" ≡ "No estudia O aprueba"

### 1.8 Reglas de Inferencia (Razonamiento Válido)

Son esquemas tautológicos puros (siempre verdaderos). Las más importantes son:

**Modus Ponens (MP)** - *El método de afirmación*:
$$[(p \rightarrow q) \wedge p] \rightarrow q$$

**En palabras**: "Si p implica q, Y ocurre p, ENTONCES ocurre q"

**Ejemplo práctico**:
- Premisa 1: "SI el motor tiene combustible, entonces el motor arranca" (p → q)
- Premisa 2: "El motor tiene combustible" (p)
- Conclusión: "El motor arranca" (q)

**Modus Tollens (MT)** - *El método de negación*:
$$[(p \rightarrow q) \wedge \neg q] \rightarrow \neg p$$

**En palabras**: "Si p implica q, Y q es falso, ENTONCES p es falso"

**Ejemplo**:
- Premisa 1: "SI llueve, entonces el suelo está mojado" (p → q)
- Premisa 2: "El suelo NO está mojado" (¬q)
- Conclusión: "NO llueve" (¬p)

**Silogismo Hipotético (SH)** - *Encadenamiento de implicaciones*:
$$[(p \rightarrow q) \wedge (q \rightarrow r)] \rightarrow (p \rightarrow r)$$

**En palabras**: "Si p implica q, Y q implica r, ENTONCES p implica r"

**Ejemplo**:
- "SI hace frío ENTONCES me pongo abrigo"
- "SI me pongo abrigo ENTONCES sudo"
- "SI hace frío ENTONCES sudo"

**Dilema Constructivo (DC)**:
$$[(p \rightarrow q) \wedge (r \rightarrow s) \wedge (p \vee r)] \rightarrow (q \vee s)$$

### 1.9 Cálculo de Predicados

Introduce **Funciones Proposicionales** P(x) que dependen de una variable, sobre un **Universo de Discurso** y los **Cuantificadores**:

**Universal (∀)**: "Para todo" - Indica que TODOS los elementos cumplen
- **Ejemplo**: ∀x ∈ ℕ: x + 0 = x (Para todo número natural, x + 0 = x)

**Existencial (∃)**: "Existe" - Indica que AL MENOS UN elemento cumple
- **Ejemplo**: ∃x ∈ ℤ: x² = 4 (Existe un entero cuyo cuadrado es 4, que es x = 2 o x = -2)

**Negación de cuantificadores** - MUY IMPORTANTE:
$$\neg[\forall x : P(x)] \equiv \exists x : \neg P(x)$$

**En palabras**: "NO es cierto que PARA TODO x cumple P" equivale a "EXISTE al menos un x que NO cumple P"

**Ejemplo**:
- ¬[∀x: x > 0] ≡ ∃x: ¬(x > 0) ≡ ∃x: x ≤ 0
- "No es cierto que todos los números son positivos" ≡ "Existe algún número que no es positivo"

$$\neg[\exists x : P(x)] \equiv \forall x : \neg P(x)$$

**En palabras**: "NO existe ningún x que cumpla P" equivale a "PARA TODO x, NO se cumple P"

**Ejemplo**:
- ¬[∃x: x² = -1] en ℝ ≡ ∀x: x² ≠ -1 (No existe ningún real cuyo cuadrado sea negativo)

### 1.10 Circuitos Lógicos

Las proposiciones pueden representarse mediante circuitos lógicos utilizando compuertas:

- **AND (∧) - Serie**: La corriente pasa solo si TODOS los interruptores están cerrados
- **OR (∨) - Paralelo**: La corriente pasa si AL MENOS UN interruptor está cerrado
- **NOT (¬) - Inversor**: Invierte la señal de entrada

**Ejemplo de circuito**:
- Proposición: (p ∧ q) ∨ r
- Se representa como: [p AND q] en paralelo con r

---

## 2. PRODUCTO CARTESIANO Y RELACIONES

### 2.1 Producto Cartesiano

Dados dos conjuntos A y B, el **Producto Cartesiano** A × B es el conjunto de todos los **pares ordenados** (x, y) tales que x ∈ A e y ∈ B.

$$A \times B = \{(x, y) / x \in A \wedge y \in B\}$$

**En palabras**: Se toman TODAS las combinaciones posibles donde el primer elemento viene de A y el segundo de B.

**Ejemplo numérico**:
- Si A = {1, 2} y B = {a, b, c}
- A × B = {(1,a), (1,b), (1,c), (2,a), (2,b), (2,c)}
- Tiene 2 × 3 = 6 elementos

**Propiedad fundamental**: El producto cartesiano NO es conmutativo
$$A \times B \neq B \times A$$
- En el ejemplo: B × A = {(a,1), (a,2), (b,1), (b,2), (c,1), (c,2)}

### 2.2 Definición de Relación Binaria

Una **Relación Binaria (R)** de A en B se define como cualquier subconjunto del producto cartesiano:
$$R \subseteq A \times B$$

**En palabras**: Una relación es simplemente un SUBCONJUNTO del producto cartesiano. Establece qué pares están "relacionados".

**Ejemplo**:
- A = {1, 2, 3} (conjunto de personas)
- B = {10, 20, 30} (conjunto de edades)
- R = "la persona tiene edad" podría ser: R = {(1,20), (2,30)}

### 2.3 Dominio e Imagen de una Relación

- **Dominio (Dom(R))**: Elementos de partida que están relacionados
  - **En palabras**: Son los elementos del primer conjunto que "aparecen" en la relación
  
- **Imagen (Img(R))**: Elementos de llegada que son relacionados
  - **En palabras**: Son los elementos del segundo conjunto que "reciben" algo de la relación

**Ejemplo**:
- R = {(1,10), (1,20), (3,30)}
- Dom(R) = {1, 3}
- Img(R) = {10, 30}

### 2.4 Relación Inversa

La relación inversa R⁻¹ invierte el orden de los pares:
$$R^{-1} = \{(y, x) / (x, y) \in R\}$$

**En palabras**: Se intercambian las posiciones dentro de cada par.

**Ejemplo**:
- R: "x es padre de y" = {(Pedro, Juan), (Pedro, María)}
- R⁻¹: "x es hijo/a de y" = {(Juan, Pedro), (María, Pedro)}

**Propiedades**:
- Dom(R⁻¹) = Img(R)
- Img(R⁻¹) = Dom(R)

### 2.5 Propiedades de las Relaciones (definidas sobre un mismo conjunto: R ⊆ A × A)

**Reflexiva**: ∀x ∈ A : xRx
- **En palabras**: TODO elemento se relaciona consigo mismo
- **Ejemplo**: En ℕ, la relación "≤" es reflexiva porque todo número es ≤ a sí mismo (3 ≤ 3)
- **Contraejemplo**: La relación "<" NO es reflexiva (3 < 3 es falso)

**Simétrica**: xRy → yRx
- **En palabras**: Si uno se relaciona con otro, el segundo se relaciona con el primero
- **Ejemplo**: En el conjunto de personas, "es hermano/a de" es simétrica
- **Contraejemplo**: En ℕ, "≤" NO es simétrica (3 ≤ 5 es vrai, pero 5 ≤ 3 es faux)

**Antisimétrica**: xRy ∧ yRx → x = y
- **En palabras**: Si dos elementos distintos se relacionan en un sentido, NO pueden hacerlo en el inverso
- **Ejemplo**: En ℕ, "≤" es antisimétrica (3 ≤ 5 y 5 ≤ 3 no pueden ser ambos verdaderos a menos que 3 = 5)

**Transitiva**: xRy ∧ yRz → xRz
- **En palabras**: Permite encadenar relaciones
- **Ejemplo**: En ℕ, "≤" es transitiva (3 ≤ 5 y 5 ≤ 7 implica 3 ≤ 7)

### 2.6 Relación de Equivalencia

**Teorema Fundamental**: Si una relación cumple SIMULTÁNEAMENTE con ser **Reflexiva**, **Simétrica** y **Transitiva**, se clasifica como **Relación de Equivalencia**.

**En palabras**: Una relación de equivalencia es aquella que "iguala" a los elementos de certain manera.

**Consecuencia MUY importante**: Toda relación de equivalencia genera una **Partición** en el conjunto base, dividiéndolo en **clases de equivalencia disjuntas** (no se intersectan) cuya unión vuelve a formar el conjunto original.

**Clase de Equivalencia**: [a] = {x ∈ A / xRa}
- **En palabras**: La clase de equivalencia de "a" es el conjunto de todos los elementos que son equivalentes a "a".

**Ejemplo**: En ℤ, la relación "tener el mismo resto al dividir por 2" (ser congruentes módulo 2):
- Clase de 0: {...,-4, -2, 0, 2, 4,...} (números pares)
- Clase de 1: {...,-3, -1, 1, 3, 5,...} (números impares)
- Son disjuntas (no tienen elementos en común) y su unión es ℤ

### 2.7 Relación de Orden

Si una relación es **Reflexiva**, **Antisimétrica** y **Transitiva**, es una **Relación de Orden** (permite clasificar de menor a mayor).

**En palabras**: Las relaciones de orden establecen una JERARQUÍA entre elementos.

Se denota: ≤ (precedencia)

**Ejemplos**:
- En ℝ: ≤ (menor o igual que)
- En ℕ: "divide a" (a | b significa a es divisor de b)

### 2.8 Propiedad de Consistencia de Relaciones de Orden

Es el teorema que vincula las relaciones de orden con el cálculo de clases (conjuntos):
$$a \le b \iff a \cap b = a \iff a \cup b = b$$

**En palabras**: "a es menor o igual que b" equivale a que la intersección de a con b sea a, lo cual equivale a que la unión de a con b sea b.

### 2.9 Ejemplo Completo de Relación de Equivalencia

**La relación "Nacer en la misma provincia" en el conjunto de personas**:

- **Reflexiva**: Yo nací en la misma provincia que yo ✓
- **Simétrica**: Si yo nací en Corrientes y vos naciste en Corrientes, entonces vos naciste en Corrientes y yo también ✓
- **Transitiva**: Si yo nací en Corrientes y vos naciste en Corrientes, y vos naciste en Corrientes y él nació en Corrientes, entonces yo nací en Corrientes y él también ✓

**Clases de equivalencia resultantes**:
- [Persona de Corrientes] = todas las personas nacidas en Corrientes
- [Persona de Chaco] = todas las personas nacidas en Chaco
- [Persona de Córdoba] = todas las personas nacidas en Córdoba
- etc.

Estas clases son **disjuntas** (una persona no puede nacer en dos provincias) y su **unión** forma **todas las personas**.

---

## 3. SISTEMAS DE NUMERACIÓN E INDUCCIÓN

### 3.1 Conjuntos Numéricos (con ejemplos)

**Números Naturales (ℕ)**: {0, 1, 2, 3, 4, ...}
- *Ejemplo*: Contar objetos: tengo 5 manzanas

**Números Enteros (ℤ)**: {...,-3, -2, -1, 0, 1, 2, 3,...}
- *Ejemplo*: Temperaturas bajo cero: -5°C

**Números Racionales (ℚ)**: {p/q / p, q ∈ ℤ, q ≠ 0}
- *Ejemplo*: 1/2, 3/4, -5/3, 0.25 (= 1/4), 0.333... (= 1/3)
- **OBSERVACIÓN**: Todo decimal que termina o se repite (periódico) es racional
  - 0.5 = 1/2 ✓
  - 0.333... = 1/3 ✓
  - 0.123123123... = 123/999 ✓

**Números Irracionales (I)**: Decimales infinitos NO periódicos
- *Ejemplo*: √2 = 1.41421356..., π = 3.14159265..., e = 2.71828...
- **No se pueden expresar como fracción**

**Números Reales (ℝ)**: ℚ ∪ I (TODOS los números en la recta numérica)
- *Ejemplo*: Cada punto en la recta numérica es un número real

**Números Complejos (ℂ)**: {a + bi / a, b ∈ ℝ, i² = -1}
- *Ejemplo*: 3 + 2i, donde i = √(-1)
- Cuando b = 0, tenemos números reales. Cuando a = 0, tenemos imaginarios puros.

### 3.2 Axiomas de Peano (Definición rigurosa de ℕ)

Son las reglas que DEFINEN a los números naturales:

1. **0 ∈ ℕ**: El cero es un número natural
2. **∀n ∈ ℕ, ∃ n' ∈ ℕ (sucesor)**: Cada natural tiene un siguiente
3. **∀n, m ∈ ℕ: n' = m' → n = m**: Si dos números tienen el mismo sucesor, entonces son iguales
4. **∀n ∈ ℕ: n' ≠ 0**: El cero no es sucesor de nadie
5. **Si S ⊆ ℕ tal que 0 ∈ S y (n ∈ S → n' ∈ S), entonces S = ℕ**: El principio de inducción

**En palabras**: Los axiomas dicen que los naturales empiezan en 0, cada uno tiene un siguiente, y si un conjunto contiene al 0 y se "cierra" bajo el sucesor, entonces contiene a todos los naturales.

### 3.3 Subconjunto Inductivo

Un subconjunto P de ℝ es **inductivo** si:
1. 0 ∈ P
2. Si n ∈ P, entonces n + 1 ∈ P

**ℕ es el MENOR subconjunto inductivo de ℝ**.

**Ejemplo**: 
- ℝ es inductivo (contiene al 0 y si contiene n contiene n+1)
- ℕ es inductivo
- Pero ℕ es el más pequeño que cumple esto

### 3.4 Principio de Inducción Completa (PIC) - CON EXPLICACIÓN DETALLADA

Sea P(n) una proposición definida para n ∈ ℕ. Si se cumple que:

1. **Paso Base**: P(0) o P(1) es verdadero
   - *Se verifica la propiedad para el primer elemento*

2. **Hipótesis Inductiva**: Se supone P(k) verdadero para un k genérico
   - *Se asume que la propiedad funciona para un caso k cualquiera*

3. **Tesis Inductiva**: Se demuestra que P(k+1) es verdadero
   - *Usando la hipótesis, se prueba que funciona para el siguiente*

**Entonces**: La proposición es verdadera para TODO n ∈ ℕ

**Analogía del dominó**: 
- El paso base derriba la primera ficha
- La hipótesis inductiva dice "si una ficha cae, derriba a la siguiente"
- La tesis demuestra que funciona asía para toda la cadena

### 3.5 Propiedades de ℤ (Enteros)

Estructura de **anillo conmutativo con unidad**

**Valor Absoluto**: |a| = a si a ≥ 0, |a| = -a si a < 0
- *Ejemplo*: |-5| = 5 (la distancia de -5 al 0 es 5)
- *Ejemplo*: |3| = 3

**Propiedad Triangular del Valor Absoluto**: |a + b| ≤ |a| + |b|
- *Ejemplo*: |-3 + (-2)| = |-5| = 5 ≤ |-3| + |-2| = 3 + 2 = 5 ✓

### 3.6 Divisibilidad en ℤ

Sean a, b ∈ ℤ, b ≠ 0:
- **b divide a (b | a)** si ∃ c ∈ ℤ tal que a = bc
- *Ejemplo*: 3 | 12 porque 12 = 3 × 4

**Teorema de la División**: Dados a, b ∈ ℤ, b > 0, existen únicos c, r ∈ ℤ con 0 ≤ r < b tales que a = cb + r
- *Ejemplo*: Dividir 17 por 5: 17 = 3 × 5 + 2, donde c = 3 (cociente) y r = 2 (resto)

### 3.7 Números Primos

Un entero p > 1 es **primo** si sus únicos divisores positivos son 1 y p.

**Teorema Fundamental de la Aritmética**: Todo número entero mayor que 1 es primo o puede expresarse como un **producto único de factores primos** (salvo el orden).

**Ejemplos**:
- 12 = 2² × 3 (única factorización prima de 12)
- 100 = 2² × 5²
- 7 = 7 (es primo)

**Criba de Eratóstenes**: Método para encontrar primos eliminando múltiplos.

### 3.8 Máximo Común Divisor (mcd) y Mínimo Común Múltiplo (mcm)

- **mcd(a, b)**: Mayor divisor común de a y b
  - *Ejemplo*: mcd(12, 18) = 6 (los divisores de 12 son {1,2,3,4,6,12}, los de 18 son {1,2,3,6,9,18}, el mayor común es 6)

- **mcm(a, b)**: Menor múltiplo común positivo de a y b
  - *Ejemplo*: mcm(4, 6) = 12 (los primeros múltiplos de 4 son {4,8,12,16,...}, de 6 son {6,12,18,...}, el menor común es 12)

- **a y b son coprimos** si mcd(a, b) = 1
  - *Ejemplo*: mcd(8, 9) = 1, entonces 8 y 9 son coprimos

### 3.9 Propiedades de ℚ (Racionales)

**Propiedad de Densidad**: Entre dos números racionales distintos siempre existe OTRO número racional.

**En palabras**: No importa qué tan cerca estén dos racionales, SIEMPRE hay otro racional entre ellos.

**Ejemplo**: Entre 0.1 y 0.2 está 0.15, y entre 0.1 y 0.15 está 0.125, y así infinitamente.

### 3.10 Números Complejos (ℂ) - CONCEPTOS CLAVE

$$z = a + bi \quad \text{donde } a, b \in \mathbb{R} \text{ e } i^2 = -1$$

- **Parte real**: Re(z) = a (lo que está antes de la i)
- **Forma binómica**: z = a + bi
- **Forma polar/trigonométrica**: z = r(cos θ + i sen θ), donde r = |z| y θ = arg(z)
- **Conjugado**: z̄ = a - bi (se cambia el signo de la parte imaginaria)
- **Módulo**: |z| = √(a² + b²) (la "distancia" del punto al origen)

**Ejemplos**:
- z₁ = 3 + 4i → |z₁| = √(9 + 16) = 5
- z₂ = 1 - i → conjugado = 1 + i
- z₃ = 2(cos 60° + i sen 60°) = 2(0.5 + i√3/2) = 1 + i√3

**Operaciones básicas**:
- Suma: (a + bi) + (c + di) = (a + c) + (b + d)i
- Producto: (a + bi)(c + di) = (ac - bd) + (ad + bc)i

### 3.11 Teorema de De Moivre (Complejos)

Permite calcular potencias de números complejos en su representación polar:

$$[r(\cos\theta + i\sin\theta)]^n = r^n(\cos(n\theta) + i\sin(n\theta))$$

**Ejemplo**: Calcular (1 + i)⁴
- Primero: 1 + i en forma polar: r = √2, θ = 45° = π/4
- Aplicando De Moivre: (√2)⁴ (cos(4 × 45°) + i sen(4 × 45°)) = 4(cos 180° + i sen 180°) = 4(-1 + 0i) = -4

### 3.12 Ejemplo Completo de Demostración por Inducción

**Proposición**: Demostrar que 1 + 2 + 3 + ... + n = n(n+1)/2

**Paso Base (verificamos para n = 1)**:
- Lado izquierdo: 1
- Lado derecho: 1(1+1)/2 = 1(2)/2 = 1
- Como 1 = 1, el paso base se cumple ✓

**Hipótesis Inductiva**: Supongamos que para algún k ≥ 1:
$$1 + 2 + 3 + ... + k = \frac{k(k+1)}{2}$$

**Tesis Inductiva**: Demonstrar que:
$$1 + 2 + 3 + ... + k + (k+1) = \frac{(k+1)(k+2)}{2}$$

**Demostración**:
Comenzamos con la hipótesis:
$$1 + 2 + ... + k = \frac{k(k+1)}{2}$$

Sumamos (k+1) a ambos lados:
$$1 + 2 + ... + k + (k+1) = \frac{k(k+1)}{2} + (k+1)$$

Factorizamos (k+1):
$$= (k+1)\left(\frac{k}{2} + 1\right) = (k+1)\left(\frac{k + 2}{2}\right) = \frac{(k+1)(k+2)}{2}$$

Lo cual prueba la tesis ✓

**Por el PIC, la proposición es verdadera para todo n ∈ ℕ** Q.E.D.

---

## 4. FUNCIONES Y SUCESIONES

### 4.1 Definición de Función

Una **Función** f: A → B es una relación especial entre dos conjuntos que cumple estrictamente con DOS condiciones simultáneas:

1. **Existencia**: ∀x ∈ A, ∃y ∈ B / (x, y) ∈ f
   - *En palabras*: Para CADA elemento del dominio DEBE haber una imagen asignada

2. **Unicidad**: Si (x, y) ∈ f y (x, z) ∈ f → y = z
   - *En palabras*: Cada elemento del dominio tiene UNA SOLA imagen

**Ejemplo de función**:
- A = {1, 2, 3} (domicilios)
- B = {Ana, Pedro, María} (personas)
- f = {(1, Ana), (2, Pedro), (3, María)} → función válida (cada domicilio tiene UN residente)

**Contraejemplo (NO es función)**:
- g = {(1, Ana), (1, Pedro), (2, María)} → NO es función porque el domicilio 1 tiene DOS residentes

### 4.2 Notación y Terminología

- **f: A → B**: "f es una función de A en B"
- **A = Dominio (D_f)**: Conjunto de partida
- **B = Codominio (Cod_f)**: Conjunto de llegada
- **f(x) = y**: "f de x es igual a y", o "la imagen de x es y"
- **Im_f = {f(x) / x ∈ A}**: Conjunto de TODAS las imágenes

**Ejemplo**:
- f(x) = x², con dominio ℝ
- D_f = ℝ
- f(2) = 4 (imagen de 2 es 4)
- Im_f = [0, +∞) (solo valores no negativos)

### 4.3 Tipos de Funciones (CON GRÁFICOS DESCRIPCIÓN)

**Inyectiva (Uno a uno)**: Elementos distintos del dominio tienen imágenes distintas.
- **En palabras**: NO hay dos x diferentes que den el mismo resultado
- **Prueba gráfica**: Cualquier recta horizontal corta al gráfico en A LO SUMO un punto

**Ejemplo de función inyectiva**:
- f(x) = 2x + 1
- Si f(a) = f(b), entonces 2a + 1 = 2b + 1, entonces a = b ✓

**Contraejemplo (NO inyectiva)**:
- f(x) = x²
- f(2) = 4 y f(-2) = 4, pero 2 ≠ -2 ✗

**Sobreyectiva (Epiléctica)**: El conjunto Imagen es exactamente igual al codominio B.
- **En palabras**: NO sobran elementos en el codominio; todos son "usados"

**Ejemplo de función sobreyectiva**:
- f(x) = 2x de ℝ a ℝ
- Im_f = ℝ (todo real es imagen de algún x) ✓

**Contraejemplo (NO sobreyectiva)**:
- f(x) = x² de ℝ a ℝ
- Im_f = [0, +∞), pero el codominio es ℝ (sobran los negativos) ✗

**Biyectiva**: Cumple ser Inyectiva Y Sobreyectiva simultáneamente.
- **En palabras**: Cada elemento del dominio va a un elemento único del codominio, y NO sobra nada
- **También llamada**: Función uno a uno y sobre

### 4.4 Álgebra de Funciones

Dadas f y g funciones (con dominios compatibles):

- **Suma**: (f + g)(x) = f(x) + g(x)
  - *Ejemplo*: Si f(x) = x² y g(x) = 2x, entonces (f+g)(3) = 3² + 2(3) = 9 + 6 = 15

- **Resta**: (f - g)(x) = f(x) - g(x)
  - *Ejemplo*: (f-g)(3) = 9 - 6 = 3

- **Producto**: (f · g)(x) = f(x) · g(x)
  - *Ejemplo*: (f·g)(3) = 9 × 6 = 54

- **Cociente**: (f/g)(x) = f(x)/g(x), con g(x) ≠ 0
  - *Ejemplo*: (f/g)(3) = 9/6 = 3/2

### 4.5 Composición de Funciones

Dadas f: A → B y g: B → C, la función compuesta g ○ f: A → C está definida por:
$$(g \circ f)(x) = g(f(x))$$

**En palabras**: "Se aplica f primero, y al resultado se le aplica g"

**Ejemplo numérico**:
- f(x) = 2x + 1
- g(x) = x²
- (g ○ f)(3) = g(f(3)) = g(2·3+1) = g(7) = 7² = 49
- (f ○ g)(3) = f(g(3)) = f(9) = 2·9+1 = 19
- **Observación**: (g ○ f)(x) ≠ (f ○ g)(x) en general

**Propiedad**: La composición es **asociativa** pero **NO es conmutativa**:
$$(f \circ g) \circ h = f \circ (g \circ h) \quad \checkmark$$
$$(f \circ g) \neq (g \circ f) \quad \text{en general} \quad \checkmark$$

### 4.6 Función Inversa

Sea f una función **biyectiva**. Entonces existe la **función inversa** f⁻¹: B → A definida por:
$$f^{-1}(y) = x \iff f(x) = y$$

**En palabras**: La función inversa "deshace" lo que hace f.

**Propiedad fundamental**: 
$$f^{-1}(f(x)) = x \quad \text{y} \quad f(f^{-1}(y)) = y$$

**Ejemplo**:
- f(x) = 2x + 3 (biyectiva)
- Para encontrar f⁻¹(x):
  1. Escribir y = 2x + 3
  2. Despejar x: y - 3 = 2x → x = (y - 3)/2
  3. Intercambiar variables: f⁻¹(x) = (x - 3)/2

**Verificación**: f⁻¹(f(5)) = f⁻¹(13) = (13-3)/2 = 10/2 = 5 ✓

**Observación importante**: La gráfica de f⁻¹ es la simétrica de la gráfica de f respecto a la recta **y = x** (la diagonal).

### 4.7 Tipos de Funciones Elementales (CON GRÁFICAS)

**Función Constante**: f(x) = c
- *Gráfica*: Recta horizontal en y = c
- *Ejemplo*: f(x) = 5 es una recta horizontal en y = 5

**Función Identidad**: f(x) = x
- *Gráfica*: Recta diagonal a 45° pasando por el origen
- *Ejemplo*: f(x) = x

**Función Lineal**: f(x) = mx + b
- *Gráfica*: Recta con pendiente m y ordenada al origen b
- *Ejemplo*: f(x) = 2x + 3 (pendiente 2, corta el eje y en 3)

**Función Cuadrática**: f(x) = ax² + bx + c
- *Gráfica*: Parábola (abre hacia arriba si a > 0, hacia abajo si a < 0)
- *Ejemplo*: f(x) = x² - 4 (parábola que corta el eje x en x = ±2)

**Función Valor Absoluto**: f(x) = |x|
- *Gráfica*: Forma de "V", con punto agudo en el origen
- *Ejemplo*: |3| = 3, |-2| = 2

**Función Exponencial**: f(x) = aˣ (a > 0, a ≠ 1)
- *Gráfica*: Crece (si a > 1) o decrece (si 0 < a < 1) rápidamente
- *Ejemplo*: f(x) = 2ˣ: f(0) = 1, f(1) = 2, f(2) = 4, f(3) = 8...

**Función Logarítmica**: f(x) = logₐ(x) (a > 0, a ≠ 1)
- *Gráfica*: Crece lentamente, dominio (0, +∞)
- *Ejemplo*: log₂(8) = 3 porque 2³ = 8
- **Observación**: logₐ(x) es la INVERSA de aˣ

### 4.8 Funciones Trigonométricas (CON VALORES)

- **Seno**: sen(x), rango [-1, 1], período 2π
  - *Ejemplo*: sen(90°) = 1, sen(45°) = √2/2 ≈ 0.707

- **Coseno**: cos(x), rango [-1, 1], período 2π
  - *Ejemplo*: cos(0°) = 1, cos(60°) = 1/2

- **Tangente**: tan(x) = sen(x)/cos(x), período π
  - *Ejemplo*: tan(45°) = 1
  - *Nota*: No está definida donde cos(x) = 0 (90°, 270°, ...)

- **Sus inversas**: 
  - arcsen(x) o sen⁻¹(x): Dominio [-1, 1], rango [-π/2, π/2]
  - arccos(x) o cos⁻¹(x): Dominio [-1, 1], rango [0, π]
  - arctan(x) o tan⁻¹(x): Dominio ℝ, rango (-π/2, π/2)

### 4.9 Sucesiones (CON EJEMPLOS)

Una **sucesión** es una función de ℕ en ℝ:
$$a: \mathbb{N} \rightarrow \mathbb{R}$$

Se denota: a₁, a₂, a₃, ... o {aₙ}

**Ejemplos de sucesiones**:
- {1, 2, 3, 4, 5, ...} = aₙ = n
- {1, 1/2, 1/3, 1/4, ...} = aₙ = 1/n
- {1, 4, 9, 16, 25, ...} = aₙ = n²

### 4.10 Límite de una Sucesión (EXPLICADO CON PALABRAS)

La sucesión {aₙ} **converge** a L si:
$$\forall \epsilon > 0, \exists n_0 \in \mathbb{N} / \forall n > n_0: |a_n - L| < \epsilon$$

**En palabras**: "Para CUALQUIER distancia epsilon (por pequeña que sea), podemos encontrar un punto en la sucesión a partir del cual TODOS los términos siguientes están a menos de epsilon del límite L."

**Analogía del stadim**: Si estás en un estadio y tus amigos están cada vez más cerca de ti, eventualmente estarán "tan cerca como quieras" y se quedarán ahí.

**Ejemplo**: La sucesión aₙ = 1/n converge a 0.
- Para epsilon = 0.01, necesitamos n > 100 para que |1/n - 0| < 0.01

### 4.11 Sucesiones Convergentes y Divergentes

- **Convergente**: Tiene límite finito L ∈ ℝ
  - *Ejemplo*: aₙ = 1/n → 0, aₙ = (n+1)/n → 1

- **Divergente**: Tiende a +∞ o -∞
  - *Ejemplo*: aₙ = n → +∞, aₙ = -n² → -∞

- **Oscilante**: No tiene límite (no converge ni diverge)
  - *Ejemplo*: aₙ = (-1)ⁿ = {-1, 1, -1, 1, ...}

### 4.12 Álgebra de Límites

Si lim aₙ = a y lim bₙ = b (existen y son finitos), entonces:
- **Suma**: lim (aₙ + bₙ) = a + b
- **Producto**: lim (aₙ · bₙ) = a · b
- **Cociente**: lim (aₙ / bₙ) = a / b (si b ≠ 0)

### 4.13 Series (CON EJEMPLOS)

Dada una sucesión {aₙ}, la **serie** es la sucesión de sumas parciales:
$$S_n = a_1 + a_2 + ... + a_n$$

**Ejemplo**: 
- Sucesión: 1, 1/2, 1/4, 1/8, ...
- Serie: S₁ = 1, S₂ = 1 + 1/2 = 1.5, S₃ = 1.75, S₄ = 1.875, ...

Si existe lim Sₙ = S, la serie **converge** y su suma es S.

### 4.14 Serie Geométrica (FÓRMULA IMPORTANTE)

$$S = 1 + r + r^2 + r^3 + ... = \frac{1}{1-r} \quad \text{si } |r| < 1$$

**Ejemplo**: Calcular 1 + 1/2 + 1/4 + 1/8 + ...
- r = 1/2, |r| < 1 ✓
- S = 1/(1 - 1/2) = 1/(1/2) = 2

**Contraejemplo**: 1 + 2 + 4 + 8 + ... con r = 2
- |r| = 2 ≥ 1, entonces la serie DIVERGE (no tiene suma finita)

---

## 5. ECUACIONES, INECUACIONES Y RECURSIVIDAD

### 5.1 Ecuaciones (CONCEPTOS BÁSICOS)

Una **ecuación** es una igualdad entre dos expresiones algebraicas que contiene una o más incógnitas.

**Resolver** una ecuación significa encontrar los valores de la incógnita que hacen verdadera la igualdad.

**Ejemplo**: 2x + 5 = 11
- Pasos: 2x = 11 - 5 = 6, entonces x = 6/2 = 3
- Verificación: 2(3) + 5 = 6 + 5 = 11 ✓

### 5.2 Ecuación Lineal (Primer Grado)

$$ax + b = 0 \quad \Rightarrow \quad x = -b/a \quad (a \neq 0)$$

**Ejemplo**: 3x - 6 = 0
- 3x = 6
- x = 6/3 = 2

### 5.3 Ecuación Cuadrática (Segundo Grado)

$$ax^2 + bx + c = 0 \quad (a \neq 0)$$

**Fórmula resolvente** (LA MÁS IMPORTANTE):
$$x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}$$

**Ejemplo**: Resolver x² - 5x + 6 = 0
- a = 1, b = -5, c = 6
- x = [5 ± √(25 - 24)]/2 = [5 ± 1]/2
- x₁ = 6/2 = 3, x₂ = 4/2 = 2

### 5.4 Análisis del Discriminante (Δ = b² - 4ac)

El discriminante determina la NATURALEZA de las raíces:

- **Δ > 0**: Dos raíces reales y DISTINTAS
  - *Ejemplo*: x² - 5x + 6 = 0 tiene Δ = 25 - 24 = 1 > 0, raíces 2 y 3

- **Δ = 0**: Dos raíces reales e IGUALES (raíz doble)
  - *Ejemplo*: x² - 4x + 4 = 0 tiene Δ = 16 - 16 = 0, raíz doble x = 2

- **Δ < 0**: Dos raíces COMPLEJAS CONJUGADAS
  - *Ejemplo*: x² + 1 = 0 tiene Δ = 0 - 4 = -4 < 0, raíces i y -i

### 5.5 Propiedades de las Raíces (Ecuación Cuadrática)

$$x_1 + x_2 = -\frac{b}{a} \quad x_1 \cdot x_2 = \frac{c}{a}$$

**Forma factorizada**: ax² + bx + c = a(x - x₁)(x - x₂)

**Ejemplo**: Para x² - 5x + 6 = 0:
- Suma: x₁ + x₂ = 5 ✓ (2 + 3 = 5)
- Producto: x₁ · x₂ = 6 ✓ (2 × 3 = 6)

### 5.6 Inecuaciones (CONCEPTOS)

Una **inecuación** es una desigualdad entre dos expresiones algebraicas que contiene una o más incógnitas.

**Propiedad fundamental**: Multiplicar o dividir ambos miembros por un número **negativo** invierte el sentido de la desigualdad.
- *Ejemplo*: -2x > 6 → dividiendo por -2: x < -3 (el signo cambia!)

### 5.7 Tipos de Intervalos (CON REPRESENTACIÓN)

- **Abierto (a, b)**: No incluye extremos
  - *Ejemplo*: (2, 5) = {x / 2 < x < 5}
  - *Gráficamente*: ○─────────○ con círculos vacíos

- **Cerrado [a, b]**: Incluye ambos extremos
  - *Ejemplo*: [2, 5] = {x / 2 ≤ x ≤ 5}
  - *Gráficamente*: ●─────────● con círculos llenos

- **Semiabierto**: Uno abierto, uno cerrado
  - (a, b] = {x / a < x ≤ 5}
  - [a, b) = {x / a ≤ x < 5}

- **Infinitos**: (-∞, a), (a, +∞), (-∞, +∞)
  - *Ejemplo*: (3, +∞) = {x / x > 3}

### 5.8 Representación en la Recta Numérica

- Círculo **vacío (○)**: El número NO es parte de la solución (usamos con > o <)
- Círculo **pintado (●)**: El número ES parte de la solución (usamos con ≥ o ≤)

**Ejemplo de representación**:
- x > 2: ○─────────→
- x ≥ 2: ●─────────→

### 5.9 Valor Absoluto y Desigualdades

$$|x| < a \iff -a < x < a \quad (a > 0)$$

**En palabras**: "El valor absoluto de x es menor que a" significa que x está entre -a y a.

**Ejemplo**: |x - 3| < 5
- Significa: -5 < x - 3 < 5
- Sumando 3: -2 < x < 8
- Resultado: x ∈ (-2, 8)

$$|x| > a \iff x < -a \lor x > a \quad (a > 0)$$

**En palabras**: "El valor absoluto de x es mayor que a" significa que x está a la izquierda de -a O a la derecha de a.

**Propiedad triangular**: |a + b| ≤ |a| + |b|
- *Ejemplo*: |-3 + (-4)| = |-7| = 7 ≤ |-3| + |-4| = 3 + 4 = 7 ✓

### 5.10 Sistemas de Ecuaciones Lineales (MÉTODOS)

Dos ecuaciones lineales con dos incógnitas:
$$\begin{cases} a_1x + b_1y = c_1 \\ a_2x + b_2y = c_2 \end{cases}$$

**Métodos de resolución**:

1. **Sustitución**: Despejar una variable y reemplazar en la otra
2. **Igualación**: Despejar la misma variable de ambas y igualar
3. **Reducción (suma y resta)**: Multiplicar para que al sumar se elimine una variable
4. **Cramer (determinantes)**: Usar la regla de Cramer
5. **Gauss (matrices)**: Forma escalonada

**Ejemplo por sustitución**:
$$\begin{cases} x + y = 5 \\ 2x - y = 1 \end{cases}$$

De la primera: y = 5 - x
Reemplazando en la segunda: 2x - (5 - x) = 1 → 3x = 6 → x = 2
Entonces y = 5 - 2 = 3

### 5.11 Clasificación de Sistemas Lineales (CON GRÁFICAS)

- **Sistema Compatible Determinado (SCD)**: Una única solución
  - *Gráficamente*: Dos rectas que se cortan en un punto

- **Sistema Compatible Indeterminado (SCI)**: Infinitas soluciones
  - *Gráficamente*: Dos rectas que son la MISMA recta (coincidentes)

- **Sistema Incompatible (SI)**: Sin solución
  - *Gráficamente*: Dos rectas paralelas que nunca se cruzan

### 5.12 Recursividad (CONCEPTOS BÁSICOS)

La **recursividad** es un método de definición matemática donde las estructuras, funciones o relaciones se definen en términos de sí mismas, a partir de uno o más **casos base** bien establecidos.

**En palabras**: Para definir algo recursivamente, necesitas:
1. Casos base: Valores已知 que no dependen de nada más
2. Caso recursivo: Cómo calcular el siguiente a partir de los anteriores

### 5.13 Fórmulas Recursivas - FIBONACCI COMPLETO

**Sucesión de Fibonacci** (el ejemplo clásico):
- **Casos base**: F(0) = 0, F(1) = 1
- **Fórmula de recurrencia**: F(n) = F(n-1) + F(n-2) para n ≥ 2

**Calculando los primeros términos**:
- F(0) = 0 (caso base)
- F(1) = 1 (caso base)
- F(2) = F(1) + F(0) = 1 + 0 = 1
- F(3) = F(2) + F(1) = 1 + 1 = 2
- F(4) = F(3) + F(2) = 2 + 1 = 3
- F(5) = F(4) + F(3) = 3 + 2 = 5
- F(6) = F(5) + F(4) = 5 + 3 = 8

**Sucesión**: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, ...

**Aplicaciones**: Modelo de reproducción de conejos, disposición de hojas en plantas, espirales en piñas y girasoles.

### 5.14 Relación Recursiva (OTRO EJEMPLO)

Una **relación recursiva** define cada término de una sucesión en función de los anteriores.

**Ejemplo**: a(n) = 2·a(n-1) + 1, con a(0) = 1
- a(0) = 1 (base)
- a(1) = 2·1 + 1 = 3
- a(2) = 2·3 + 1 = 7
- a(3) = 2·7 + 1 = 15
- Sucesión: 1, 3, 7, 15, 31, ... = 2ⁿ - 1

### 5.15 Notación O Grande (Complejidad Algorítmica)

O(f(n)) describe la **cota superior asintótica** del tiempo de ejecución de un algoritmo.

**En palabras simples**: Dice "como máximo, cuánto tarda el algoritmo cuando n es muy grande"

**Complejidades comunes** (de mejor a peor):

| Notación   | Nombre       | Ejemplo                       |
|------------|--------------|-------------------------------|
| O(1)       | Constante    | Acceso a array por índice     |
| O(log n)   | Logarítmica  | Búsqueda binaria              |
| O(n)       | Lineal       | Búsqueda secuencial           |
| O(n log n) | Linealítmica | Mergesort, Quicksort promedio |
| O(n²)      | Cuadrática   | Bubblesort, selección         |
| O(2ⁿ)      | Exponencial  | Fuerza bruta de claves        |

**Ejemplo visual**:
- n = 10: O(n²) = 100 operaciones, O(n log n) ≈ 33 operaciones
- n = 100: O(n²) = 10,000 operaciones, O(n log n) ≈ 664 operaciones

### 5.16 Teorema Maestro (Master Theorem)

Herramienta teórica para resolver relaciones de recurrencia:
$$T(n) = aT(n/b) + f(n)$$

Donde:
- a = número de subproblemas
- n/b = tamaño de cada subproblema
- f(n) = costo de dividir y recombinar

**Caso**: Si f(n) = Θ(n^d) donde d ≥ 0:
- Si a < b^d → T(n) = Θ(n^d)
- Si a = b^d → T(n) = Θ(n^d log n)
- Si a > b^d → T(n) = Θ(n^{log_b a})

---

## 6. TRIGONOMETRÍA PLANA

### 6.1 Definición y Ángulos

La **Trigonometría** es la rama de la matemática que estudia las relaciones métricas entre los lados y los ángulos de los triángulos.

### 6.2 Medición de Ángulos (CONVERSIÓN)

**Grados**: Una vuelta completa = 360°
**Radianes**: Una vuelta completa = 2π radianes

**Fórmulas de conversión**:
$$180° = \pi \text{ radianes}$$
$$1° = \frac{\pi}{180} \text{ rad} \approx 0.01745 \text{ rad}$$
$$1 \text{ rad} = \frac{180°}{\pi} \approx 57.2958°$$

**Ejemplos de conversión**:
- 90° = 90 × (π/180) = π/2 rad
- 45° = 45 × (π/180) = π/4 rad
- 3π/2 rad = 3π/2 × (180/π) = 270°

### 6.3 Razones Trigonométricas en Triángulo Rectángulo (DEFINICIONES CLARAS)

Dado un triángulo rectángulo con ángulos agudos α y β:

**Seno (sen)**: Cateto Opuesto / Hipotenusa
$$\sin\alpha = \frac{\text{cateto opuesto}}{\text{hipotenusa}} = \frac{CO}{H}$$

**Coseno (cos)**: Cateto Adyacente / Hipotenusa
$$\cos\alpha = \frac{\text{cateto adyacente}}{\text{hipotenusa}} = \frac{CA}{H}$$

**Tangente (tan)**: Cateto Opuesto / Cateto Adyacente
$$\tan\alpha = \frac{\text{cateto opuesto}}{\text{cateto adyacente}} = \frac{CO}{CA}$$

**Ejemplo numérico** (triángulo 3-4-5):
- Si los catetos son 3 (opuesto) y 4 (adyacente), hipotenusa = 5
- sen(α) = 3/5 = 0.6
- cos(α) = 4/5 = 0.8
- tan(α) = 3/4 = 0.75

### 6.4 Funciones Trigonométricas en el Plano Cartesiano

Para un punto P(x, y) en posición normal (desde el origen), con r = distancia al origen = √(x² + y²):

$$\sin\theta = \frac{y}{r} \quad \cos\theta = \frac{x}{r} \quad \tan\theta = \frac{y}{x}$$

**Ejemplo**: Punto P(3, 4)
- r = √(9 + 16) = √25 = 5
- sen(θ) = 4/5 = 0.8
- cos(θ) = 3/5 = 0.6
- tan(θ) = 4/3 ≈ 1.33

### 6.5 Identidad Trigonométrica Fundamental (LA MÁS IMPORTANTE)

$$\sin^2\alpha + \cos^2\alpha = 1$$

**Se deduce**: Aplicando Pitágoras en la circunferencia unitaria (radio = 1): x² + y² = 1, y como x = cos(θ), y = sen(θ), entonces cos²(θ) + sin²(θ) = 1.

**Ejemplo de verificación**: Si cos(α) = 0.6, ¿cuánto vale sen(α)?
- sen²(α) = 1 - cos²(α) = 1 - 0.36 = 0.64
- sen(α) = ±0.8 (el signo depende del cuadrante)

### 6.6 Otras Identidades Trigonométricas Derivadas

$$\tan\alpha = \frac{\sin\alpha}{\cos\alpha}$$

$$\sec\alpha = \frac{1}{\cos\alpha}$$

$$\csc\alpha = \frac{1}{\sin\alpha}$$

$$\cot\alpha = \frac{1}{\tan\alpha} = \frac{\cos\alpha}{\sin\alpha}$$

**Identidades pitagóricas adicionales**:
$$1 + \tan^2\alpha = \sec^2\alpha$$
$$1 + \cot^2\alpha = \csc^2\alpha$$

### 6.7 Signos de las Funciones Trigonométricas por Cuadrante

| Cuadrante         | sen | cos | tan | Significado   |
|-------------------|-----|-----|-----|---------------|
| I (0° a 90°)      | +   | +   | +   | Todo positivo |
| II (90° a 180°)   | +   | -   | -   | Solo sen +    |
| III (180° a 270°) | -   | -   | +   | Solo tan +    |
| IV (270° a 360°)  | -   | +   | -   | Solo cos +    |

**Regla nemotécnica**: "Todos senioren Toa" significa que en el primer cuadrante todas son positivas.

### 6.8 Valores Notables (Ángulos Especiales) - TABLA COMPLETA

| Grados   | Radianes | sen          | cos          | tan            |
|----------|----------|--------------|--------------|----------------|
| **0°**   | 0        | **0**        | **1**        | **0**          |
| **30°**  | π/6      | **1/2**      | √3/2 ≈ 0.866 | √3/3 ≈ 0.577   |
| **45°**  | π/4      | √2/2 ≈ 0.707 | √2/2 ≈ 0.707 | **1**          |
| **60°**  | π/3      | √3/2 ≈ 0.866 | **1/2**      | √3 ≈ 1.732     |
| **90°**  | π/2      | **1**        | **0**        | ∞ (indefinido) |
| **180°** | π        | **0**        | **-1**       | **0**          |

**Cómo recordar**: 
- sen(30°) = 1/2, sen(45°) = √2/2, sen(60°) = √3/2
- cos(30°) = √3/2, cos(45°) = √2/2, cos(60°) = 1/2

### 6.9 Circunferencia Trigonométrica (o Goniométrica)

Es una circunferencia de radio 1 centrada en el origen. Permite definir las funciones trigonométricas para TODOS los ángulos (no solo los del triángulo rectángulo).

**Propiedades fundamentales**:
- Radio = 1
- Cualquier punto en la circunferencia: P(cos θ, sen θ)
- sen(θ) = coordenada Y
- cos(θ) = coordenada X

### 6.10 Periodicidad de Funciones Trigonométricas

Las funciones seno, coseno y tangente son **periódicas**:

- **Seno y Coseno**: Período = 360° = 2π rad
  - sen(θ + 360°) = sen(θ)
  - cos(θ + 360°) = cos(θ)

- **Tangente**: Período = 180° = π rad
  - tan(θ + 180°) = tan(θ)

### 6.11 Ley de Senos

En cualquier triángulo (no necesariamente rectángulo):
$$\frac{a}{\sin A} = \frac{b}{\sin B} = \frac{c}{\sin C} = 2R$$

Donde R es el radio de la circunferencia circumscrita.

**Cuándo usarla**: Cuando conocemos:
- Dos ángulos y un lado, o
- Dos lados y el ángulo opuesto a uno de ellos

**Ejemplo**: En un triángulo con A = 30°, B = 45° y a = 10:
- b/sen(45°) = 10/sen(30°)
- b = 10 × sen(45°)/sen(30°) = 10 × 0.707/0.5 = 14.14

### 6.12 Ley de Cosenos (GENERALIZACIÓN DE PITÁGORAS)

En cualquier triángulo:
$$c^2 = a^2 + b^2 - 2ab \cdot \cos C$$

**Observación**: Si C = 90°, entonces cos(90°) = 0 y obtenemos el teorema de Pitágoras: c² = a² + b²

**Cuándo usarla**: Cuando conocemos:
- Dos lados y el ángulo incluido, o
- Los tres lados y queremos encontrar un ángulo

**Ejemplo**: a = 5, b = 7, C = 60°:
- c² = 25 + 49 - 2(5)(7)cos(60°) = 74 - 70(0.5) = 74 - 35 = 39
- c = √39 ≈ 6.24

### 6.13 Ley de Tangentes

$$\frac{a - b}{a + b} = \frac{\tan\left(\frac{A-B}{2}\right)}{\tan\left(\frac{A+B}{2}\right)}$$

Menos常用 pero útil en ciertos problemas.

### 6.14 Resolución de Triángulos Oblicuángulos (PASOS)

Un triángulo oblicuángulo es aquel que NO tiene ángulo recto.

**Método general**:
1. Si conoces dos ángulos y un lado → usa **Ley de Senos**
2. Si conoces dos lados y el ángulo incluido → usa **Ley de Cosenos**
3. Si conoces los tres lados → usa **Ley de Cosenos** para encontrar ángulos
4. Si conoces dos lados y el ángulo opuesto a uno → usa **Ley de Senos** (cuidado con el caso ambiguo)

### 6.15 Ángulos de Elevación y Depresión

**Ángulo de elevación**: Desde la horizontal hacia arriba
- *Ejemplo*: Mirar la copa de un árbol desde el suelo

**Ángulo de depresión**: Desde la horizontal hacia abajo
- *Ejemplo*: Desde un edificio, mirar la base de otro edificio

**Propiedad**: Son **iguales** por alternancia interna de ángulos.

### 6.16 Ejemplo Completo de Problema de Trigonometría Aplicada

**Problema**: Desde un punto en el suelo, el ángulo de elevación a la punta de un edificio es 30°. Caminando 50 metros hacia el edificio, el ángulo pasa a ser 60°. ¿Cuál es la altura del edificio?

**Solución**:
- Sea h = altura del edificio
- Sea x = distancia inicial desde el punto al edificio
- Primera observación: tan(30°) = h/x → h = x × tan(30°) = x × (√3/3)
- Segunda observación: tan(60°) = h/(x - 50) → h = (x - 50) × √3
- Igualando: x × (√3/3) = (x - 50) × √3
- Dividiendo por √3: x/3 = x - 50
- x = 3x - 150 → 2x = 150 → x = 75 m
- h = 75 × (√3/3) = 25√3 ≈ 43.3 m

---

## 7. GEOMETRÍA ANALÍTICA (ℝ², ℝ³ e ℝⁿ)

### 7.1 Definición y Concepto

La **Geometría Analítica** es la unificación de la geometría abstracta con el álgebra lineal. Utiliza sistemas de coordenadas cartesianas, vectores característicos y ecuaciones polinómicas para analizar las propiedades métricas, posiciones relativas e intersecciones de elementos geométricos en cualquier dimensión del espacio.

**En palabras simples**: Representar figuras geométricas (rectas, planos, curvas) mediante ecuaciones algebraicas.

### 7.2 Sistema de Coordenadas Cartesianas en ℝ²

Un punto en el plano se representa como P(x, y) donde:
- **x**: Coordenada horizontal (abcisa)
- **y**: Coordenada vertical (ordenada)

**Distancia entre dos puntos** (Teorema de Pitágoras generalizado):
$$d(P_1, P_2) = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}$$

**Ejemplo**: Distancia entre P(3, 4) y Q(7, 1):
- d = √[(7-3)² + (1-4)²] = √[16 + 9] = √25 = 5

**Punto medio de un segmento**:
$$M = \left(\frac{x_1 + x_2}{2}, \frac{y_1 + y_2}{2}\right)$$

**Ejemplo**: Punto medio entre P(2, 6) y Q(4, 10):
- M = ((2+4)/2, (6+10)/2) = (3, 8)

### 7.3 Ecuación de la Recta en ℝ²

**Forma general**: ax + by + c = 0 (con a y b no ambos nulos)

**Forma pendiente-ordenada**: y = mx + b
- **m** = pendiente (pendiente = subida/avance = Δy/Δx)
- **b** = ordenada al origen (donde corta el eje y)

**Ejemplo**: y = 2x + 3 tiene pendiente 2 y corta el eje y en (0, 3)

**Pendiente entre dos puntos**:
$$m = \frac{y_2 - y_1}{x_2 - x_1}$$

**Ejemplo**: Recta que pasa por P(1, 2) y Q(3, 6):
- m = (6 - 2)/(3 - 1) = 4/2 = 2

### 7.4 Tipos de Rectas según su Pendiente

- **m > 0**: Recta creciente (sube de izquierda a derecha)
- **m < 0**: Recta decreciente (baja de izquierda a derecha)
- **m = 0**: Recta horizontal (y = constante)
- **m = ∞**: Recta vertical (x = constante)

### 7.5 Formas de la Ecuación de la Recta

**Forma punto-pendiente**: y - y₁ = m(x - x₁)
- *Ejemplo*: Recta con m = 3 que pasa por P(2, 5): y - 5 = 3(x - 2)

**Forma dos puntos**: La recta que pasa por P(x₁, y₁) y Q(x₂, y₂):
$$\frac{y - y_1}{y_2 - y_1} = \frac{x - x_1}{x_2 - x_1}$$

**Forma simétrica**: x/a + y/b = 1 (donde a y b son las intersecciones con los ejes)

### 7.6 Posiciones Relativas de Dos Rectas

Dadas las rectas r: a₁x + b₁y + c₁ = 0 y s: a₂x + b₂y + c₂ = 0:

- **Paralelas** (nunca se cortan): mᵣ = mₛ o equivalentemente a₁b₂ - a₂b₁ = 0
  - *Ejemplo*: y = 2x + 1 e y = 2x - 3 (misma pendiente, diferentes ordenada)

- **Perpendiculares** (se cortan a 90°): mᵣ × mₛ = -1
  - *Ejemplo*: y = 2x + 1 e y = -x/2 + 3 (2 × (-1/2) = -1 ✓)

- **Coincidentes** (son la misma recta): Tienen todos los coeficientes proporcionales

### 7.7 Distancia de un Punto a una Recta

La distancia del punto P(x₀, y₀) a la recta ax + by + c = 0 es:
$$d = \frac{|ax_0 + by_0 + c|}{\sqrt{a^2 + b^2}}$$

**Ejemplo**: Distancia de P(1, 2) a la recta 3x + 4y - 5 = 0:
- d = |3(1) + 4(2) - 5| / √(9 + 16) = |3 + 8 - 5| / 5 = 6/5 = 1.2

### 7.8 Ángulo entre Dos Rectas

El ángulo θ entre dos rectas con pendientes m₁ y m₂ satisface:
$$\tan\theta = \left|\frac{m_2 - m_1}{1 + m_1 \cdot m_2}\right|$$

**Ejemplo**: Rectas con m₁ = 2 y m₂ = 1/2:
- tan(θ) = |1/2 - 2| / |1 + 2(1/2)| = |1.5| / |2| = 0.75
- θ = arctan(0.75) ≈ 36.87°

### 7.9 Cónicas (Secciones Cónicas en ℝ²)

Las **cónicas** son las curvas que se obtienen al intersecar un cono con un plano:

1. **Circunferencia**: Sección perpendicular al eje del cono
2. **Elipse**: Sección oblicua al eje, cortando todas las generatrices
3. **Parábola**: Sección paralela a una generatriz
4. **Hipérbola**: Sección que corta ambas hojas del cono

### 7.10 Circunferencia

**Ecuación canónica** (centro en el origen, radio r):
$$x^2 + y^2 = r^2$$

**Ecuación general** (centro en (h, k), radio r):
$$(x - h)^2 + (y - k)^2 = r^2$$

**Ejemplo**: Circunferencia con centro en (3, -2) y radio 5:
- (x - 3)² + (y + 2)² = 25

**Forma general expandida**: x² + y² + Dx + Ey + F = 0

### 7.11 Elipse

**Ecuación canónica** (centro en el origen):
$$\frac{x^2}{a^2} + \frac{y^2}{b^2} = 1$$

Donde:
- **a** = semieje mayor (horizontal si a > b)
- **b** = semieje menor
- Si a > b, el eje focal es horizontal
- Si b > a, el eje focal es vertical

**Parámetros**:
- **c² = |a² - b²|** (distancia del centro a cada foco)
- **Excentricidad**: e = c/a (e < 1 para elipse)

**Ejemplo**: x²/25 + y²/9 = 1
- a = 5, b = 3, c = √(25 - 9) = 4
- Focos en (±4, 0), vértices en (±5, 0)

### 7.12 Hipérbola

**Ecuación canónica**:
$$\frac{x^2}{a^2} - \frac{y^2}{b^2} = 1$$

**Parámetros**:
- **c² = a² + b²** (distancia del centro a cada foco)
- **Excentricidad**: e = c/a (e > 1 para hipérbola)
- Asíntotas: y = ±(b/a)x

**Ejemplo**: x²/16 - y²/9 = 1
- a = 4, b = 3, c = √(16 + 9) = 5
- Focos en (±5, 0), vértices en (±4, 0)

### 7.13 Parábola

**Ecuación canónica** (vértice en el origen):
$$y^2 = 4px \quad \text{o} \quad x^2 = 4py$$

Donde **p** es la distancia del vértice al foco.

**Parámetros**:
- **Foco**: (p, 0) o (0, p)
- **Directriz**: x = -p o y = -p
- **Parámetro**: 4p

**Ejemplo**: y² = 12x
- 4p = 12, entonces p = 3
- Foco en (3, 0), directriz x = -3

### 7.14 Espacio Tridimensional ℝ³

En ℝ³, un punto se representa como P(x, y, z):
- **x**: coordinate horizontal
- **y**: coordinate hacia adelante/atrás
- **z**: coordinate vertical (altura)

### 7.15 Distancia en ℝ³

La distancia entre P₁(x₁, y₁, z₁) y P₂(x₂, y₂, z₂) es:
$$d = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2 + (z_2 - z_1)^2}$$

**Ejemplo**: Distancia entre P(1, 2, 3) y Q(4, 6, 7):
- d = √[(4-1)² + (6-2)² + (7-3)²] = √[9 + 16 + 16] = √41

### 7.16 Planos en ℝ³

**Ecuación general del plano**:
$$ax + by + cz + d = 0$$

Donde **(a, b, c)** es el vector normal (perpendicular) al plano.

**Ecuación dado punto y normal**: a(x - x₀) + b(y - y₀) + c(z - z₀) = 0

**Ejemplo**: Plano con normal (1, 2, -1) que pasa por P(3, 0, 2):
- 1(x - 3) + 2(y - 0) - 1(z - 2) = 0
- x - 3 + 2y - z + 2 = 0
- x + 2y - z - 1 = 0

### 7.17 Recta en ℝ³

**Forma paramétrica**:
$$x = x_0 + at, \quad y = y_0 + bt, \quad z = z_0 + ct$$

Donde **(a, b, c)** es el vector director de la recta.

**Forma continua**:
$$\frac{x - x_0}{a} = \frac{y - y_0}{b} = \frac{z - z_0}{c}$$

**Ejemplo**: Recta que pasa por P(1, 2, 3) con vector director v = (2, -1, 4):
- Forma paramétrica: x = 1 + 2t, y = 2 - t, z = 3 + 4t
- Forma continua: (x - 1)/2 = (y - 2)/(-1) = (z - 3)/4

### 7.18 Posiciones Relativas Recta-Plano en ℝ³

Dada la recta con vector director **v** y el plano con normal **n**:

- **Recta paralela al plano**: v · n = 0 (son perpendiculares entre sí)
- **Recta perpendicular al plano**: v es paralelo a n
- **Recta que corta al plano**: No son paralelos ni perpendiculares

### 7.19 Intersecciones en ℝ³

**Recta-Plano**: Resolver el sistema substituting las ecuaciones paramétricas de la recta en la del plano.

**Dos planos**: Pueden ser:
- Paralelos (normales proporcionales, sin intersección o coincidentes)
- Secantes (se cortan en una recta)

**Tres planos**: Puedenintersectarse en:
- Un punto (sistema compatible determinado)
- Una recta (sistema compatible indeterminado)
- Nada (sistema incompatible)

### 7.20 Superficies Cuádricas en ℝ³

Son las análogas tridimensionales de las cónicas:

1. **Esfera**: (x - h)² + (y - k)² + (z - l)² = r²
2. **Elipsoide**: x²/a² + y²/b² + z²/c² = 1
3. **Hiperboloide de una hoja**: x²/a² + y²/b² - z²/c² = 1
4. **Hiperboloide de dos hojas**: -x²/a² - y²/b² + z²/c² = 1
5. **Paraboloide elíptico**: z = x²/a² + y²/b²
6. **Paraboloide hiperbólico**: z = x²/a² - y²/b² (forma de silla de montar)
7. **Cono**: x²/a² + y²/b² = z²/c²

### 7.21 Generalización a ℝⁿ (Hiperplanos)

En ℝⁿ, un **hiperplano** es un subespacio de dimensión n-1:
- En ℝ²: un hiperplano es una recta
- En ℝ³: un hiperplano es un plano
- En ℝⁿ: definido por a₁x₁ + a₂x₂ + ... + aₙxₙ = d

---

## 8. MATRICES Y DETERMINANTES

### 8.1 Definición de Matriz

Una **matriz** es una tabla rectangular de números arranged en filas y columnas.

$$A = \begin{pmatrix} a_{11} & a_{12} & \cdots & a_{1n} \\ a_{21} & a_{22} & \cdots & a_{2n} \\ \vdots & \vdots & \ddots & \vdots \\ a_{m1} & a_{m2} & \cdots & a_{mn} \end{pmatrix}$$

- **m** = número de filas
- **n** = número de columnas
- **A ∈ ℝ^{m×n}** = A es una matriz de m filas y n columnas

**En palabras**: Es como una grilla o tabla de números.

### 8.2 Tipos de Matrices

**Matriz fila**: 1 × n (una sola fila)
- *Ejemplo*: [1, 2, 3]

**Matriz columna**: m × 1 (una sola columna)
- *Ejemplo*: [[1], [2], [3]]

**Matriz cuadrada**: m = n (mismo número de filas y columnas)
- *Ejemplo*: [[1, 2], [3, 4]] es 2×2

**Matriz identidad (I)**: Diagonal principal de 1's, resto de 0's
- *Ejemplo*: I₂ = [[1, 0], [0, 1]]

**Matriz nula**: Todos sus elementos son 0

**Matriz diagonal**: Elementos fuera de la diagonal son 0

**Matriz triangular superior**: Elementos debajo de la diagonal son 0
- *Ejemplo*: [[1, 2, 3], [0, 4, 5], [0, 0, 6]]

**Matriz triangular inferior**: Elementos encima de la diagonal son 0

**Matriz simétrica**: A = A^T (aᵢⱼ = aⱼᵢ)
- *Ejemplo*: [[1, 2], [2, 1]]

**Matriz antisimétrica**: A = -A^T (aᵢⱼ = -aⱼᵢ)
- *Ejemplo*: [[0, 2], [-2, 0]]

### 8.3 Operaciones con Matrices

**Suma/Resta**: Se suman/restan elemento por elemento (deben tener las mismas dimensiones)
- *Ejemplo*: [[1, 2], [3, 4]] + [[5, 6], [7, 8]] = [[6, 8], [10, 12]]

**Multiplicación por escalar**: Se multiplica cada elemento por el escalar
- *Ejemplo*: 3 × [[1, 2], [3, 4]] = [[3, 6], [9, 12]]

**Multiplicación de matrices**: A ∈ ℝ^{m×n} × B ∈ ℝ^{n×p} = C ∈ ℝ^{m×p}

$$c_{ij} = \sum_{k=1}^{n} a_{ik} \cdot b_{kj}$$

**En palabras**: El elemento (i,j) de C se obtiene multiplicando la fila i de A por la columna j de B y sumando.

**Ejemplo**:
$$\begin{pmatrix} 1 & 2 \\ 3 & 4 \end{pmatrix} \times \begin{pmatrix} 5 & 6 \\ 7 & 8 \end{pmatrix} = \begin{pmatrix} 1·5+2·7 & 1·6+2·8 \\ 3·5+4·7 & 3·6+4·8 \end{pmatrix} = \begin{pmatrix} 19 & 22 \\ 43 & 50 \end{pmatrix}$$

**Propiedad IMPORTANTE**: La multiplicación de matrices **NO es conmutativa**:
$$AB \neq BA \quad \text{en general}$$

### 8.4 Matriz Traspuesta (A^T)

Se intercambian filas por columnas:
- Si A = [[a, b], [c, d]], entonces A^T = [[a, c], [b, d]]

**Propiedades**:
- (A^T)^T = A
- (AB)^T = B^T A^T
- (A + B)^T = A^T + B^T

### 8.5 Matriz Inversa (A⁻¹)

La **inversa** de una matriz A (denotada A⁻¹) satisfies:
$$A \cdot A^{-1} = A^{-1} \cdot A = I$$

**Propiedades**:
- Solo existe para matrices **cuadradas** e **inversibles** (determinante no nulo)
- (A⁻¹)⁻¹ = A
- (AB)⁻¹ = B⁻¹ A⁻¹
- (A^T)⁻¹ = (A⁻¹)^T

### 8.6 Determinante (det(A) o |A|)

El **determinante** es un número asociado a una matriz cuadrada que indica si la matriz es invertible.

**Para matrices 2×2**:
$$\det\begin{pmatrix} a & b \\ c & d \end{pmatrix} = ad - bc$$

**Ejemplo**: det([[3, 2], [1, 4]]) = 3×4 - 2×1 = 12 - 2 = 10

**Interpretación geométrica**: El valor absoluto del determinante representa el área (en 2D) o volumen (en 3D) del paralelepípedo formado por los vectores fila o columna.

### 8.7 Propiedades de los Determinantes

- det(I) = 1
- det(A^T) = det(A)
- det(AB) = det(A) · det(B)
- Si una fila es combinación lineal de otras, det(A) = 0
- Si A tiene una fila de ceros, det(A) = 0
- Si se intercambian dos filas, el determinante cambia de signo
- Si se multiplica una fila por k, el determinante se multiplica por k

### 8.8 Determinante de Matrices 3×3 (Regla de Sarrus)

Para calcular el determinante de una matriz 3×3:

$$\det(A) = \begin{vmatrix} a & b & c \\ d & e & f \\ g & h & i \end{vmatrix} = aei + bfg + cdh - ceg - bdi - afh$$

**Método visual** (Regla de Sarrus):
1. Copiar las dos primeras columnas a la derecha
2. Sumar productos de diagonales descendentes
3. Restar productos de diagonales ascendentes

### 8.9 Cálculo de la Matriz Inversa mediante Adjuntos

$$A^{-1} = \frac{1}{\det(A)} \cdot \text{adj}(A)^T$$

Donde adj(A) es la matriz de cofactores.

**Pasos**:
1. Calcular la matriz de menores (determinantes de submatrices 2×2)
2. Aplicar signos (+/-) en tablero de ajedrez para obtener cofactores
3. Transponer para obtener la matriz adjunta
4. Dividir por el determinante

### 8.10 Sistemas de Ecuaciones Lineales en Forma Matricial

El sistema:
$$\begin{cases} a_1x + b_1y = c_1 \\ a_2x + b_2y = c_2 \end{cases}$$

Se puede escribir como:
$$A \cdot \vec{x} = \vec{b}$$

Donde:
$$A = \begin{pmatrix} a_1 & b_1 \\ a_2 & b_2 \end{pmatrix}, \quad \vec{x} = \begin{pmatrix} x \\ y \end{pmatrix}, \quad \vec{b} = \begin{pmatrix} c_1 \\ c_2 \end{pmatrix}$$

### 8.11 Regla de Cramer

Para un sistema 2×2 con det(A) ≠ 0:
$$x = \frac{\det(A_x)}{\det(A)} \quad y = \frac{\det(A_y)}{\det(A)}$$

Donde Aₓ se obtiene reemplazando la columna de x por el vector b, y Aᵧ reemplazando la columna de y.

**Ejemplo**: Resolver:
- 2x + y = 5
- 3x - 2y = 4

- det(A) = 2(-2) - 3(1) = -4 - 3 = -7
- det(Aₓ) = 5(-2) - 4(1) = -10 - 4 = -14 → x = -14/-7 = 2
- det(Aᵧ) = 2(4) - 3(5) = 8 - 15 = -7 → y = -7/-7 = 1

**Verificación**: 2(2) + 1 = 5 ✓, 3(2) - 2(1) = 4 ✓

### 8.12 Método de Eliminación de Gauss

El método de Gauss-Jordan transforma la matriz aumentada [A|b] a forma escalonada reducida.

**Pasos**:
1. Escribir la matriz aumentada
2. Usar operaciones elementales de fila para hacer ceros debajo de la diagonal
3. Obtener la solución (o determinar si es incompatible)

**Operaciones elementales de fila**:
- Intercambiar dos filas
- Multiplicar una fila por un escalar no nulo
- Sumar a una fila el múltiplo de otra

### 8.13 Clasificación de Sistemas Lineales mediante Determinantes

Dado el sistema A·x = b:

- **Si det(A) ≠ 0**: Sistema **Compatible Determinado** (solución única)
- **Si det(A) = 0 y todos los menores de A son cero**: Puede ser SCI o SI
  - Verificar con los menores de la matriz aumentada

**Teorema de Rouché-Frobenius**: Un sistema es compatible si y solo si el rango de A equals the rango de [A|b].

### 8.14 Traza de una Matriz

La **traza** (Tr(A)) es la suma de los elementos de la diagonal principal:
$$\text{Tr}(A) = a_{11} + a_{22} + \cdots + a_{nn}$$

**Ejemplo**: Tr([[1, 2], [3, 4]]) = 1 + 4 = 5

**Propiedades**:
- Tr(AB) = Tr(BA)
- Tr(A + B) = Tr(A) + Tr(B)

### 8.15 Rango de una Matriz

El **rango** de una matriz es el número máximo de filas o columnas linealmente independientes.

**Propiedades**:
- 0 ≤ rango(A) ≤ min(m, n)
- rango(A) = rango(A^T)
- Una matriz tiene inversa ⟺ rango = n (para n×n)

### 8.16 Vectores y Espacio Vectorial ℝⁿ

Un **vector** en ℝⁿ es una n-upla de números reales:
$$\vec{v} = (v_1, v_2, \ldots, v_n)$$

**Operaciones**:
- **Suma**: (v₁, v₂) + (w₁, w₂) = (v₁+w₁, v₂+w₂)
- **Producto por escalar**: k·(v₁, v₂) = (k·v₁, k·v₂)

### 8.17 Producto Escalar (Punto o Interno)

$$\vec{u} \cdot \vec{v} = u_1v_1 + u_2v_2 + \cdots + u_nv_n$$

**Propiedades**:
- Es conmutativo: u · v = v · u
- Distributivo: u · (v + w) = u · v + u · w

**Norma (longitud) de un vector**:
$$\|\vec{v}\| = \sqrt{\vec{v} \cdot \vec{v}} = \sqrt{v_1^2 + v_2^2 + \cdots + v_n^2}$$

**Ángulo entre vectores**:
$$\cos\theta = \frac{\vec{u} \cdot \vec{v}}{\|\vec{u}\| \|\vec{v}\|}$$

### 8.18 Ortogonalidad

Dos vectores son **ortogonales** (perpendiculares) si su producto escalar es cero:
$$\vec{u} \perp \vec{v} \iff \vec{u} \cdot \vec{v} = 0$$

**Ejemplo**: u = (1, 2), v = (2, -1) → u·v = 1·2 + 2·(-1) = 2 - 2 = 0 → Son ortogonales

### 8.19 Producto Vectorial (solo en ℝ³)

$$\vec{u} \times \vec{v} = \begin{vmatrix} \vec{i} & \vec{j} & \vec{k} \\ u_1 & u_2 & u_3 \\ v_1 & v_2 & v_3 \end{vmatrix}$$

**Propiedades**:
- u × v es perpendicular tanto a u como a v
- ‖u × v‖ = ‖u‖ ‖v‖ sen(θ)
- u × v = -v × u (anticonmutativo)
- u × u = 0

**Ejemplo**: u = (1, 0, 0), v = (0, 1, 0) → u × v = (0, 0, 1)

---

## EJERCICIOS DE PRÁCTICA RECOMENDADOS

### Lógica
1. Construir tablas de verdad para (p → q) ↔ (¬p ∨ q)
2. Verificar si [(p → q) ∧ (q → r)] → (p → r) es tautología
3. Demostrar las leyes de De Morgan con tablas de verdad

### Relaciones
1. Verificar si R = {(x,y) / x + y es par} en {1,2,3,4,5} es de equivalencia
2. Encontrar las clases de equivalencia de "congruencia módulo 3" en ℤ

### Inducción
1. Demostrar por inducción que 1 + 3 + 5 + ... + (2n-1) = n²
2. Demostrar que 2ⁿ > n para todo n ∈ ℕ, n ≥ 1

### Funciones
1. Determinar si f(x) = x³ es inyectiva, sobreyectiva y/o biyectiva
2. Encontrar la inversa de f(x) = (2x+1)/(x-3)

### Trigonometría
1. Resolver el triángulo con A = 35°, B = 65°, a = 20
2. Calcular la altura de un árbol si su sombra mide 15m y el ángulo de elevación es 40°

### Geometría Analítica
1. Encontrar la ecuación de la circunferencia con centro (3,-2) que pasa por (1, 2)
2. Clasificar la cónica: 4x² + 9y² = 36

### Matrices
1. Calcular la inversa de [[2, 1], [1, 1]] usando adjuntos
2. Resolver por Cramer: 3x + 2y = 7, 5x - y = 3

---

## FÓRMULAS MÁS IMPORTANTES (PARA MEMORIZAR)

### Lógica
- ¬(p ∧ q) ≡ ¬p ∨ ¬q
- ¬(p ∨ q) ≡ ¬p ∧ ¬q
- p → q ≡ ¬p ∨ q

### Conjuntos y Relaciones
- Dom(R⁻¹) = Img(R)
- a ≤ b ⟺ a ∩ b = a ⟺ a ∪ b = b

### Inducción
- Paso base + Hipótesis + Tesis = Demostración completa

### Números Complejos
- i² = -1
- |z| = √(a² + b²)
- z̄ = a - bi
- De Moivre: [r(cos θ + i sen θ)]ⁿ = rⁿ(cos nθ + i sen nθ)

### Funciones
- (f ∘ g)⁻¹ = g⁻¹ ∘ f⁻¹
- sen²θ + cos²θ = 1
- log(a · b) = log a + log b

### Trigonometría
- sen(α + β) = sen α cos β + cos α sen β
- cos(α + β) = cos α cos β - sen α sen β
- Ley de senos: a/sen A = b/sen B = c/sen C
- Ley de cosenos: c² = a² + b² - 2ab cos C

### Geometría Analítica
- Distancia ℝ²: d = √[(x₂-x₁)² + (y₂-y₁)²]
- Distancia ℝ³: d = √[(x₂-x₁)² + (y₂-y₁)² + (z₂-z₁)²]
- Recta: y - y₀ = m(x - x₀)
- Circunferencia: (x-h)² + (y-k)² = r²

### Matrices
- det(AB) = det(A) · det(B)
- A⁻¹ = (1/det A) · adj(A)^T
- Tr(A+B) = Tr(A) + Tr(B)

---

**¡BUENA SUERTE EN TU EXAMEN FINAL!**
