# RESUMEN IA — ÁLGEBRA (versión ampliada)

> **Propósito**: Reconstrucción y ampliación del contenido del archivo `resumen ia.docx` original, integrado con información teórica de los PDFs y PPTs del directorio y subcarpetas de la materia. Organizado con la estructura original: **Qué es / Para qué sirve / Propiedades / Teoremas importantes / Ejemplo**.
>
> **Fuente**: archivos locales del directorio y subcarpetas (PDFs y PPTs). No se usó contenido de la web ni de la nube.

---

## EJE TEMÁTICO 1: LÓGICA MATEMÁTICA

### 1. ¿Qué es? (Definición)

Es la disciplina que estudia las **estructuras formales de los razonamientos** para determinar su validez. Se basa en el Cálculo de Proposiciones, donde una **proposición** es todo enunciado declarativo del cual se puede afirmar de forma unívoca si es Verdadero (V) o Falso (F), pero nunca ambos simultáneamente, respetando los principios de Identidad, No Contradicción y Tercer Excluido. Se clasifican en **Atómicas (Simples)**, que carecen de conectivos, y **Moleculares (Compuestas)**, que están unidas por operadores lógicos.

### 2. ¿Para qué sirve?

Sirve para **formalizar el lenguaje natural**, eliminando las ambigüedades de las palabras y transformándolas en un lenguaje simbólico estructurado. Permite demostrar si una conclusión matemática se desprende de forma válida a partir de ciertas premisas, sirviendo como la base del razonamiento deductivo y del diseño de sistemas computacionales.

### 3. ¿Cuáles son sus propiedades?

Se rige por las leyes del **Álgebra Proposicional (Álgebra de Boole)**, cuyas propiedades fundamentales permiten simplificar fórmulas lógicas complejas:

- **Idempotencia**: p ∧ p ≡ p ; p ∨ p ≡ p
- **Conmutativa**: p ∧ q ≡ q ∧ p ; p ∨ q ≡ q ∨ p
- **Asociativa**: (p ∧ q) ∧ r ≡ p ∧ (q ∧ r) ; (p ∨ q) ∨ r ≡ p ∨ (q ∨ r)
- **Distributiva**: p ∧ (q ∨ r) ≡ (p ∧ q) ∨ (p ∧ r) ; p ∨ (q ∧ r) ≡ (p ∨ q) ∧ (p ∨ r)
- **Absorción**: p ∧ (p ∨ q) ≡ p ; p ∨ (p ∧ q) ≡ p
- **Identidad**: p ∧ V ≡ p ; p ∨ F ≡ p
- **Dominación**: p ∧ F ≡ F ; p ∨ V ≡ V

**Conectivos lógicos**: ∧ (y), ∨ (o), ¬ (no), → (implica), ↔ (si y solo si), ⊕ (disyunción exclusiva).

### 4. ¿Qué teoremas y reglas importantes tiene?

**Leyes de De Morgan**: indican cómo negar correctamente operaciones combinadas:
```
¬(p ∧ q) ≡ ¬p ∨ ¬q
¬(p ∨ q) ≡ ¬p ∧ ¬q
```

**Implicaciones Asociadas (Condicionales Asociados)**: a partir de la condicional directa (p → q), se desprenden tres estructuras teóricas fundamentales:

- **Directa**: p → q
- **Recíproca**: q → p (NO equivalente)
- **Contraria**: ¬p → ¬q (NO equivalente)
- **Contrarrecíproca**: ¬q → ¬p (**única equivalente lógica a la directa**)

**Reglas de Inferencia (Razonamiento Válido)**: son esquemas tautológicos puros. Los más evaluados son:
- **Modus Ponens**: [(p → q) ∧ p] → q
- **Modus Tollens**: [(p → q) ∧ ¬q] → ¬p

**Cálculo de Predicados**: introduce Funciones Proposicionales P(x) sobre un Universo de Discurso y los Cuantificadores Universal (∀) y Existencial (∃). Su negación cambia el cuantificador:
```
¬[∀x : P(x)] ≡ ∃x : ¬P(x)
¬[∃x : P(x)] ≡ ∀x : ¬P(x)
```

**Circuitos Lógicos**: las proposiciones se traducen a circuitos con interruptores:
- AND (∧) en serie: la corriente pasa solo si todos los interruptores están cerrados.
- OR (∨) en paralelo: la corriente pasa si al menos un interruptor está cerrado.
- NOT (¬) como inversor: invierte la señal.

