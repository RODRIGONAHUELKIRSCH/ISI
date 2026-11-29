# PROPUESTA COMPLETA DE TEMAS PARA EXAMEN ORAL TEÓRICO

> **Propósito**: Desarrollo teórico exhaustivo de los ocho ejes temáticos del programa de Álgebra, organizados como material de apoyo para el examen oral. Cada tema se desarrolla desde el aspecto estrictamente teórico: definiciones, propiedades, axiomas, teoremas, demostraciones y ejemplos conceptuales (sin ejercitación).
>
> **Fuente**: archivos y subcarpetas locales de la materia (PDFs y PPTs). Sin contenido de la web ni de la nube.

---

## ÍNDICE DE LA PROPUESTA COMPLETA

1. [**Lógica Matemática y Cálculo de Proposiciones**](#tema-1--lógica-matemática-y-cálculo-de-proposiciones)
2. [**Producto Cartesiano y Relaciones**](#tema-2--producto-cartesiano-y-relaciones)
3. [**Conjuntos Numéricos, Axiomas de Peano e Inducción Completa**](#tema-3--conjuntos-numéricos-axiomas-de-peano-e-inducción-completa)
4. [**Funciones Reales: Clasificación, Composición e Inversa**](#tema-4--funciones-reales-clasificación-composición-e-inversa)
5. [**Ecuaciones, Inecuaciones y Recursividad**](#tema-5--ecuaciones-inecuaciones-y-recursividad)
6. [**Trigonometría: Identidades, Ley del Seno y Ley del Coseno**](#tema-6--trigonometría-identidades-ley-del-seno-y-ley-del-coseno)
7. [**Geometría Analítica: Plano, Espacio y Vectores**](#tema-7--geometría-analítica-plano-espacio-y-vectores)
8. [**Matrices, Determinantes y Sistemas Lineales**](#tema-8--matrices-determinantes-y-sistemas-lineales)

---

# Tema 1 — Lógica Matemática y Cálculo de Proposiciones

## 1.1 Introducción y Motivación

La lógica matemática surge como intento de formalizar el razonamiento humano. Su objeto de estudio son las **proposiciones**: enunciados sobre los cuales puede decidirse unívocamente si son verdaderos o falsos.

## 1.2 Concepto de Proposición

Una **proposición** es todo enunciado declarativo del que se puede afirmar, sin ambigüedad, si es **Verdadero (V)** o **Falso (F)**, pero nunca ambos a la vez.

**Tipos**:
- **Atómicas (simples)**: carecen de conectivos lógicos. Son las unidades mínimas.
- **Moleculares (compuestas)**: se forman uniendo proposiciones mediante **conectivos lógicos**.

## 1.3 Conectivos Lógicos Fundamentales

| Conectivo            | Notación | Lectura             | Significado                              |
|----------------------|----------|---------------------|------------------------------------------|
| Conjunción           | p ∧ q    | "p y q"             | Verdadero solo si ambas lo son           |
| Disyunción           | p ∨ q    | "p o q"             | Verdadero si al menos una lo es          |
| Negación             | ¬p       | "no p"              | Invierte el valor de verdad              |
| Implicación          | p → q    | "si p entonces q"   | Falso solo si p es V y q es F            |
| Equivalencia         | p ↔ q    | "p si y solo si q"  | Verdadero si ambas tienen el mismo valor |
| Disyunción exclusiva | p ⊕ q    | "o bien p o bien q" | Verdadero solo si exactamente una lo es  |

## 1.4 Tablas de Verdad

Para dos proposiciones hay 2² = 4 combinaciones posibles:

| p | q | p ∧ q | p ∨ q | p → q | p ↔ q | ¬p | p ⊕ q |
|---|---|-------|-------|-------|-------|----|-------|
| V | V | V     | V     | V     | V     | F  | F     |
| V | F | F     | V     | **F** | F     | F  | V     |
| F | V | F     | V     | V     | F     | V  | V     |
| F | F | F     | F     | V     | V     | V  | F     |

**Observación fundamental**: la implicación p → q solo es falsa en el caso (p = V, q = F).

## 1.5 Tautologías, Contradicciones y Contingencias

- **Tautología**: proposición verdadera para todas las combinaciones (ej: p ∨ ¬p).
- **Contradicción**: proposición falsa para todas las combinaciones (ej: p ∧ ¬p).
- **Contingencia**: proposición verdadera en algunos casos y falsa en otros.

## 1.6 Equivalencias Lógicas Fundamentales

| Ley              | Forma              |
|------------------|--------------------|
| Doble negación   | ¬(¬p) ≡ p          |
| Implicación      | p → q ≡ ¬p ∨ q     |
| Contrarrecíproca | p → q ≡ ¬q → ¬p    |
| De Morgan        | ¬(p ∧ q) ≡ ¬p ∨ ¬q |
| De Morgan        | ¬(p ∨ q) ≡ ¬p ∧ ¬q |

## 1.7 Propiedades del Álgebra Proposicional (Álgebra de Boole)

Permiten simplificar expresiones complejas:

- **Idempotencia**: p ∧ p ≡ p ; p ∨ p ≡ p
- **Conmutativa**: p ∧ q ≡ q ∧ p ; p ∨ q ≡ q ∨ p
- **Asociativa**: (p ∧ q) ∧ r ≡ p ∧ (q ∧ r)
- **Distributiva**: p ∧ (q ∨ r) ≡ (p ∧ q) ∨ (p ∧ r)
- **Absorción**: p ∧ (p ∨ q) ≡ p ; p ∨ (p ∧ q) ≡ p
- **Identidad**: p ∧ V ≡ p ; p ∨ F ≡ p
- **Dominación**: p ∧ F ≡ F ; p ∨ V ≡ V

## 1.8 Condicionales Asociados

A partir de la condicional directa p → q:

| Nombre           | Forma   | Equivale a p → q |
|------------------|---------|------------------|
| Directa          | p → q   | —                |
| Recíproca        | q → p   | NO               |
| Contraria        | ¬p → ¬q | NO               |
| Contrarrecíproca | ¬q → ¬p | **SÍ**           |

## 1.9 Reglas de Inferencia

| Regla                    | Forma lógica                            |
|--------------------------|-----------------------------------------|
| **Modus Ponens**         | [(p → q) ∧ p] → q                       |
| **Modus Tollens**        | [(p → q) ∧ ¬q] → ¬p                     |
| **Silogismo Hipotético** | [(p → q) ∧ (q → r)] → (p → r)           |
| **Dilema Constructivo**  | [(p → q) ∧ (r → s) ∧ (p ∨ r)] → (q ∨ s) |

## 1.10 Cálculo de Predicados

- **Función proposicional** P(x): expresión que depende de una variable.
- **Cuantificador universal (∀)**: "Para todo" → ∀x ∈ U : P(x).
- **Cuantificador existencial (∃)**: "Existe" → ∃x ∈ U : P(x).

**Negación de cuantificadores**:

| Proposición | Negación   |
|-------------|------------|
| ∀x : P(x)   | ∃x : ¬P(x) |
| ∃x : P(x)   | ∀x : ¬P(x) |

## 1.11 Circuitos Lógicos (Aplicación)

| Conectivo | Disposición física                     |
|-----------|----------------------------------------|
| AND (∧)   | Serie: pasa solo si todos cerrados     |
| OR (∨)    | Paralelo: pasa si al menos uno cerrado |
| NOT (¬)   | Inversor                               |

---

# Tema 2 — Producto Cartesiano y Relaciones

## 2.1 Concepto de Producto Cartesiano

Dados dos conjuntos A y B no vacíos, el **producto cartesiano** A × B es el conjunto de todos los **pares ordenados** (x, y) tales que x ∈ A e y ∈ B.

**Definición formal**:
```
A × B = { (x, y) / x ∈ A ∧ y ∈ B }
```

## 2.2 Propiedades Fundamentales

- **Cardinalidad**: |A × B| = |A| · |B|.
- **No conmutativo**: A × B ≠ B × A.
- **Asociativo**: (A × B) × C = A × (B × C).
- **Distributivo** respecto de la unión: A × (B ∪ C) = (A × B) ∪ (A × C).
- **Distributivo** respecto de la intersección: A × (B ∩ C) = (A × B) ∩ (A × C).

## 2.3 Concepto de Relación Binaria

Una **relación binaria** R de A en B es cualquier subconjunto del producto cartesiano:
```
R ⊆ A × B
```

**En palabras**: una relación es un criterio lógico que selecciona ciertos pares del total posible.

## 2.4 Dominio, Imagen y Relación Inversa

- **Dominio** Dom(R): primeros componentes de los pares relacionados.
- **Imagen** Img(R): segundos componentes de los pares relacionados.

**Definiciones formales**:
```
Dom(R) = { x ∈ A / ∃ y ∈ B : (x, y) ∈ R }
Img(R) = { y ∈ B / ∃ x ∈ A : (x, y) ∈ R }
```

**Relación inversa**:
```
R⁻¹ = { (y, x) / (x, y) ∈ R }
```

**Propiedades**:
- Dom(R⁻¹) = Img(R).
- Img(R⁻¹) = Dom(R).

## 2.5 Propiedades de las Relaciones (sobre A × A)

| Propiedad         | Definición formal | Interpretación                                  |
|-------------------|-------------------|-------------------------------------------------|
| **Reflexiva**     | ∀x ∈ A : xRx      | Todo elemento se relaciona consigo mismo        |
| **Simétrica**     | xRy → yRx         | Si uno se relaciona con otro, el otro también   |
| **Antisimétrica** | xRy ∧ yRx → x = y | Solo x = y puede relacionarse en ambos sentidos |
| **Transitiva**    | xRy ∧ yRz → xRz   | Las relaciones se pueden encadenar              |

## 2.6 Teorema Fundamental de las Relaciones de Equivalencia

**Enunciado**: una relación R sobre un conjunto A es una **relación de equivalencia** si y solo si cumple simultáneamente las tres propiedades:
- Reflexiva.
- Simétrica.
- Transitiva.

**Consecuencia fundamental**: toda relación de equivalencia genera una **partición** del conjunto base A, dividiéndolo en **clases de equivalencia disjuntas** cuya unión vuelve a formar el conjunto original.

**Clase de equivalencia** del elemento a:
```
[a] = { x ∈ A / xRa }
```

## 2.7 Relación de Orden

Una relación R es de **orden** si cumple:
- Reflexiva.
- Antisimétrica.
- Transitiva.

Permite jerarquizar elementos de menor a mayor. Suele denotarse con ≤.

## 2.8 Propiedad de Consistencia de las Relaciones de Orden

Para clases A y B cualesquiera:
```
A ⊆ B ⟺ A ∩ B = A ⟺ A ∪ B = B
```

Este teorema vincula las relaciones de orden con el cálculo de clases (conjuntos).

## 2.9 Ejemplo Conceptual Completo

La relación **"Nacer en la misma provincia"** en el conjunto de personas:
- **Reflexiva**: yo nací en la misma provincia que yo.
- **Simétrica**: si vos naciste en la misma provincia que yo, entonces yo nací en la misma que vos.
- **Transitiva**: si vos naciste en la misma provincia que yo, y él nació en la misma que vos, entonces él nació en la misma provincia que yo.

**Resultado**: divide a la población en clases de equivalencia disjuntas (los correntinos, los chaqueños, los cordobeses, etc.).

---

# Tema 3 — Conjuntos Numéricos, Axiomas de Peano e Inducción Completa

## 3.1 Construcción Formal de los Conjuntos Numéricos

| Conjunto       | Construcción                                          |
|----------------|-------------------------------------------------------|
| ℕ (naturales)  | Axiomas de Peano                                      |
| ℤ (enteros)    | Se agregan los opuestos (negativos) a ℕ               |
| ℚ (racionales) | Se agregan los cocientes p/q con q ≠ 0                |
| ℝ (reales)     | Se completan los huecos de ℚ (cortaduras de Dedekind) |
| ℂ (complejos)  | Se agrega la unidad imaginaria i con i² = −1          |

**Inclusiones estrictas**: ℕ ⊂ ℤ ⊂ ℚ ⊂ ℝ ⊂ ℂ.

## 3.2 Axiomas de Peano

1. **Existencia del cero**: 0 ∈ ℕ.
2. **Sucesor**: ∀n ∈ ℕ, ∃ n' ∈ ℕ (existe un sucesor único).
3. **Inyectividad del sucesor**: ∀n, m ∈ ℕ : n' = m' ⟹ n = m.
4. **El cero no es sucesor**: ∀n ∈ ℕ : n' ≠ 0.
5. **Inducción**: Si S ⊆ ℕ contiene al 0 y es cerrado bajo el sucesor (n ∈ S ⟹ n' ∈ S), entonces S = ℕ.

## 3.3 Subconjunto Inductivo

Un subconjunto P ⊆ ℝ es **inductivo** cuando:
- 0 ∈ P
- ∀n ∈ P : (n + 1) ∈ P

**Propiedad fundamental**: ℕ es el **menor subconjunto inductivo** de ℝ.

## 3.4 Principio de Inducción Completa (PIC)

Pasos para probar que P(n) vale para todo n ∈ ℕ:

1. **Paso base**: verificar P(0) o P(1).
2. **Hipótesis inductiva**: suponer P(k) verdadero para un k genérico.
3. **Tesis inductiva**: demostrar P(k+1) usando la hipótesis.

**Conclusión**: P(n) es verdadera para todo n ∈ ℕ.

**Analogía del dominó**: el paso base tira la primera ficha; la hipótesis inductiva garantiza que cada ficha tira a la siguiente.

## 3.5 Valor Absoluto en ℤ

```
|a| = a    si a ≥ 0
|a| = −a   si a < 0
```

**Interpretación geométrica**: distancia de a al origen en la recta numérica.

**Propiedades**:
- |a| ≥ 0 para todo a ∈ ℤ.
- |a · b| = |a| · |b|.
- **Desigualdad triangular**: |a + b| ≤ |a| + |b|.
- **Desigualdad triangular inversa**: |a − b| ≥ ||a| − |b||.

## 3.6 Divisibilidad en ℤ

**Definición**: b | a si existe c ∈ ℤ tal que a = b · c.

**Equivalencias**: b | a ⟺ a es múltiplo de b ⟺ b es divisor de a.

## 3.7 Teorema de la División

Dados a, b ∈ ℕ con b ≠ 0, existen **únicos** c, r ∈ ℕ con 0 ≤ r < b tales que:

```
a = c · b + r
```

- c = **cociente**.
- r = **resto**.

**Caso particular**: si r = 0, entonces b | a (división exacta).

## 3.8 Números Primos y Compuestos

- **Primo** (p > 1): sus únicos divisores positivos son 1 y p.
- **Compuesto** (n > 1): tiene un divisor propio d con 1 < d < n.

**Casos extremos**: 0 y 1 no son primos ni compuestos.

## 3.9 Teorema Fundamental de la Aritmética

**Enunciado**: todo entero n > 1 puede expresarse como producto de números primos. Dicha factorización es **única** salvo el orden de los factores.

**Ejemplo conceptual**: 60 = 2² · 3 · 5.

## 3.10 mcd y mcm

- **mcd(a, b)**: mayor entero positivo que divide a la vez a a y b.
- **mcm(a, b)**: menor entero positivo múltiplo común de a y b.

**Propiedad fundamental**:
```
mcd(a, b) · mcm(a, b) = |a · b|
```

**Números coprimos**: mcd(a, b) = 1.

**Algoritmo de Euclides**:
```
mcd(a, b) = mcd(b, a mod b)
mcd(a, 0) = a
```

## 3.11 Demostración por Inducción Completa: Ejemplo Conceptual

**Proposición**: 1 + 2 + 3 + … + n = n(n+1)/2.

**Demostración**:
1. **Paso base** (n = 1): 1 = 1·(1+1)/2 = 1. ✓
2. **Hipótesis inductiva**: 1 + 2 + … + k = k(k+1)/2.
3. **Tesis inductiva** (n = k+1):
   - 1 + 2 + … + k + (k+1) = k(k+1)/2 + (k+1) = (k+1)(k+2)/2. ✓

## 3.12 Demostración de Infinitud de los Primos

Supongamos que hay solo finitos primos p₁, p₂, …, pₙ. Sea:
```
N = p₁ · p₂ · … · pₙ + 1
```

N es mayor que 1, así que tiene un divisor primo q. Pero q no puede ser ninguno de los pᵢ (pues q divide a N y a p₁·p₂·…·pₙ, luego divide a 1, absurdo). Por lo tanto, hay infinitos primos.

---

# Tema 4 — Funciones Reales: Clasificación, Composición e Inversa

## 4.1 Definición Formal de Función

Una **función** f: A → B cumple:
- **Existencia**: ∀x ∈ A, ∃ y ∈ B / (x, y) ∈ f.
- **Unicidad**: si (x, y) ∈ f y (x, z) ∈ f, entonces y = z.

Cada elemento x ∈ A (argumento) tiene asignada una única imagen f(x) ∈ B.

## 4.2 Partes de una Función

- **Dominio** Dom(f) = A.
- **Codominio** = B.
- **Imagen** Img(f) = { f(x) / x ∈ A } ⊆ B.

## 4.3 Clasificación de Funciones

### Inyectiva
```
x₁ ≠ x₂ ⟹ f(x₁) ≠ f(x₂)
```
Equivalentemente: f(x₁) = f(x₂) ⟹ x₁ = x₂.

### Sobreyectiva
```
Img(f) = B
```

### Biyectiva
Inyectiva **y** sobreyectiva. Establece correspondencia uno a uno.

## 4.4 Composición de Funciones

Dadas f: A → B y g: B → C:
```
(g ∘ f)(x) = g(f(x))
```

**Propiedades**:
- **Asociativa**: (h ∘ g) ∘ f = h ∘ (g ∘ f).
- **No conmutativa** en general.

## 4.5 Función Inversa

### Definición
f⁻¹: B → A cumple f⁻¹(f(x)) = x y f(f⁻¹(y)) = y.

### Teorema de Existencia
**f tiene inversa si y solo si f es biyectiva.**

### Cálculo
Se despeja x de y = f(x) y se intercambian x e y.

**Ejemplo conceptual**: f(x) = 2x + 3 ⟹ f⁻¹(x) = (x − 3)/2.

## 4.6 Sucesión como Función Especial

Una **sucesión** es una función a: ℕ → ℝ.

## 4.7 Convergencia de Sucesiones

(aₙ) converge a L si:
```
∀ε > 0, ∃N ∈ ℕ : ∀n ≥ N, |aₙ − L| < ε
```

### Teorema de Weierstrass
**Toda sucesión monótona y acotada es convergente.**

## 4.8 Propiedades de Paridad

- **Función par**: f(−x) = f(x). Simétrica respecto al eje y.
- **Función impar**: f(−x) = −f(x). Simétrica respecto al origen.

## 4.9 Desplazamientos y Transformaciones

| Transformación              | Nueva ecuación |
|-----------------------------|----------------|
| Vertical arriba k           | y = f(x) + k   |
| Vertical abajo k            | y = f(x) − k   |
| Horizontal derecha h        | y = f(x − h)   |
| Horizontal izquierda h      | y = f(x + h)   |
| Elongación vertical (k > 1) | y = k · f(x)   |
| Reflexión eje x             | y = −f(x)      |
| Reflexión eje y             | y = f(−x)      |

## 4.10 Funciones Exponencial y Logaritmo

- **Exponencial** f(x) = aˣ (a > 0, a ≠ 1): Dom ℝ, Rec (0, +∞).
- **Logaritmo** f(x) = logₐ(x): inversa de la exponencial. Dom (0, +∞), Rec ℝ.

**Identidad fundamental**:
```
logₐ(aˣ) = x    a^(logₐ x) = x
```

## 4.11 Ejemplo Conceptual Completo

Sea f(x) = 3x − 2:
- **Inyectiva**: f(x₁) = f(x₂) ⟹ 3x₁ − 2 = 3x₂ − 2 ⟹ x₁ = x₂. ✓
- **Sobreyectiva**: para todo y ∈ ℝ, x = (y+2)/3 ∈ ℝ cumple f(x) = y. ✓
- **Biyectiva** ⟹ tiene inversa.
- **Inversa**: f⁻¹(x) = (x+2)/3.

---

# Tema 5 — Ecuaciones, Inecuaciones y Recursividad

## 5.1 Definiciones

- **Ecuación**: igualdad entre dos expresiones que contiene una o más incógnitas.
- **Inecuación**: desigualdad entre expresiones con una o más incógnitas.
- **Recursividad**: método donde las estructuras se definen en términos de sí mismas a partir de **casos base**.

## 5.2 Ecuación Lineal (Primer Grado)

ax + b = 0, con a ≠ 0 ⟹ **x = −b/a**.

## 5.3 Ecuación Cuadrática (Segundo Grado)

ax² + bx + c = 0 ⟹ **fórmula general**:
```
x = (−b ± √(b² − 4ac)) / (2a)
```

**Discriminante**: Δ = b² − 4ac.

| Δ     | Naturaleza de las raíces        |
|-------|---------------------------------|
| Δ > 0 | Dos raíces reales distintas     |
| Δ = 0 | Raíz doble (real única)         |
| Δ < 0 | Dos raíces complejas conjugadas |

**Propiedades de las raíces**:
- Suma: x₁ + x₂ = −b/a
- Producto: x₁ · x₂ = c/a

## 5.4 Número Complejo como Solución

Cuando Δ < 0, las raíces son complejas: x = (−b ± i√|Δ|) / (2a).

**Unidad imaginaria**: i² = −1. La letra i no representa un número real sino una nueva entidad matemática que permite obtener el conjunto ℂ de los complejos.

**Suma y producto de un complejo y su conjugado**: son números reales. Esta propiedad es útil para simplificar cocientes y encontrar inversos multiplicativos.

**Ecuación x² = −p** (p > 0 real): tiene dos soluciones complejas: x = ±i√p.

## 5.5 Inecuaciones

**Propiedad fundamental**: multiplicar o dividir ambos miembros por un número **negativo invierte el sentido** de la desigualdad.

**Tipos de intervalos en la recta real**:
- (a, b): abierto (no incluye extremos).
- [a, b]: cerrado (incluye extremos).
- (a, b]: semiabierto.
- (a, ∞): infinito abierto.

**Resolución de desigualdades con valor absoluto**:
- |x| < k ⟺ −k < x < k.
- |x| > k ⟺ x > k o x < −k.

## 5.6 Ecuaciones con Valor Absoluto

- |A| = B (B ≥ 0) ⟺ A = B o A = −B.
- |A| < B (B > 0) ⟺ −B < A < B.
- |A| > B (B > 0) ⟺ A > B o A < −B.

## 5.7 Teorema del Discriminante

En ecuaciones de segundo grado, el discriminante determina la naturaleza de las raíces:
- Si Δ > 0 → raíces reales y distintas.
- Si Δ = 0 → raíces reales e iguales.
- Si Δ < 0 → raíces complejas conjugadas.

## 5.8 Recursividad

Una definición es **recursiva** cuando un objeto se define **en términos de sí mismo**, apoyándose en **casos base** que cortan la recursión.

**Notación O Grande**: describe el orden de crecimiento. Ejemplos: O(1) constante, O(log n) logarítmico, O(n) lineal, O(n²) cuadrático, O(2ⁿ) exponencial.

## 5.9 Teorema Maestro (Recursividad)

Herramienta para resolver relaciones de recurrencia que dividen el problema en subproblemas, determinando su **cota superior asintótica** en notación O.

**Aplicaciones**: análisis de complejidad algorítmica, modelado de estructuras de datos jerárquicas (árboles).

## 5.10 Propiedades de los Árboles (Grafos)

En teoría de grafos, un **árbol** es un grafo conexo y acíclico.

**Propiedad fundamental**: si un árbol tiene V vértices, posee exactamente V − 1 aristas.

## 5.11 Ejemplo Conceptual: Sucesión de Fibonacci

Definición recursiva clásica:
- **Casos base**: F(0) = 0, F(1) = 1.
- **Fórmula de recurrencia**: F(n) = F(n − 1) + F(n − 2) para n ≥ 2.

La sucesión genera: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, …

---

# Tema 6 — Trigonometría: Identidades, Ley del Seno y Ley del Coseno

## 6.1 Medición de Ángulos

- **Grado sexagesimal**: una vuelta = 360°.
- **Radián**: una vuelta = 2π rad.
- **Conversión**: 180° = π rad.

## 6.2 Razones Trigonométricas en el Triángulo Rectángulo

```
sen α  = cateto opuesto / hipotenusa
cos α  = cateto adyacente / hipotenusa
tan α  = cateto opuesto / cateto adyacente = sen α / cos α
csc α  = 1 / sen α
sec α  = 1 / cos α
cot α  = 1 / tan α = cos α / sen α
```

**Principio fundamental** (texto textual del material): *"Los dos triángulos tienen ángulos iguales, son semejantes y por tanto las razones entre lados correspondientes son proporcionales."* Esto justifica que las razones dependan solo del ángulo.

## 6.3 La Circunferencia Trigonométrica (Radio = 1)

Todo punto P sobre la circunferencia de radio 1 centrada en el origen se identifica con P = (cos α, sen α).

### Signos por Cuadrante

| Cuadrante | Ángulo      | sen | cos | tan |
|-----------|-------------|-----|-----|-----|
| I         | 0° – 90°    | +   | +   | +   |
| II        | 90° – 180°  | +   | −   | −   |
| III       | 180° – 270° | −   | −   | +   |
| IV        | 270° – 360° | −   | +   | −   |

## 6.4 Acotación y Periodicidad

- **Acotación**: rango de sen y cos es [−1, 1].
- **Periodicidad**: sen(α + 2π) = sen(α); cos(α + 2π) = cos(α).
- **Continuidad**: continuas en todo ℝ.

## 6.5 Identidad Trigonométrica Fundamental

Aplicando el Teorema de Pitágoras:
```
sen²α + cos²α = 1
```

**Consecuencias**: 1 + tan²α = sec²α ; 1 + cot²α = csc²α.

## 6.6 Ángulos Negativos y Mayores que 360°

En trigonometría analítica los ángulos representan **rotaciones libres**:
- **Negativos**: giro en sentido horario.
- **> 360°**: múltiples vueltas completas. Equivale al resto de dividir por 360°.

**Ejemplo**: sen(390°) = sen(30°) = 1/2.

## 6.7 Identidades de Suma y Resta

```
sen(a + b) = sen a · cos b + cos a · sen b
sen(a − b) = sen a · cos b − cos a · sen b

cos(a + b) = cos a · cos b − sen a · sen b
cos(a − b) = cos a · cos b + sen a · sen b

tan(a + b) = (tan a + tan b) / (1 − tan a · tan b)
tan(a − b) = (tan a − tan b) / (1 + tan a · tan b)
```

## 6.8 Identidades de Ángulo Doble

Aplicando las fórmulas de suma con a = b:

```
sen(2α) = 2 · sen α · cos α
cos(2α) = cos²α − sen²α = 2cos²α − 1 = 1 − 2sen²α
tan(2α) = 2·tan α / (1 − tan²α)
```

## 6.9 Identidades de Ángulo Mitad

```
sen(α/2) = ± √((1 − cos α)/2)
cos(α/2) = ± √((1 + cos α)/2)
tan(α/2) = sen α / (1 + cos α)
```

## 6.10 Funciones Trigonométricas Inversas

Para que una función trigonométrica admita inversa, debe ser **biunívoca**, por lo que se restringe su dominio:

| Función  | Dominio | Rango (de la inversa) |
|----------|---------|-----------------------|
| arcsen x | [−1, 1] | [−π/2, π/2]           |
| arccos x | [−1, 1] | [0, π]                |
| arctan x | ℝ       | (−π/2, π/2)           |

**Observación textual del material**: *"La función seno NO es biunívoca porque números diferentes dan el mismo valor de función. La parte azul (creciente) sí lo es."*

## 6.11 Ley del Seno

En todo triángulo de lados a, b, c y ángulos opuestos A, B, C:
```
a / sen A = b / sen B = c / sen C = 2R
```

donde R es el radio de la circunferencia circunscrita.

**Aplicabilidad**: cuando se conocen dos ángulos y un lado (AAL, ALA) o dos lados y el ángulo opuesto a uno de ellos (LLA).

## 6.12 Ley del Coseno

En todo triángulo de lados a, b, c y ángulo A opuesto al lado a:
```
a² = b² + c² − 2·b·c·cos A
```

**Generalización de Pitágoras**: cuando A = 90°, cos A = 0 y la fórmula se reduce a a² = b² + c².

**Aplicabilidad**: cuando se conocen dos lados y el ángulo entre ellos (LAL) o los tres lados (LLL).

## 6.13 Fórmula de De Moivre

Para complejos en **representación polar**:
```
[|z| · (cos θ + i · sen θ)]ⁿ = |z|ⁿ · (cos(nθ) + i · sen(nθ))
```

## 6.14 Aplicaciones Conceptuales

- **Topografía**: medición de alturas y distancias inaccesibles.
- **Navegación y astronomía**.
- **Física**: análisis de movimientos oscilatorios y ondas.
- **Ingeniería**: diseño de estructuras con movimiento circular.
- **Electricidad**: análisis de corriente alterna.

**Ejemplo conceptual**: para medir la altura de un árbol con una sombra de 10 m y un ángulo de elevación de 45°, la altura es 10 · tan(45°) = 10 m.

---

# Tema 7 — Geometría Analítica: Plano, Espacio y Vectores

## 7.1 Definición y Propósito

La **geometría analítica** unifica la geometría abstracta con el álgebra lineal. Utiliza sistemas de coordenadas cartesianas, vectores característicos y ecuaciones polinómicas para analizar las propiedades métricas, posiciones relativas e intersecciones de elementos geométricos.

## 7.2 Los Espacios ℝ², ℝ³ y ℝⁿ

- **ℝ² (Plano)**: pares (x, y) con x, y ∈ ℝ. Dos ejes perpendiculares (abscisa x y ordenada y). Se divide en cuatro cuadrantes.
- **ℝ³ (Tridimensional)**: ternas (x, y, z) con x, y, z ∈ ℝ. Tercer eje z perpendicular al plano ℝ².
- **ℝⁿ (n-dimensional)**: n-tuplas (x₁, x₂, …, xₙ). Sirve para modelar problemas con muchas variables simultáneas (estadística, economía, machine learning).

## 7.3 Distancia entre dos Puntos

**En ℝ²**: d(P₁, P₂) = √[(x₂ − x₁)² + (y₂ − y₁)²]

**En ℝ³**: d(P₁, P₂) = √[(x₂ − x₁)² + (y₂ − y₁)² + (z₂ − z₁)²]

**En ℝⁿ** (Teorema de Pitágoras generalizado):
```
d(P₁, P₂) = √[Σᵢ₌₁ⁿ (x₂ᵢ − x₁ᵢ)²]
```

## 7.4 Concepto de Vector

Un **vector** es un segmento orientado definido por:
- **Magnitud** (módulo): |v| ≥ 0.
- **Dirección**: la recta sobre la que está apoyado.
- **Sentido**: indicado por la flecha.

**Ejemplo conceptual**: velocidades y fuerzas tienen magnitud y dirección, representándose con segmentos de recta dirigidos.

**Vector PQ** con P = (x₁, y₁, z₁) y Q = (x₂, y₂, z₂):
```
PQ = (x₂ − x₁, y₂ − y₁, z₂ − z₁)
```

## 7.5 Operaciones con Vectores

Dados u = (u₁, u₂, u₃) y v = (v₁, v₂, v₃):

- **Suma**: u + v = (u₁+v₁, u₂+v₂, u₃+v₃).
- **Producto por escalar**: k·u = (k·u₁, k·u₂, k·u₃).
- **Vector unitario** en dirección de v: û = v / |v| (vector de módulo 1 con la misma dirección).

## 7.6 Producto Escalar (Punto)

Dados u = (u₁, u₂, u₃) y v = (v₁, v₂, v₃):
```
u · v = u₁v₁ + u₂v₂ + u₃v₃ = |u| · |v| · cos θ
```

donde θ es el ángulo entre los vectores.

**Propiedades**:
- u · v = 0 ⟺ u ⊥ v (perpendiculares).
- u · u = |u|².
- Conmutativo: u · v = v · u.
- Distributivo: u · (v + w) = u · v + u · w.

## 7.7 Producto Vectorial (Cruz) — solo en ℝ³

Dados u = (u₁, u₂, u₃) y v = (v₁, v₂, v₃):
```
u × v = (u₂v₃ − u₃v₂,  u₃v₁ − u₁v₃,  u₁v₂ − u₂v₁)
```

**Propiedades**:
- Es **perpendicular** tanto a u como a v.
- |u × v| = |u| · |v| · sen θ (área del paralelogramo que forman).
- **No conmutativo**: u × v = −(v × u).
- Anticonmutativo y distributivo.

## 7.8 Paralelismo y Ortogonalidad

- **Paralelismo**: dos vectores u y v son paralelos si v = k·u para algún escalar k.
- **Ortogonalidad**: u y v son ortogonales si u · v = 0.

**Aplicación**: dos rectas son paralelas si sus vectores directores son proporcionales; son perpendiculares si el producto escalar de sus vectores directores es cero.

## 7.9 Ecuaciones de Rectas y Planos

### Recta en ℝ²
Forma explícita: **y = m·x + b**, donde m es la pendiente y b la ordenada al origen.

### Recta en ℝ³ (Ecuación Paramétrica)
```
(x, y, z) = (x₀, y₀, z₀) + t·(a, b, c)
```
donde (x₀, y₀, z₀) es un punto y (a, b, c) es el vector director.

### Plano en ℝ³
**Forma paramétrica**:
```
(x, y, z) = (x₀, y₀, z₀) + s·u + t·v
```
con u y v vectores directores no paralelos.

**Forma cartesiana**: ax + by + cz = d, donde (a, b, c) es el vector normal al plano.

## 7.10 Grado Algebraico de las Ecuaciones

- **Primer grado (lineales)**: definen rectas y planos.
- **Segundo grado (cuadráticas)**: definen curvas clasificadas como:
  - **Cónicas** en ℝ²: circunferencia, elipse, hipérbola, parábola.
  - **Cuádricas** en ℝ³: esfera, elipsoide, hiperboloides, paraboloides, cono.

## 7.11 Concepto de Hiperplano

Un **hiperplano** es un subespacio geométrico fundamental en ℝⁿ que posee exactamente una dimensión menos que el espacio que lo contiene (n − 1).

- En ℝ²: un hiperplano es una **recta**.
- En ℝ³: un hiperplano es un **plano**.

## 7.12 Teoremas Importantes

### Teorema de Pitágoras Generalizado
Base métrica para la distancia entre puntos en cualquier dimensión:
```
d = √[Σᵢ₌₁ⁿ (x₂ᵢ − x₁ᵢ)²]
```

### Teorema de Reducción a Formas Canónicas
Mediante **rotación y traslación de ejes**, se eliminan los términos lineales y de producto cruzado para clasificar con precisión la cónica o cuádrica.

## 7.13 Intersección Recta-Plano en ℝ³

Al cruzar analíticamente las ecuaciones de una recta y un plano en ℝ³ se genera un **sistema lineal** con tres escenarios posibles:
- Se cortan en un único punto (**Sistema Compatible Determinado**).
- La recta es paralela exterior y jamás se tocan (**Sistema Incompatible**).
- La recta está completamente contenida dentro del plano (**Sistema Compatible Indeterminado**).

## 7.14 Ecuación de la Circunferencia

Una circunferencia con centro C(h, k) y radio r tiene ecuación:
```
(x − h)² + (y − k)² = r²
```

**Casos particulares**:
- Centro en el origen (0, 0): x² + y² = r².
- Radio 1 (circunferencia trigonométrica): x² + y² = 1.

## 7.15 Forma Punto-Pendiente y Explícita

La **forma punto-pendiente** para la ecuación de una recta:
```
y − y₁ = m(x − x₁)
```

que puede reescribirse como y = mx + b, donde b es la intersección con el eje y (ordenada al origen).

**Relación**: dados dos puntos (x₁, y₁) y (x₂, y₂), la pendiente es:
```
m = (y₂ − y₁) / (x₂ − x₁)
```

## 7.16 Vectores como Herramienta de Modelado

Los vectores modelan **cantidades con magnitud y dirección** en:
- Física: velocidad, fuerza, aceleración, campos.
- Ingeniería: tensiones, momentos.
- Computación gráfica: transformaciones geométricas.

---

# Tema 8 — Matrices, Determinantes y Sistemas Lineales

## 8.1 Concepto de Matriz

Una **matriz** A de orden m × n es un arreglo rectangular de m filas y n columnas con elementos aᵢⱼ ∈ ℝ.

**Notación**:
```
A = | a₁₁ a₁₂ … a₁ₙ |
    | a₂₁ a₂₂ … a₂ₙ |
    | …              |
    | aₘ₁ aₘ₂ … aₘₙ |
```

El elemento aᵢⱼ está en la fila i, columna j.

**Contexto histórico** (texto del material): los conceptos de matriz fueron desarrollados básicamente en el siglo XIX por matemáticos como los ingleses **J.J. Sylvester** y **Arthur Cayley** y el irlandés **William Hamilton**.

## 8.2 Tipos de Matrices

| Tipo                | Definición                              |
|---------------------|-----------------------------------------|
| Nula                | Todos los elementos son 0               |
| Fila                | Una sola fila (1 × n)                   |
| Columna             | Una sola columna (m × 1)                |
| Cuadrada            | m = n                                   |
| Triangular superior | aᵢⱼ = 0 si i > j                        |
| Triangular inferior | aᵢⱼ = 0 si i < j                        |
| Diagonal            | Solo elementos en la diagonal principal |
| Identidad Iₙ        | Diagonal con 1, resto 0                 |
| Traspuesta Aᵗ       | Intercambia filas por columnas          |
| Simétrica           | Aᵗ = A                                  |
| Antisimétrica       | Aᵗ = −A (diagonal nula)                 |

## 8.3 Diagonal, Traza

- **Diagonal principal**: a₁₁, a₂₂, …, aₙₙ.
- **Diagonal secundaria**: a₁ₙ, a₂,ₙ₋₁, …, aₙ₁.
- **Traza** Tr(A) = a₁₁ + a₂₂ + … + aₙₙ.

## 8.4 Suma y Diferencia

```
(A + B)ᵢⱼ = aᵢⱼ + bᵢⱼ
(A − B)ᵢⱼ = aᵢⱼ − bᵢⱼ
```

**Propiedades**: conmutativa, asociativa, elemento neutro (matriz nula), elemento opuesto.

## 8.5 Producto por un Escalar

```
(k·A)ᵢⱼ = k · aᵢⱼ
```

**Propiedades**: distributiva sobre suma de matrices, distributiva sobre suma de escalares, asociativa mixta, elemento neutro 1.

## 8.6 Traspuesta de una Matriz

Aᵗ resulta de **intercambiar filas y columnas**. Si A es m × n, entonces Aᵗ es n × m.

**Propiedades**:
- (Aᵗ)ᵗ = A.
- (A + B)ᵗ = Aᵗ + Bᵗ.
- (k·A)ᵗ = k·Aᵗ.
- (A·B)ᵗ = Bᵗ · Aᵗ.

## 8.7 Producto de Matrices

### Condición
Para A·B existe, **el número de columnas de A debe igualar al número de filas de B**.

### Definición
Si A es m × n y B es n × p, entonces C = A·B es m × p:
```
(C)ᵢⱼ = Σₖ₌₁ⁿ aᵢₖ · bₖⱼ
```

"El elemento (i, j) de A·B se obtiene multiplicando los elementos de la **fila i de A** por los elementos de la **columna j de B** y sumando los resultados."

### Propiedades
- **Asociativa**: (A·B)·C = A·(B·C).
- **Distributiva**: A·(B + C) = A·B + A·C.
- **No conmutativa**: A·B ≠ B·A en general.

## 8.8 Determinantes

### Matriz 2 × 2
```
| a  b |
| c  d | = a·d − b·c
```

### Menor Complementario
Dada matriz cuadrada A de orden n, el menor complementario Mᵢⱼ es el determinante de la matriz que se obtiene al suprimir la fila i y la columna j.

### Adjunto
```
Aᵢⱼ = (−1)^(i+j) · Mᵢⱼ
```

El signo viene dado por el patrón de tablero:
```
+ − + − …
− + − + …
+ − + − …
```

### Determinante por Expansión
```
det(A) = Σⱼ aᵢⱼ · Aᵢⱼ    (por fila i)
```

El resultado **no depende** de la fila o columna elegida.

## 8.9 Regla de Sarrus (3 × 3)

Se replican las dos primeras columnas a la derecha. Se suman los productos de las diagonales hacia abajo (positivas) menos los productos de las diagonales hacia arriba (negativas):

Para A = [[a, b, c], [d, e, f], [g, h, i]]:
```
det(A) = a·e·i + b·f·g + c·d·h − c·e·g − b·d·i − a·f·h
```

## 8.10 Propiedades de los Determinantes

- **Singularidad**: det(A) = 0 ⟺ A no es inversible.
- **Multiplicatividad**: det(A·B) = det(A) · det(B).
- **Involutividad**: det(Aᵗ) = det(A).
- **Factor escalar**: det(k·A) = kⁿ · det(A) (A de orden n).
- **Intercambio de filas**: cambia el signo.
- **Fila nula**: det(A) = 0.
- **Filas proporcionales**: det(A) = 0.

## 8.11 Matriz Inversa

### Definición
A⁻¹ cumple A · A⁻¹ = A⁻¹ · A = I.

### Teorema de Existencia
**A es inversible si y solo si det(A) ≠ 0.**

### Cálculo
```
A⁻¹ = (1 / det(A)) · adj(A)
```

donde adj(A) es la traspuesta de la matriz de cofactores.

### Propiedades
- (A⁻¹)⁻¹ = A.
- (A·B)⁻¹ = B⁻¹ · A⁻¹.
- (Aᵗ)⁻¹ = (A⁻¹)ᵗ.
- det(A⁻¹) = 1 / det(A).

## 8.12 Sistemas de Ecuaciones Lineales

Forma matricial: **A · x = b**.

### Teorema de Rouché–Frobenius

Sea A la matriz de coeficientes y (A|b) la matriz ampliada. El sistema es:

| Sistema                            | Condición                  | Soluciones           |
|------------------------------------|----------------------------|----------------------|
| **Compatible Determinado (SCD)**   | rango(A) = rango(A\|b) = n | Una única solución   |
| **Compatible Indeterminado (SCI)** | rango(A) = rango(A\|b) < n | Infinitas soluciones |
| **Incompatible (SI)**              | rango(A) ≠ rango(A\|b)     | Ninguna solución     |

### Regla de Cramer
Para sistemas cuadrados con det(A) ≠ 0:
```
xᵢ = det(Aᵢ) / det(A)
```

donde Aᵢ se obtiene reemplazando la columna i de A por b.

## 8.13 Concepto de Rango

El **rango** de A es el número de filas (o columnas) **linealmente independientes**.

**Cálculo**: orden del mayor menor no nulo de la matriz.

**Propiedades**:
- rango(A) = rango(Aᵗ).
- rango(A) ≤ min(m, n) para A de orden m × n.

## 8.14 Interpretación Geométrica de los Determinantes

- En ℝ²: |det(A)| = **área** del paralelogramo definido por las columnas de A.
- En ℝ³: |det(A)| = **volumen** del paralelepípedo definido por las columnas de A.

**Si det(A) = 0**: los vectores son linealmente dependientes (subespacio de menor dimensión).

## 8.15 Matrices de Información y de Relación

**Matrices de información**: recogen datos numéricos (ej: ventas vs. precios de productos).

**Matrices de relación**: indican si ciertos elementos están o no relacionados entre sí (1 si hay relación, 0 si no). Surgen al traducir información de un grafo a forma numérica.

## 8.16 Ejemplo Conceptual Completo

Sistema:
```
2x + y = 5
x − y = 1
```

Forma matricial:
```
A = | 2  1 |   x = | x |   b = | 5 |
    | 1 −1 |     | y |       | 1 |
```

**det(A)** = 2·(−1) − 1·1 = −3 ≠ 0 ⟹ **SCD**.

**Cramer**:
```
A₁ = | 5  1 |     A₂ = | 2  5 |
     | 1 −1 |          | 1  1 |

det(A₁) = 5·(−1) − 1·1 = −6
det(A₂) = 2·1 − 5·1 = −3

x = −6 / −3 = 2
y = −3 / −3 = 1
```

**Solución**: (2, 1).

---

## CIERRE DE LA PROPUESTA

Esta propuesta desarrolla los **ocho ejes temáticos completos** del programa de Álgebra, cubriendo la totalidad del contenido teórico formal necesario para el examen oral.

**Características**:
- **Enfoque estrictamente teórico**: definiciones, axiomas, teoremas, demostraciones.
- **Ejemplos conceptuales únicamente** (ilustrativos, no ejercicios).
- **Sin ejercitación ni preguntas de práctica**.
- **Fuente**: solo archivos locales del directorio y subcarpetas (PDFs y PPTs de la materia: Rabufetti Tomo I Cap_1.pdf, ALC1–ALC9, Matrices_determinantes_definicion.PDF, Tema 5.pdf, Funciones material.pdf, Ecuaciones e inecuaciones.pdf, entre otros).
- **Sin contenido de la web ni la nube**.

**Recomendación para el estudio oral**: dominar cada axioma en su forma original, poder enunciar cada teorema sin consultar apuntes, y ser capaz de deducir las propiedades más importantes a partir de los conceptos básicos.