# RESUMEN FINAL DE ÁLGEBRA — EXAMEN ORAL TEÓRICO

> **Propósito**: Resumen teórico completo para el examen oral de Álgebra. Cubre los ocho ejes temáticos con definiciones, propiedades, teoremas, fórmulas y ejemplos puntuales. Organizado con estructura de Qué es / Para qué sirve / Propiedades / Teoremas importantes / Ejemplo. Fuente: archivos y subcarpetas locales de la materia (PDFs y PPTs), sin contenido de la web.

---

## ÍNDICE

1. [Lógica Matemática y Proposiciones](#1-lógica-matemática-y-proposiciones)
2. [Producto Cartesiano y Relaciones](#2-producto-cartesiano-y-relaciones)
3. [Sistemas de Numeración e Inducción](#3-sistemas-de-numeración-e-inducción)
4. [Funciones y Sucesiones](#4-funciones-y-sucesiones)
5. [Ecuaciones, Inecuaciones y Recursividad](#5-ecuaciones-inecuaciones-y-recursividad)
6. [Trigonometría Plana y Analítica](#6-trigonometría-plana-y-analítica)
7. [Geometría Analítica: Plano, Espacio y Vectores](#7-geometría-analítica-plano-espacio-y-vectores)
8. [Matrices y Determinantes](#8-matrices-y-determinantes)

---

## GLOSARIO DE SÍMBOLOS FUNDAMENTALES

| Símbolo | Se lee / significa | Ejemplo |
|---------|---------------------|---------|
| ∈ | Pertenece a | 3 ∈ ℕ |
| ∉ | No pertenece a | −2 ∉ ℕ |
| ⊆ | Subconjunto de | ℕ ⊆ ℤ |
| ∪ | Unión de conjuntos | A ∪ B |
| ∩ | Intersección | A ∩ B |
| ∅ | Conjunto vacío | {x : x ≠ x} |
| ∀ | Para todo | ∀x ∈ ℝ |
| ∃ | Existe al menos uno | ∃x : x² = 4 |
| ∃! | Existe un único | ∃!x : x² = 0 → x = 0 |
| ∧ | Y lógico | p ∧ q |
| ∨ | O lógico | p ∨ q |
| ¬ | No (negación) | ¬p |
| → | Implica (si… entonces) | p → q |
| ↔ | Si y solo si | p ↔ q |
| ≡ | Equivalencia lógica / identidad | p ∧ p ≡ p |
| ⊥ | Perpendicular | u ⊥ v |
| ∥ | Paralelo | u ∥ v |
| ≤ | Menor o igual | x ≤ 5 |
| ≥ | Mayor o igual | x ≥ 0 |
| ≠ | Distinto de | x ≠ 0 |
| ⊕ | XOR (disyunción exclusiva) | p ⊕ q |
| ℕ | Naturales {0, 1, 2, …} | |
| ℤ | Enteros {…, −2, −1, 0, 1, 2, …} | |
| ℚ | Racionales p/q | ½ ∈ ℚ |
| ℝ | Reales | π ∈ ℝ |
| ℂ | Complejos a + bi | 3 + 2i ∈ ℂ |
| f⁻¹ | Función inversa | |
| ∘ | Composición | (f ∘ g)(x) |
| Σ | Sumatoria | Σᵢ₌₁ⁿ i |
| ∏ | Productoria | ∏ᵢ₌₁³ i |
| det(A) | Determinante de A | det = ad − bc |
| Tr(A) | Traza de A | |
| \|x\| | Valor absoluto | \|−5\| = 5 |
| \| | Divide (divisibilidad) | 3 \| 6 |

---

# 1. LÓGICA MATEMÁTICA Y PROPOSICIONES

## 1.1 ¿Qué es? (Definición)

La **Lógica Matemática** es la disciplina que estudia las **estructuras formales de los razonamientos** para determinar su validez. Se basa en el **Cálculo de Proposiciones**, donde una **proposición** es todo enunciado declarativo del cual se puede afirmar de forma unívoca si es **Verdadero (V)** o **Falso (F)**, pero nunca ambos simultáneamente, respetando los principios de Identidad, No Contradicción y Tercer Excluido.

## 1.2 ¿Para qué sirve?

Sirve para **formalizar el lenguaje natural**, eliminando las ambigüedades de las palabras y transformándolas en un lenguaje simbólico estructurado. Permite demostrar si una conclusión matemática se desprende de forma válida a partir de ciertas premisas, sirviendo como la base del razonamiento deductivo y del diseño de sistemas computacionales.

## 1.3 Clasificación de Proposiciones

**Proposiciones Atómicas (Simples)**: carecen de conectivos, son las más básicas.
- Ejemplo: "El cielo es azul".

**Proposiciones Moleculares (Compuestas)**: están unidas por operadores lógicos.
- Ejemplo: "Llueve Y hace frío".

## 1.4 Conectivos Lógicos

| Conectivo | Símbolo | Lectura |
|-----------|---------|---------|
| Conjunción | ∧ | y |
| Disyunción | ∨ | o (inclusivo) |
| Negación | ¬ | no |
| Implicación | → | si… entonces |
| Equivalencia | ↔ | si y solo si |
| Disyunción exclusiva | ⊕ | o… pero no ambos |

## 1.5 Tablas de Verdad

| p | q | p ∧ q | p ∨ q | p → q | p ↔ q | ¬p | p ⊕ q |
|---|---|-------|-------|-------|-------|----|-------|
| V | V | V | V | V | V | F | F |
| V | F | F | V | **F** | F | F | V |
| F | V | F | V | V | F | V | V |
| F | F | F | F | V | V | V | F |

**Observación fundamental**: p → q solo es falsa cuando p es V y q es F.

## 1.6 Propiedades del Álgebra Proposicional (Álgebra de Boole)

Estas propiedades fundamentales permiten simplificar fórmulas lógicas complejas:

- **Idempotencia**: p ∧ p ≡ p ; p ∨ p ≡ p
- **Conmutativa**: p ∧ q ≡ q ∧ p ; p ∨ q ≡ q ∨ p
- **Asociativa**: (p ∧ q) ∧ r ≡ p ∧ (q ∧ r) ; (p ∨ q) ∨ r ≡ p ∨ (q ∨ r)
- **Distributiva**: p ∧ (q ∨ r) ≡ (p ∧ q) ∨ (p ∧ r) ; p ∨ (q ∧ r) ≡ (p ∨ q) ∧ (p ∨ r)
- **Absorción**: p ∧ (p ∨ q) ≡ p ; p ∨ (p ∧ q) ≡ p

## 1.7 Leyes de De Morgan

Indican cómo **negar correctamente** operaciones combinadas:

- **Primera ley**: ¬(p ∧ q) ≡ ¬p ∨ ¬q
- **Segunda ley**: ¬(p ∨ q) ≡ ¬p ∧ ¬q

## 1.8 Implicaciones Asociadas (Condicionales Asociados)

A partir de la condicional directa **p → q** ("si p entonces q") se desprenden tres estructuras teóricas fundamentales:

| Nombre | Estructura | Equivalente a la directa |
|--------|------------|--------------------------|
| **Directa** | p → q | — |
| **Recíproca** | q → p | NO |
| **Contraria** | ¬p → ¬q | NO |
| **Contrarrecíproca** | ¬q → ¬p | **SÍ (única equivalente lógica)** |

## 1.9 Reglas de Inferencia (Razonamiento Válido)

Son esquemas tautológicos puros (siempre verdaderos). Los más evaluados son:

- **Modus Ponens**: [(p → q) ∧ p] → q
- **Modus Tollens**: [(p → q) ∧ ¬q] → ¬p
- **Silogismo Hipotético**: [(p → q) ∧ (q → r)] → (p → r)

## 1.10 Cálculo de Predicados

Introduce **Funciones Proposicionales** P(x) sobre un **Universo de Discurso** y los **Cuantificadores**:

- **Universal (∀)**: "Para todo" → ∀x ∈ A : P(x)
- **Existencial (∃)**: "Existe" → ∃x ∈ A : P(x)

Su negación cambia el cuantificador:
```
¬[∀x : P(x)] ≡ ∃x : ¬P(x)
¬[∃x : P(x)] ≡ ∀x : ¬P(x)
```

## 1.11 Circuitos Lógicos

Las proposiciones se traducen a circuitos:
- **AND (∧)** → interruptores en **serie**: la corriente pasa solo si todos están cerrados.
- **OR (∨)** → interruptores en **paralelo**: la corriente pasa si al menos uno está cerrado.
- **NOT (¬)** → **inversor**: invierte la señal.

## 1.12 Ejemplo Completo

**De Inferencia**: Si la premisa 1 es "Si el motor tiene combustible, entonces el motor arranca" (p → q) y la premisa 2 es "El motor tiene combustible" (p), por la regla del **Modus Ponens**, la conclusión obligatoria y válida es: "El motor arranca" (q).

---

# 2. PRODUCTO CARTESIANO Y RELACIONES

## 2.1 ¿Qué es? (Definición)

Dados dos conjuntos A y B, el **Producto Cartesiano** A × B es el conjunto de todos los pares ordenados (x, y) tales que x ∈ A e y ∈ B. Es estrictamente no conmutativo.

Una **Relación Binaria** (R) de A en B se define matemáticamente como cualquier subconjunto del producto cartesiano (R ⊆ A × B). Posee un **Dominio** (elementos de partida relacionados) y una **Imagen** (elementos de llegada relacionados).

Su **Relación Inversa** (R⁻¹) invierte el orden de los pares, por lo que Dom(R⁻¹) = Img(R) y Img(R⁻¹) = Dom(R).

## 2.2 ¿Para qué sirve?

Sirve para **vincular y estructurar elementos** de uno o más conjuntos bajo un criterio lógico. Dependiendo de las propiedades que cumpla esa regla, nos permite agrupar elementos en clases con características idénticas o establecer jerarquías y cadenas de precedencia entre ellos.

## 2.3 Definición Formal

```
A × B = { (x, y) / x ∈ A ∧ y ∈ B }
```

**Propiedades**:
- |A × B| = |A| · |B| (cardinalidad).
- **No** conmutativo: A × B ≠ B × A.

**Ejemplo numérico**: Si A = {1, 2} y B = {a, b, c} → A × B tiene 2 × 3 = 6 elementos.

## 2.4 Propiedades de las Relaciones (sobre A × A)

| Propiedad | Definición formal |
|-----------|-------------------|
| **Reflexiva** | ∀x ∈ A : xRx (todo elemento se relaciona consigo mismo) |
| **Simétrica** | xRy → yRx (si uno se relaciona con otro, el otro también) |
| **Antisimétrica** | xRy ∧ yRx → x = y |
| **Transitiva** | xRy ∧ yRz → xRz (las relaciones se pueden encadenar) |

## 2.5 Teoremas Importantes

### Teorema Fundamental de las Relaciones de Equivalencia
Si una relación cumple simultáneamente con ser **Reflexiva**, **Simétrica** y **Transitiva**, se clasifica como **Relación de Equivalencia**. Este teorema demuestra que toda relación de equivalencia genera una **Partición** en el conjunto base, dividiéndolo en clases de equivalencia disjuntas (no se intersectan) cuya unión vuelve a formar el conjunto original.

### Relaciones de Orden
Si una relación es **Reflexiva**, **Antisimétrica** y **Transitiva**, es una **Relación de Orden** (permite clasificar de menor a mayor).

### Propiedad de Consistencia
Es el teorema que vincula las relaciones de orden con el cálculo de clases (conjuntos):
```
a ≤ b ⟺ a ∩ b = a ⟺ a ∪ b = b
```

## 2.6 Ejemplo Completo

La relación en el conjunto de las personas **"Nacer en la misma provincia"** es de **Equivalencia**:
- **Reflexiva**: yo nací en la misma provincia que yo.
- **Simétrica**: si yo nací en la misma que vos, vos naciste en la misma que yo.
- **Transitiva**: si vos naciste en la misma provincia que yo, y él nació en la misma que vos, entonces él nació en la misma provincia que yo.

**Divide a la población en clases disjuntas**: los correntinos, los chaqueños, los cordobeses, etc.

---

# 3. SISTEMAS DE NUMERACIÓN E INDUCCIÓN

## 3.1 ¿Qué es? (Definición)

Es el **estudio constructivo, axiomático y algebraico de los conjuntos numéricos**. Comienza con los **Números Naturales** (ℕ), definidos rigurosamente a través de los **Axiomas de Peano**, los cuales establecen la existencia de un elemento inicial (0) y de una función sucesor. Dentro de este eje se ubica el **Principio de Inducción Completa**, que es un método formal de demostración para proposiciones de variable natural.

## 3.2 ¿Para qué sirve?

Sirve para **dotar de una estructura algebraica formal** a las operaciones aritméticas y para **garantizar la validez universal** de teoremas, fórmulas o propiedades sobre infinitos elementos de un conjunto ordenado linealmente sin caer en demostraciones empíricas particulares.

## 3.3 Conjuntos Numéricos

| Conjunto | Notación | Definición | Ejemplos |
|----------|----------|------------|----------|
| Naturales | ℕ | {0, 1, 2, 3, …} | 0, 7, 100 |
| Enteros | ℤ | {…, −2, −1, 0, 1, 2, …} | −5, 0, 12 |
| Racionales | ℚ | p/q con p, q ∈ ℤ, q ≠ 0 | ½, −¾, 0.333… |
| Irracionales | I | Decimales infinitos no periódicos | √2, π, e |
| Reales | ℝ | ℚ ∪ I | Todo punto de la recta numérica |
| Complejos | ℂ | a + bi, con i² = −1 | 3 + 2i, −i |

**Inclusión**: ℕ ⊂ ℤ ⊂ ℚ ⊂ ℝ ⊂ ℂ.

## 3.4 Propiedades de los Conjuntos Numéricos

### Propiedades de los Enteros (ℤ)
Estructura de **anillo conmutativo con unidad**, donde toma relevancia el concepto de **Valor Absoluto** como medida métrica (distancia al cero) y sus desigualdades.

**Valor absoluto**:
```
|a| = a    si a ≥ 0
|a| = −a   si a < 0
```

**Propiedad Triangular**: |a + b| ≤ |a| + |b|.

### Propiedades de los Racionales (ℚ)
Cumplen con la **propiedad de Densidad**: entre dos números racionales distintos siempre existe otro número racional. Todo decimal que termina o se repite (periódico) es racional.

### Números Reales (ℝ)
Se definen formalmente para rellenar los "huecos" de los racionales mediante construcciones teóricas abstractas como las **Cortaduras de Dedekind** o **Sucesiones de intervalos encajados**.

### Números Complejos (ℂ)
Estructura de **cuerpo algebraicamente cerrado** que incorpora la unidad imaginaria i (i² = −1), perdiendo la propiedad de orden lineal. Si z = a + bi, entonces:
- z̅ = a − bi (conjugado).
- |z| = √(a² + b²) (módulo).

## 3.5 Axiomas de Peano

1. **0 ∈ ℕ**.
2. ∀n ∈ ℕ, ∃ n' ∈ ℕ (sucesor de n).
3. Si dos naturales tienen el mismo sucesor, son iguales.
4. **0 no es sucesor** de ningún natural.
5. **Axioma de inducción**: si un subconjunto S de ℕ contiene al 0 y es cerrado bajo el sucesor, entonces S = ℕ.

## 3.6 Subconjunto Inductivo

P ⊆ ℝ es inductivo si cumple:
- 0 ∈ P
- n ∈ P ⟹ (n + 1) ∈ P

ℕ es el **menor subconjunto inductivo** de ℝ.

## 3.7 Principio de Inducción Completa

Sea P(n) una proposición definida para n ∈ ℕ. Si se cumple que:

1. **Paso Base**: P(1) es verdadero.
2. **Hipótesis Inductiva**: Se supone P(k) verdadero para un k genérico.
3. **Tesis Inductiva**: Se demuestra que P(k+1) es verdadero.

**Entonces**, la proposición es verdadera para todo n ∈ ℕ.

**Analogía del dominó**: el paso base tira la primera ficha; la hipótesis inductiva garantiza que cada ficha tira a la siguiente.

## 3.8 Teorema Fundamental de la Aritmética

Todo número entero positivo mayor que 1 es primo o puede expresarse como un **producto único de factores primos**, salvo el orden de los factores.

## 3.9 Teorema de De Moivre (Complejos)

Permite calcular potencias de números complejos en su **representación polar**:
```
[|z| · (cos θ + i · sen θ)]ⁿ = |z|ⁿ · (cos(nθ) + i · sen(nθ))
```

## 3.10 Ejemplo Completo

**Demostrar por inducción completa** que la suma de los primeros n números naturales consecutivos responde a la fórmula teórica:
```
1 + 2 + 3 + … + n = n(n+1) / 2
```

**Demostración**:
1. **Paso base** (n = 1): 1 = 1·(1+1)/2 = 1. ✓ Verdadero.
2. **Hipótesis inductiva**: suponer que vale para n = k, es decir: 1 + 2 + … + k = k(k+1)/2.
3. **Tesis inductiva** (para n = k+1):
   - 1 + 2 + … + k + (k+1) = k(k+1)/2 + (k+1) = (k+1)(k/2 + 1) = (k+1)(k+2)/2. ✓

Por el principio de inducción, vale para todo n ∈ ℕ.

---

# 4. FUNCIONES Y SUCESIONES

## 4.1 ¿Qué es? (Definición)

Una **Función** (f: A → B) es una relación especial entre dos conjuntos que cumple estrictamente con dos condiciones de forma simultánea:
- **Existencia**: todo elemento del dominio tiene asignada una imagen.
- **Unicidad**: esa imagen debe ser única.

Formalmente: ∀x ∈ A, ∃ y ∈ B / (x, y) ∈ f, y si (x, y) ∈ f y (x, z) ∈ f, entonces y = z.

Una **Sucesión** es simplemente un caso particular de función cuyo dominio está restringido al conjunto de los números naturales (ℕ).

## 4.2 ¿Para qué sirve?

Sirve para **modelar la dependencia funcional** entre variables, transformaciones de datos y procesos físicos, económicos o informáticos, donde a cada estímulo de entrada (causa) le corresponde una única y determinada respuesta de salida (efecto).

## 4.3 Clasificación según la Distribución de Elementos

| Tipo | Definición | Idea |
|------|------------|------|
| **Inyectiva (uno a uno)** | Elementos distintos del dominio tienen imágenes distintas | x₁ ≠ x₂ ⟹ f(x₁) ≠ f(x₂) |
| **Sobreyectiva** | El conjunto Imagen es exactamente igual a todo el conjunto de Llegada (B) | Img(f) = B |
| **Biyectiva** | Cumple con ser Inyectiva y Sobreyectiva al mismo tiempo | Correspondencia uno a uno |

## 4.4 Composición de Funciones (g ∘ f)

Operación **asociativa** pero estrictamente **no conmutativa**. (g ∘ f)(x) = g(f(x)).

## 4.5 Teoremas Importantes

### Teorema de Existencia de la Función Inversa
Una función admite una función inversa (f⁻¹) si y solo si la función original es **biyectiva**. Esto garantiza que al desarmar el camino de regreso, se sigan cumpliendo las leyes de existencia y unicidad.

### Teorema de Convergencia de Sucesiones
Una sucesión converge a un límite real L si para cualquier entorno pequeño que elijamos, a partir de un término en adelante, todos los infinitos términos de la sucesión caen dentro de ese entorno. Si no tiende a un punto, la sucesión es **divergente** u **oscilante**.

## 4.6 Propiedades de las Funciones Reales

- **Creciente**: x₁ < x₂ ⟹ f(x₁) < f(x₂).
- **Decreciente**: x₁ < x₂ ⟹ f(x₁) > f(x₂).
- **Par**: f(−x) = f(x) (gráfica simétrica respecto al eje y).
- **Impar**: f(−x) = −f(x) (gráfica simétrica respecto al origen).

## 4.7 Ejemplo Completo

La función f: ℝ → ℝ definida como **f(x) = 2x + 3** es una función **biyectiva**. Como cumple el teorema de existencia de inversa, admite inversa, la cual se halla despejando la variable independiente:
```
y = 2x + 3  ⟹  x = (y − 3)/2  ⟹  f⁻¹(x) = (x − 3)/2
```

---

# 5. ECUACIONES, INECUACIONES Y RECURSIVIDAD

## 5.1 ¿Qué es? (Definición)

Las **ecuaciones e inecuaciones** son enunciados abiertos que plantean igualdades o desigualdades algebraicas que deben ser resueltas hallando su conjunto solución.

La **Recursividad** es un método de definición matemática donde las estructuras, funciones o relaciones se definen en términos de sí mismas a partir de uno o más **casos base** bien establecidos para evitar bucles infinitos.

## 5.2 ¿Para qué sirve?

Las ecuaciones sirven para encontrar valores críticos y puntos de equilibrio en sistemas lineales o cuadráticos. La recursividad y la **Notación O Grande** (O) sirven para analizar la complejidad temporal y el rendimiento de algoritmos informáticos complejos, modelando estructuras de datos jerárquicas como los Árboles.

## 5.3 Ecuaciones

**Tipos principales**:
- **Lineal** (primer grado): ax + b = 0 ⟹ x = −b/a (con a ≠ 0).
- **Cuadrática** (segundo grado): ax² + bx + c = 0.

**Fórmula general cuadrática**:
```
x = (−b ± √(b² − 4ac)) / (2a)
```

**Discriminante**: Δ = b² − 4ac.

| Δ | Naturaleza de las raíces |
|---|--------------------------|
| Δ > 0 | Dos raíces reales distintas |
| Δ = 0 | Raíz doble (real única) |
| Δ < 0 | Dos raíces complejas conjugadas |

## 5.4 Inecuaciones

**Propiedad fundamental**: multiplicar o dividir ambos miembros de una inecuación por un número **negativo invierte el sentido** de la desigualdad.

**Representación en la recta real**:
- (a, b): intervalo abierto (no incluye extremos).
- [a, b]: intervalo cerrado (incluye extremos).
- (a, b]: semiabierto.
- (a, ∞): intervalo infinito.

## 5.5 Ecuaciones con Valor Absoluto

- |A| = B (con B ≥ 0) ⟺ A = B o A = −B.
- |A| < B (con B > 0) ⟺ −B < A < B.
- |A| > B (con B > 0) ⟺ A > B o A < −B.

## 5.6 Recursividad

Una definición es **recursiva** cuando un objeto se define **en términos de sí mismo**, apoyándose en **casos base** que cortan la recursión.

**Notación O Grande**: describe el orden de crecimiento (típicamente complejidad algorítmica). Ejemplo: O(n²) significa que el tiempo crece como el cuadrado del tamaño de la entrada.

## 5.7 Teoremas Importantes

### Análisis del Discriminante (Δ = b² − 4ac)
En ecuaciones de segundo grado, el teorema del discriminante determina la naturaleza de las raíces:
- Si Δ > 0 → raíces reales y distintas.
- Si Δ = 0 → raíces reales e iguales.
- Si Δ < 0 → raíces complejas conjugadas.

### Teorema Maestro (Recursividad)
Herramienta teórica para resolver relaciones de recurrencia que dividen el problema en subproblemas, determinando su **cota superior asintótica** de eficiencia en Notación O Grande.

### Propiedades de los Árboles
En teoría de grafos, un árbol es un grafo conexo y acíclico. Cumple con la propiedad de que si tiene V vértices, posee exactamente V−1 aristas.

## 5.8 Ejemplo Completo

La **Sucesión de Fibonacci** es el ejemplo clásico de relación recursiva:
- **Casos base**: F(0) = 0, F(1) = 1
- **Fórmula de Recurrencia**: F(n) = F(n−1) + F(n−2) para todo n ≥ 2.

---

# 6. TRIGONOMETRÍA PLANA Y ANALÍTICA

## 6.1 ¿Qué es? (Definición)

Es la rama de la matemática que estudia las **relaciones métricas entre los lados y los ángulos** de los triángulos. Se formaliza analíticamente a través de la **Circunferencia Fundamental** (un círculo de radio centrado en el origen con R = 1), donde las funciones trigonométricas se definen como razones geométricas abstractas e independientes del tamaño del triángulo.

## 6.2 ¿Para qué sirve?

Sirve para resolver triángulos oblicuángulos (calcular distancias, alturas o ángulos inaccesibles en topografía y física) y, fundamentalmente, para **analizar fenómenos periódicos**. Esto significa usar las funciones trigonométricas como modelos matemáticos para representar y predecir eventos de la realidad que se repiten en ciclos constantes de tiempo o espacio (ondas sonoras, luz, corriente alterna, mareas).

## 6.3 Ángulos y su Medición

- **Grado sexagesimal**: una vuelta completa = 360°.
- **Radián**: arco cuya longitud es igual al radio. Una vuelta completa = 2π rad.
- **Conversión**: 180° = π rad ⟹ 1° = π/180 rad.

## 6.4 Razones Trigonométricas en el Triángulo Rectángulo

Para un ángulo α en un triángulo rectángulo:

```
sen α  = cateto opuesto / hipotenusa
cos α  = cateto adyacente / hipotenusa
tan α  = cateto opuesto / cateto adyacente = sen α / cos α
csc α  = 1 / sen α
sec α  = 1 / cos α
cot α  = 1 / tan α = cos α / sen α
```

> *"Los dos triángulos tienen ángulos iguales, son semejantes y por tanto las razones entre lados correspondientes son proporcionales."*

## 6.5 Propiedades de las Funciones Trigonométricas

### Periodicidad y Acotación
Las funciones seno y coseno son continuas, periódicas (con periodo estándar de 2π o 360°) y están **acotadas físicamente** en el rango [−1, 1].

### Naturaleza de los Ángulos
En trigonometría analítica existen infinitos grados. No se limitan a una vuelta, sino que representan rotaciones libres: pueden superar los 360° (múltiples vueltas) y adoptar valores negativos si el giro se realiza a favor de las agujas del reloj.

## 6.6 Circunferencia Trigonométrica (Radio = 1)

En el plano cartesiano, sea un punto P = (cos α, sen α) sobre la circunferencia de radio 1 centrada en el origen.

**Signos por cuadrante**:

| Cuadrante | Ángulo | sen | cos | tan |
|-----------|--------|-----|-----|-----|
| I | 0° – 90° | + | + | + |
| II | 90° – 180° | + | − | − |
| III | 180° – 270° | − | − | + |
| IV | 270° – 360° | − | + | − |

## 6.7 Identidades Fundamentales

```
sen²α + cos²α = 1
tan α = sen α / cos α
1 + tan²α = sec²α
1 + cot²α = csc²α
```

## 6.8 Identidades de Suma y Resta

```
sen(a ± b) = sen a · cos b ± cos a · sen b
cos(a ± b) = cos a · cos b ∓ sen a · sen b
tan(a ± b) = (tan a ± tan b) / (1 ∓ tan a · tan b)
```

## 6.9 Identidades de Ángulo Doble y Mitad

**Doble**:
```
sen(2α) = 2 · sen α · cos α
cos(2α) = cos²α − sen²α = 2·cos²α − 1 = 1 − 2·sen²α
tan(2α) = 2·tan α / (1 − tan²α)
```

**Mitad**:
```
sen(α/2) = ±√((1 − cos α)/2)
cos(α/2) = ±√((1 + cos α)/2)
tan(α/2) = sen α / (1 + cos α)
```

## 6.10 Funciones Trigonométricas Inversas

Para definir la función inversa f⁻¹ de una función f, es esencial que f sea **biunívoca**. Esto es, si a ≠ b en el dominio de f, entonces f(a) ≠ f(b).

| Función | Dominio | Rango |
|---------|---------|-------|
| arcsen x | [−1, 1] | [−π/2, π/2] |
| arccos x | [−1, 1] | [0, π] |
| arctan x | ℝ | (−π/2, π/2) |

> *"La función seno NO es biunívoca porque números diferentes dan el mismo valor de función. La parte azul (creciente) sí lo es."*

## 6.11 Teoremas Importantes

### Relación Trigonométrica Fundamental
Se deduce aplicando el **Teorema de Pitágoras** sobre las coordenadas (x, y) = (cos α, sen α) de la circunferencia fundamental de radio 1:
```
sen²α + cos²α = 1
```

### Teorema del Coseno
Generalización de Pitágoras para cualquier triángulo:
```
a² = b² + c² − 2·b·c·cos A
```

### Teorema del Seno
Establece la proporcionalidad entre los lados y los senos de sus ángulos opuestos:
```
a / sen A = b / sen B = c / sen C
```

## 6.12 Ejemplo Completo (Aplicación: Tangente)

Un ejemplo práctico de uso de la trigonometría es calcular la altura de un árbol midiendo únicamente la longitud de su sombra proyectada en el suelo y el ángulo de elevación que se forma al mirar fijamente su copa desde el extremo de la sombra:
```
altura = longitud_sombra · tan(ángulo_de_elevación)
Por ejemplo: 10 m · tan(45°) = 10 m · 1 = 10 metros de altura.
```

---

# 7. GEOMETRÍA ANALÍTICA: PLANO, ESPACIO Y VECTORES

## 7.1 ¿Qué es? (Definición)

Es la **unificación de la geometría abstracta con el álgebra lineal**. Utiliza sistemas de coordenadas cartesianas, vectores característicos y ecuaciones polinómicas para analizar las propiedades métricas, posiciones relativas e intersecciones de elementos geométricos en cualquier dimensión del espacio.

## 7.2 ¿Para qué sirve?

Permite **modelar geométricamente el espacio tridimensional real** (ingeniería, arquitectura, mecánica) mediante planos, rectas y superficies curvas. En **n dimensiones** (el espacio ℝⁿ, formado por n-tuplas con n coordenadas independientes), provee el marco analítico necesario para resolver y optimizar problemas complejos cuando se opera con múltiples variables independientes simultáneas.

## 7.3 Los Espacios ℝ², ℝ³ y ℝⁿ

**ℝ² (Plano)**: formado por todos los pares (x, y) con x, y ∈ ℝ. Tiene dos ejes perpendiculares: abscisa (x) y ordenada (y). Se divide en cuatro cuadrantes.

**ℝ³ (Tridimensional)**: formado por ternas (x, y, z) con x, y, z ∈ ℝ. Se adiciona un tercer eje (z) perpendicular al plano ℝ².

**ℝⁿ (n-dimensional)**: generalización. ℝⁿ está formado por n-tuplas (x₁, x₂, …, xₙ) con xᵢ ∈ ℝ. Sirve para modelar problemas con muchas variables simultáneas.

> *"En ℝⁿ, un hiperplano es un subespacio geométrico fundamental que posee exactamente una dimensión menos que el espacio que lo contiene (n−1). Por lo tanto, en ℝ² un hiperplano es una recta; en ℝ³ es un plano."*

## 7.4 Distancia entre dos Puntos

**En ℝ²**: d(P₁, P₂) = √[(x₂ − x₁)² + (y₂ − y₁)²]

**En ℝ³**: d(P₁, P₂) = √[(x₂ − x₁)² + (y₂ − y₁)² + (z₂ − z₁)²]

**En ℝⁿ** (Teorema de Pitágoras generalizado):
```
d(P₁, P₂) = √[Σᵢ₌₁ⁿ (x₂ᵢ − x₁ᵢ)²]
```

## 7.5 Vectores

Un **vector** es un segmento orientado definido por:
- **Magnitud** (módulo): |v| ≥ 0.
- **Dirección**: la recta sobre la que está apoyado.
- **Sentido**: indicado por la flecha.

**Ejemplo**: velocidades y fuerzas tienen magnitud y dirección y con frecuencia se representan con un segmento de recta dirigido.

## 7.6 Operaciones con Vectores

Dados u = (u₁, u₂, u₃) y v = (v₁, v₂, v₃):

- **Suma**: u + v = (u₁+v₁, u₂+v₂, u₃+v₃)
- **Múltiplos y escalares**: k·u = (k·u₁, k·u₂, k·u₃)
- **Vector unitario** (en dirección de v): û = v / |v|

## 7.7 Producto Escalar (Punto)

```
u · v = u₁v₁ + u₂v₂ + u₃v₃ = |u| · |v| · cos θ
```

donde θ es el ángulo entre los vectores.

**Propiedades**:
- u · v = 0 ⟺ u ⊥ v (perpendiculares).
- u · u = |u|².
- Conmutativo y distributivo.

## 7.8 Producto Vectorial (Cruz)

En ℝ³:
```
u × v = (u₂v₃ − u₃v₂,  u₃v₁ − u₁v₃,  u₁v₂ − u₂v₁)
```

- Es **perpendicular** tanto a u como a v.
- |u × v| = |u| · |v| · sen θ (área del paralelogramo que forman).
- **No** es conmutativo: u × v = −(v × u).

## 7.9 Propiedades de Paralelismo y Ortogonalidad

- **Paralelismo**: dos estructuras son paralelas si sus vectores directores o normales son linealmente dependientes (proporcionales).
- **Ortogonalidad**: dos estructuras son perpendiculares si sus vectores son ortogonales, lo cual se demuestra si su producto escalar da exactamente cero (u · v = 0).

## 7.10 Grado Algebraico de las Ecuaciones

Las ecuaciones de **primer grado** (lineales) definen estructuras rectas y planas. Las de **segundo grado** (cuadráticas) definen estructuras curvas, clasificadas en:
- **Cónicas** en ℝ² (circunferencia, elipse, hipérbola, parábola).
- **Superficies Cuádricas** en ℝ³ (esfera, elipsoide, hiperboloides, paraboloides).

## 7.11 Teoremas Importantes

### Teorema de Pitágoras Generalizado
Es la base métrica para determinar la distancia entre dos puntos en cualquier dimensión, sumando el cuadrado de las diferencias de todas sus coordenadas componentes:
```
d = √[Σᵢ₌₁ⁿ (x₂ᵢ − x₁ᵢ)²]
```

### Teorema de Reducción a Formas Canónicas
Mediante transformaciones lineales de **rotación y traslación de ejes**, permite eliminar los términos lineales y de producto cruzado para limpiar la ecuación y clasificar con precisión la cónica o cuádrica.

## 7.12 Ejemplo Completo (Intersección Recta-Plano en ℝ³)

Al cruzar analíticamente las ecuaciones de una recta y un plano en ℝ³, se genera un **sistema lineal** que arroja tres escenarios teóricos posibles:
- Se cortan en un único punto (**Sistema Compatible Determinado**).
- La recta es paralela exterior y jamás se tocan (**Sistema Incompatible**).
- La recta está completamente contenida dentro de la superficie del plano (**Sistema Compatible Indeterminado**).

---

# 8. MATRICES Y DETERMINANTES

## 8.1 ¿Qué es? (Definición)

Las **matrices y los determinantes** son herramientas del álgebra que facilitan el **ordenamiento de datos**, así como su manejo. Los conceptos de matriz y todos los relacionados fueron desarrollados básicamente en el siglo XIX por matemáticos como los ingleses **J.J. Sylvester** y **Arthur Cayley** y el irlandés **William Hamilton**. Las matrices se encuentran en aquellos ámbitos en los que se trabaja con datos regularmente ordenados y aparecen en situaciones propias de las Ciencias Sociales, Económicas y Biológicas.

Una **matriz** es una tabla rectangular de números reales dispuestos en filas y columnas.

## 8.2 ¿Para qué sirve?

Las matrices se utilizan en el contexto de las ciencias como elementos que sirven para **clasificar valores numéricos** atendiendo a dos criterios o variables. Permiten representar:
- **Matrices de información**: recogen datos numéricos de un problema (ej: ventas vs. precios).
- **Matrices de relación**: indican si ciertos elementos están o no relacionados entre sí (1 si hay relación, 0 si no).

## 8.3 Definición Formal

Una matriz A de orden m × n es:
```
A = | a₁₁ a₁₂ … a₁ₙ |
    | a₂₁ a₂₂ … a₂ₙ |
    | …              |
    | aₘ₁ aₘ₂ … aₘₙ |
```

Cada elemento aᵢⱼ lleva dos subíndices: el primero "i" indica la fila y el segundo "j" la columna. Las matrices siempre se representan con letras mayúsculas.

**Ejemplo**: A = [[2, 1], [3, 4]] tiene 2 filas y 2 columnas (orden 2 × 2).

## 8.4 Tipos de Matrices

| Tipo | Definición |
|------|------------|
| **Matriz nula** | Todos sus elementos son 0 |
| **Matriz fila** | Solo tiene una fila (orden 1 × n) |
| **Matriz columna** | Solo tiene una columna (orden m × 1) |
| **Matriz cuadrada** | m = n (orden n × n) |
| **Diagonal principal** | Elementos a₁₁, a₂₂, …, aₙₙ |
| **Diagonal secundaria** | Elementos a₁ₙ, a₂,ₙ₋₁, …, aₙ₁ |
| **Traza** Tr(A) | Suma de la diagonal principal: a₁₁ + a₂₂ + … + aₙₙ |
| **Triangular superior** | aᵢⱼ = 0 si i > j |
| **Triangular inferior** | aᵢⱼ = 0 si i < j |
| **Diagonal** | Solo elementos en la diagonal principal |
| **Identidad** Iₙ | Diagonal con 1, resto 0 |
| **Traspuesta** Aᵗ | Intercambia filas por columnas |
| **Simétrica** | Aᵗ = A (elementos simétricos respecto a la diagonal) |
| **Antisimétrica** | Aᵗ = −A (diagonal principal nula) |

## 8.5 Propiedades de la Suma

- **Conmutativa**: A + B = B + A
- **Asociativa**: A + (B + C) = (A + B) + C
- **Elemento neutro**: la matriz nula del tamaño correspondiente.
- **Elemento opuesto de A**: matriz −A (cambia el signo a todos los elementos).

## 8.6 Producto por un Número Real

Dada una matriz A y un número real k, el producto k·A se realiza **multiplicando todos los elementos de A por k**, resultando otra matriz de igual tamaño.

**Propiedades**:
- Distributiva respecto de la suma de matrices: k·(A + B) = k·A + k·B
- Distributiva respecto de la suma de números: (k + d)·A = k·A + d·A
- Asociativa: k·(d·A) = (k·d)·A
- Elemento neutro: 1·A = A

## 8.7 Trasposición de Matrices

La traspuesta Aᵗ resulta de **intercambiar las filas y las columnas** de A. Si A es m × n, entonces Aᵗ es n × m.

**Propiedades**:
- (Aᵗ)ᵗ = A (la traspuesta de la traspuesta es la matriz original).
- (A + B)ᵗ = Aᵗ + Bᵗ
- (k·A)ᵗ = k·Aᵗ

## 8.8 Producto de Matrices

**Condición indispensable**: para multiplicar dos matrices A y B en este orden A·B, es necesario que **el número de columnas de A sea igual al número de filas de B**.

Si A es m × n y B es n × p, entonces C = A·B es m × p.

**Definición**: el elemento (i, j) de C se obtiene multiplicando los elementos de la **fila i de A** por la **columna j de B** y sumando los resultados:
```
(C)ᵢⱼ = Σₖ₌₁ⁿ aᵢₖ · bₖⱼ
```

**Propiedades del producto**:
- **Asociativo**: (A·B)·C = A·(B·C)
- **Distributivo** respecto de la suma: A·(B + C) = A·B + A·C
- **No** es conmutativo en general: A·B ≠ B·A

## 8.9 Determinantes

El **determinante** es un número asociado a una matriz cuadrada. Permite simplificar operaciones matriciales tales como el cálculo del rango o de la matriz inversa.

**Para matriz 2 × 2**:
```
|a  b|
|c  d| = a·d − b·c
```

**Menor complementario** Mᵢⱼ: determinante de la matriz que se obtiene al suprimir la fila i y la columna j.

**Adjunto** Aᵢⱼ: menor complementario con signo:
```
Aᵢⱼ = (−1)^(i+j) · Mᵢⱼ
```

**Regla de Sarrus (para 3 × 3)**: se replican las dos primeras columnas a la derecha y se suman los productos de las diagonales (positivas) menos los productos de las diagonales (negativas).

**Propiedades fundamentales**:
- det(A) = 0 ⟺ A **no es inversible** (matriz singular).
- det(A·B) = det(A) · det(B).
- det(Aᵗ) = det(A).

## 8.10 Matriz Inversa

A⁻¹ es la inversa de A si cumple: A · A⁻¹ = A⁻¹ · A = I.

**Teorema**: A es inversible si y solo si det(A) ≠ 0.

**Cálculo**:
```
A⁻¹ = (1 / det(A)) · adj(A)
```
donde adj(A) es la matriz adjunta (traspuesta de la matriz de cofactores).

## 8.11 Teoremas Importantes

### Teorema de Rouché–Frobenius
Clasifica los sistemas de ecuaciones lineales A·x = b:
- **Compatible Determinado (SCD)**: una única solución (cuando rango(A) = rango(A|b) = n).
- **Compatible Indeterminado (SCI)**: infinitas soluciones (cuando rango(A) = rango(A|b) < n).
- **Incompatible (SI)**: ninguna solución (cuando rango(A) ≠ rango(A|b)).

### Regla de Cramer
Para sistemas cuadrados con det(A) ≠ 0:
```
xᵢ = det(Aᵢ) / det(A)
```
donde Aᵢ se obtiene reemplazando la columna i de A por b.

## 8.12 Aplicaciones de las Matrices

- Resolución de sistemas de ecuaciones lineales.
- Transformaciones geométricas (rotación, escala, traslación).
- Representación de grafos y redes.
- Codificación de información en computación.
- Modelado en estadística, economía, física e ingeniería.

## 8.13 Ejemplo Completo

Cálculo del determinante de la matriz:
```
A = | −2  4   5 |
    |  6  7  −3 |
    |  3  0   2 |
```

**Aplicando Sarrus**:
- **Sumandos positivos**:
  - Diagonal principal: (−2) · 7 · 2 = −28
  - Paralela superior: 4 · (−3) · 3 = −36
  - Paralela inferior: 6 · 0 · 5 = 0
- **Sumandos negativos**:
  - Diagonal secundaria: 5 · 7 · 3 = 105
  - Paralela superior: 4 · 6 · 2 = 48
  - Paralela inferior: 0 · (−2) · (−3) = 0

det(A) = (−28) + (−36) + 0 − [105 + 48 + 0] = −64 − 153 = **−217**