### 5. ¿Un ejemplo?

**De Inferencia**: Si la premisa 1 es "Si el motor tiene combustible, entonces el motor arranca" (p → q) y la premisa 2 es "El motor tiene combustible" (p), por la regla del **Modus Ponens**, la conclusión obligatoria y válida es "El motor arranca" (q).

---

## EJE TEMÁTICO 2: PRODUCTO CARTESIANO Y RELACIONES

### 1. ¿Qué es? (Definición)

Dados dos conjuntos A y B, el **Producto Cartesiano** A × B es el conjunto de todos los pares ordenados (x, y) tales que x ∈ A e y ∈ B. Es estrictamente no conmutativo.

Una **Relación Binaria (R)** de A en B se define matemáticamente como cualquier subconjunto del producto cartesiano (R ⊆ A × B). Posee un **Dominio** (elementos de partida relacionados) y una **Imagen** (elementos de llegada relacionados).

Su **Relación Inversa (R⁻¹)** invierte el orden de los pares, por lo que Dom(R⁻¹) = Img(R) y Img(R⁻¹) = Dom(R).

### 2. ¿Para qué sirve?

Sirve para **vincular y estructurar elementos** de uno o más conjuntos bajo un criterio lógico. Dependiendo de las propiedades que cumpla esa regla, nos permite agrupar elementos en clases con características idénticas o establecer jerarquías y cadenas de precedencia entre ellos.

### 3. ¿Cuáles son sus propiedades?

Se analizan en relaciones definidas sobre un mismo conjunto (R ⊆ A × A):

- **Reflexiva**: ∀x ∈ A : xRx (todo elemento se relaciona consigo mismo)
- **Simétrica**: xRy → yRx (si un elemento se relaciona con otro, el segundo se relaciona con el primero)
- **Antisimétrica**: xRy ∧ yRx → x = y (si dos elementos distintos se relacionan en un sentido, no pueden hacerlo en el inverso)
- **Transitiva**: xRy ∧ yRz → xRz (permite encadenar relaciones)

### 4. ¿Qué teoremas importantes tiene?

**Teorema Fundamental de las Relaciones de Equivalencia**: si una relación cumple simultáneamente con ser Reflexiva, Simétrica y Transitiva, se clasifica como **Relación de Equivalencia**. Este teorema demuestra que toda relación de equivalencia genera una **Partición** en el conjunto base, dividiéndolo en clases de equivalencia disjuntas (no se intersectan) cuya unión vuelve a formar el conjunto original.

**Relaciones de Orden**: si una relación es Reflexiva, Antisimétrica y Transitiva, es una **Relación de Orden** (permite clasificar de menor a mayor).

**Propiedad de Consistencia**: es el teorema que vincula las relaciones de orden con el cálculo de clases (conjuntos):
```
a ≤ b ⟺ a ∩ b = a ⟺ a ∪ b = b
```

### 5. ¿Un ejemplo?

La relación en el conjunto de las personas **"Nacer en la misma provincia"** es de **Equivalencia**, porque:
- **Reflexiva**: yo nací en la misma provincia que yo.
- **Simétrica**: si yo nací en la misma que vos, vos naciste en la misma que yo.
- **Transitiva**: si vos naciste en la misma que yo y él nació en la misma que vos, entonces él nació en la misma que yo.

**Divide a la población en clases disjuntas**: los correntinos, los chaqueños, los cordobeses, etc.

---

## EJE TEMÁTICO 3: SISTEMAS DE NUMERACIÓN E INDUCCIÓN

### 1. ¿Qué es? (Definición)

Es el **estudio constructivo, axiomático y algebraico de los conjuntos numéricos**. Comienza con los **Números Naturales** (ℕ), definidos rigurosamente a través de los **Axiomas de Peano**, los cuales establecen la existencia de un elemento inicial y de una función sucesor. Dentro de este eje se ubica el **Principio de Inducción Completa**, que es un método formal de demostración para proposiciones de variable natural.

### 2. ¿Para qué sirve?

Sirve para **dotar de una estructura algebraica formal** a las operaciones aritméticas y para **garantizar la validez universal** de teoremas, fórmulas o propiedades sobre infinitos elementos de un conjunto ordenado linealmente sin caer en demostraciones empíricas particulares.

### 3. ¿Cuáles son sus propiedades?

**Propiedades de los Enteros (ℤ)**: estructura de anillo conmutativo con unidad, donde toma relevancia el concepto de **Valor Absoluto** como medida métrica (distancia al cero) y sus desigualdades.

- **Valor absoluto**: |a| = a si a ≥ 0; |a| = −a si a < 0.
- **Propiedad Triangular**: |a + b| ≤ |a| + |b|.

**Propiedades de los Racionales (ℚ)**: cumplen con la **propiedad de Densidad**: entre dos números racionales distintos siempre existe otro número racional.

**Números Reales (ℝ)**: se definen formalmente para rellenar los "huecos" de los racionales mediante construcciones teóricas abstractas como las **Cortaduras de Dedekind** o **Sucesiones de intervalos encajados**.

**Números Complejos (ℂ)**: estructura de cuerpo algebraicamente cerrado que incorpora la unidad imaginaria i (i² = −1), perdiendo la propiedad de orden lineal.

### 4. ¿Qué teoremas importantes tiene?

**Principio de Inducción Completa (Teorema)**: sea P(n) una proposición definida para n ∈ ℕ. Si se cumple que:
1. **Paso Base**: P(1) es verdadero.
2. **Hipótesis Inductiva**: se supone P(k) verdadero para un k genérico.
3. **Tesis Inductiva**: se demuestra que P(k+1) es verdadero.

Entonces, la proposición es verdadera para todo n ∈ ℕ.

**Teorema Fundamental de la Aritmética**: todo número entero positivo mayor que 1 es primo o puede expresarse como un **producto único de factores primos**, salvo el orden de los factores.

**Teorema de De Moivre (Complejos)**: permite calcular potencias de números complejos en su **representación polar**:
```
[|z|·(cos θ + i·sen θ)]ⁿ = |z|ⁿ·(cos(nθ) + i·sen(nθ))
```

**Axiomas de Peano**:
1. 0 ∈ ℕ.
2. ∀n ∈ ℕ, ∃ n' ∈ ℕ (sucesor).
3. Si dos naturales tienen el mismo sucesor, son iguales.
4. El 0 no es sucesor de ningún natural.
5. Si S ⊆ ℕ contiene al 0 y es cerrado bajo el sucesor, entonces S = ℕ.

### 5. ¿Un ejemplo?

**Demostrar por inducción completa** que la suma de los primeros n números naturales consecutivos responde a la fórmula teórica:
```
1 + 2 + 3 + … + n = n(n+1)/2
```

**Demostración**:
- **Paso base** (n = 1): 1 = 1·(1+1)/2 = 1. ✓
- **Hipótesis inductiva**: 1 + 2 + … + k = k(k+1)/2.
- **Tesis inductiva** (n = k+1): 1 + 2 + … + k + (k+1) = k(k+1)/2 + (k+1) = (k+1)(k+2)/2. ✓

---

## EJE TEMÁTICO 4: FUNCIONES Y SUCESIONES

### 1. ¿Qué es? (Definición)

Una **Función** (f: A → B) es una relación especial entre dos conjuntos que cumple estrictamente con dos condiciones de forma simultánea:
- **Existencia**: todo elemento del dominio tiene asignada una imagen.
- **Unicidad**: esa imagen debe ser única.

Formalmente: ∀x ∈ A, ∃ y ∈ B / (x, y) ∈ f, y si (x, y) ∈ f y (x, z) ∈ f, entonces y = z.

Una **Sucesión** es simplemente un caso particular de función cuyo dominio está restringido al conjunto de los números naturales (ℕ).

### 2. ¿Para qué sirve?

Sirve para **modelar la dependencia funcional** entre variables, transformaciones de datos y procesos físicos, económicos o informáticos, donde a cada estímulo de entrada (causa) le corresponde una única y determinada respuesta de salida (efecto).

### 3. ¿Cuáles son sus propiedades?

Se clasifican según la distribución y correspondencia de sus elementos:

- **Inyectiva** (uno a uno): elementos distintos del dominio tienen imágenes distintas.
- **Sobreyectiva**: el conjunto Imagen es exactamente igual a todo el conjunto de Llegada (B).
- **Biyectiva**: cumple con ser Inyectiva y Sobreyectiva al mismo tiempo.

**Composición de Funciones** (g ∘ f): operación asociativa pero estrictamente no conmutativa.

### 4. ¿Qué teoremas importantes tiene?

**Teorema de Existencia de la Función Inversa**: una función admite una función inversa (f⁻¹) si y solo si la función original es **biyectiva**. Esto garantiza que al desarmar el camino de regreso, se sigan cumpliendo las leyes de existencia y unicidad.

**Teorema de Convergencia de Sucesiones**: una sucesión converge a un límite real L si para cualquier entorno pequeño que elijamos, a partir de un término en adelante, todos los infinitos términos de la sucesión caen dentro de ese entorno. Si no tiende a un punto, la sucesión es divergente u oscilante.

**Teorema de Weierstrass**: toda sucesión monótona y acotada es convergente.

### 5. ¿Un ejemplo?

La función f: ℝ → ℝ definida como **f(x) = 2x + 3** es una función **biyectiva**. Como cumple el teorema, admite inversa, la cual se halla despejando la variable independiente:
```
f⁻¹(x) = (x − 3)/2
```

---

## EJE TEMÁTICO 5: ECUACIONES, INECUACIONES Y RECURSIVIDAD

### 1. ¿Qué es? (Definición)

Las **ecuaciones e inecuaciones** son enunciados abiertos que plantean igualdades o desigualdades algebraicas que deben ser resueltas hallando su conjunto solución.

La **Recursividad** es un método de definición matemática donde las estructuras, funciones o relaciones se definen en términos de sí mismas a partir de uno o más **casos base** bien establecidos para evitar bucles infinitos.

### 2. ¿Para qué sirve?

Las ecuaciones sirven para encontrar valores críticos y puntos de equilibrio en sistemas lineales o cuadráticos. La recursividad y la **Notación O Grande** (O) sirven para analizar la complejidad temporal y el rendimiento de algoritmos informáticos complejos, modelando estructuras de datos jerárquicas como los Árboles.

### 3. ¿Cuáles son sus propiedades?

**Propiedades de las Desigualdades**: multiplicar o dividir ambos miembros de una inecuación por un número **negativo invierte el sentido** de la desigualdad.

**Propiedades de los Árboles**: en teoría de grafos, un árbol es un grafo conexo y acíclico. Cumple con la propiedad de que si tiene V vértices, posee exactamente V − 1 aristas.

### 4. ¿Qué teoremas importantes tiene?

**Análisis del Discriminante** (Δ = b² − 4ac): en ecuaciones de segundo grado, el teorema del discriminante determina la naturaleza de las raíces:
- Si Δ > 0 → raíces reales y distintas.
- Si Δ = 0 → raíces reales e iguales.
- Si Δ < 0 → raíces complejas conjugadas.

**Teorema Maestro (Recursividad)**: herramienta teórica para resolver relaciones de recurrencia que dividen el problema en subproblemas, determinando su **cota superior asintótica** de eficiencia en Notación O Grande.

### 5. ¿Un ejemplo?

La **Sucesión de Fibonacci** es el ejemplo clásico de relación recursiva:
- **Casos base**: F(0) = 0, F(1) = 1.
- **Fórmula de Recurrencia**: F(n) = F(n − 1) + F(n − 2) para todo n ≥ 2.

---

## EJE TEMÁTICO 6: TRIGONOMETRÍA PLANA Y ANALÍTICA

### 1. ¿Qué es? (Definición)

Es la rama de la matemática que estudia las **relaciones métricas entre los lados y los ángulos** de los triángulos. Se formaliza analíticamente a través de la **Circunferencia Fundamental** (un círculo de radio centrado en el origen con R = 1), donde las funciones trigonométricas se definen como razones geométricas abstractas e independientes del tamaño del triángulo.

### 2. ¿Para qué sirve?

Sirve para resolver **triángulos oblicuángulos** (calcular distancias, alturas o ángulos inaccesibles en topografía y física) y, fundamentalmente, para **analizar fenómenos periódicos**. Esto significa usar las funciones trigonométricas como modelos matemáticos para representar y predecir eventos de la realidad que se repiten en ciclos constantes de tiempo o espacio (ondas sonoras, luz, corriente alterna, mareas).

### 3. ¿Cuáles son sus propiedades?

**Periodicidad y Acotación**: las funciones seno y coseno son continuas, periódicas (con periodo estándar de 2π o 360°) y están **acotadas físicamente** en el rango [−1, 1].

**Naturaleza de los Ángulos**: en trigonometría analítica existen infinitos grados. No se limitan a una vuelta, sino que representan rotaciones libres: pueden superar los 360° (múltiples vueltas) y adoptar valores negativos si el giro se realiza a favor de las agujas del reloj.

**Identidad Trigonométrica Fundamental**:
```
sen²α + cos²α = 1
```
(se deduce aplicando el Teorema de Pitágoras sobre la circunferencia fundamental).

### 4. ¿Qué teoremas importantes tiene?

**Relación Trigonométrica Fundamental**: se deduce aplicando el Teorema de Pitágoras sobre las coordenadas (cos α, sen α) de la circunferencia fundamental de radio 1.

**Teorema del Coseno**: generalización de Pitágoras para cualquier triángulo:
```
a² = b² + c² − 2·b·c·cos A
```

**Teorema del Seno**: establece la proporcionalidad entre los lados y los senos de sus ángulos opuestos:
```
a / sen A = b / sen B = c / sen C
```

### 5. ¿Un ejemplo?

Un ejemplo práctico de uso de la trigonometría es calcular la altura de un objeto midiendo la longitud de su sombra y el ángulo de elevación al mirar fijamente su copa desde el extremo de la sombra. Por ejemplo, con 10 m de sombra y ángulo de 45°: 10 · tan(45°) = **10 metros**.

---

## EJE TEMÁTICO 7: GEOMETRÍA ANALÍTICA (PLANO, ESPACIO Y n DIMENSIONES)

### 1. ¿Qué es? (Definición)

Es la **unificación de la geometría abstracta con el álgebra lineal**. Utiliza sistemas de coordenadas cartesianas, vectores característicos y ecuaciones polinómicas para analizar las propiedades métricas, posiciones relativas e intersecciones de elementos geométricos en cualquier dimensión del espacio.

### 2. ¿Para qué sirve?

Permite **modelar geométricamente el espacio tridimensional real** (ingeniería, arquitectura, mecánica) mediante planos, rectas y superficies curvas. En **n dimensiones** (ℝⁿ), provee el marco analítico necesario para resolver y optimizar problemas complejos cuando se opera con múltiples variables independientes simultáneas.

### 3. ¿Cuáles son sus propiedades?

**Grado Algebraico**: las ecuaciones de **primer grado** (lineales) definen estructuras rectas y planas. Las de **segundo grado** (cuadráticas) definen estructuras curvas, clasificadas en:
- **Cónicas** en ℝ²: circunferencia, elipse, hipérbola, parábola.
- **Superficies Cuádricas** en ℝ³: esfera, elipsoide, hiperboloides, paraboloides.

**Paralelismo y Ortogonalidad**:
- Dos estructuras son paralelas si sus vectores directores o normales son **linealmente dependientes** (proporcionales).
- Dos estructuras son perpendiculares si sus vectores son ortogonales, lo cual se demuestra si su producto escalar da exactamente cero (u · v = 0).

### 4. ¿Qué teoremas importantes tiene?

**Teorema de Pitágoras Generalizado**: es la base métrica para determinar la distancia entre dos puntos en cualquier dimensión, sumando el cuadrado de las diferencias de todas sus coordenadas componentes:
```
d = √[Σᵢ₌₁ⁿ (x₂ᵢ − x₁ᵢ)²]
```

**Teorema de Reducción a Formas Canónicas**: mediante transformaciones lineales de rotación y traslación de ejes, permite eliminar los términos lineales y de producto cruzado para limpiar la ecuación y clasificar con precisión la cónica o cuádrica.

**Concepto de Hiperplano**: subespacio geométrico fundamental en ℝⁿ que posee exactamente una dimensión menos que el espacio que lo contiene (n − 1). Por lo tanto, en ℝ² un hiperplano es una recta; en ℝ³ es un plano.

### 5. ¿Un ejemplo?

**Intersección entre recta y plano en ℝ³**: al cruzar analíticamente sus ecuaciones, se genera un sistema lineal que arroja tres escenarios teóricos posibles:
- Se cortan en un único punto (**Sistema Compatible Determinado**).
- La recta es paralela exterior y jamás se tocan (**Sistema Incompatible**).
- La recta está completamente contenida dentro de la superficie del plano (**Sistema Compatible Indeterminado**).

---

## EJE TEMÁTICO 8: MATRICES Y DETERMINANTES

### 1. ¿Qué es? (Definición)

Las **matrices y los determinantes** son herramientas del álgebra que facilitan el **ordenamiento de datos**, así como su manejo. Los conceptos de matriz y todos los relacionados fueron desarrollados básicamente en el siglo XIX por matemáticos como los ingleses **J.J. Sylvester** y **Arthur Cayley** y el irlandés **William Hamilton**. Las matrices se encuentran en aquellos ámbitos en los que se trabaja con datos regularmente ordenados y aparecen en situaciones propias de las Ciencias Sociales, Económicas y Biológicas.

Una **matriz** es una tabla rectangular de números reales dispuestos en filas y columnas.

### 2. ¿Para qué sirve?

Las matrices se utilizan en el contexto de las ciencias como elementos que sirven para **clasificar valores numéricos** atendiendo a dos criterios o variables. Permiten representar:
- **Matrices de información**: recogen datos numéricos de un problema (ej: ventas vs. precios).
- **Matrices de relación**: indican si ciertos elementos están o no relacionados entre sí (1 si hay relación, 0 si no).

### 3. ¿Cuáles son sus propiedades?

**Tipos de matrices**:
- Matriz nula, matriz fila, matriz columna, matriz cuadrada.
- Diagonal principal, diagonal secundaria, traza.
- Triangular superior, triangular inferior, diagonal.
- Identidad, traspuesta, simétrica, antisimétrica.

**Operaciones**:
- **Suma y diferencia**: elemento a elemento.
- **Producto por escalar**: multiplicación de todos los elementos por k.
- **Producto de matrices**: A·B existe solo si el n° de columnas de A = n° de filas de B. **No** es conmutativo.

### 4. ¿Qué teoremas importantes tiene?

**Determinantes**: número asociado a una matriz cuadrada.
- Matriz 2 × 2: |a b; c d| = ad − bc.
- Matriz 3 × 3: **Regla de Sarrus** (sumar productos de diagonales positivas menos negativas).

**Menor complementario** Mᵢⱼ: determinante de la matriz eliminando fila i y columna j.
**Adjunto** Aᵢⱼ = (−1)^(i+j) · Mᵢⱼ.

**Propiedades**:
- det(A·B) = det(A) · det(B).
- det(Aᵗ) = det(A).
- **det(A) = 0 ⟺ A no es inversible**.

**Matriz inversa**: A⁻¹ = (1/det(A)) · adj(A). Existe si y solo si det(A) ≠ 0.

**Rango**: número de filas o columnas linealmente independientes.

### 5. ¿Un ejemplo?

**Aplicaciones de las matrices**:
- Resolución de sistemas de ecuaciones lineales.
- Transformaciones geométricas (rotaciones, escalas, traslaciones).
- Representación de grafos y redes.
- Codificación de información en computación.
- Modelado en estadística, economía, física e ingeniería.

---

## CIERRE DEL RESUMEN

Este archivo **resumen ia.md** integra:

1. **El contenido original de `resumen ia.docx`** (manteniendo su estructura de "Qué es / Para qué sirve / Propiedades / Teoremas importantes / Ejemplo").
2. **Información adicional de los PDFs y PPTs locales del directorio y subcarpetas de la materia**, específicamente de los archivos:
   - `AlC 1 Lógica.pptx`
   - `ALC3.pdf`, `ALC3 - induccion - reduced.pdf`
   - `ALC6 - Funciones inversas exp y log - reduced.pdf`
   - `ALC7 - Las funciones trigonometricas - reduced.pdf`
   - `ALC8 - Trigonometría analitica - reduced.pdf`
   - `ALC9 - Aplicaciones de trigonometría.pdf`
   - `Ecuaciones e inecuaciones.pdf`
   - `Funciones material.pdf`
   - `Matrices y determinantes.ppt`
   - `Matrices_determinantes_definicion.PDF`
   - `Tema 5.pdf`
   - `Rabufetti Tomo I Cap_1.pdf`
   - Entre otros.

**No se utilizó contenido de la web ni de la nube**. Todo el material proviene exclusivamente de los archivos locales del directorio y subcarpetas de la materia de Álgebra.