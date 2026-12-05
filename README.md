# Paradigmas de Programación: Haskell y Prolog

[![CI](https://github.com/wolkowyski/paradigmas-haskell-prolog/actions/workflows/ci.yml/badge.svg)](https://github.com/wolkowyski/paradigmas-haskell-prolog/actions/workflows/ci.yml)
[![Haskell](https://img.shields.io/badge/Haskell-GHC%209.14%20%C2%B7%209.10-5D4F85?logo=haskell&logoColor=white)](https://www.haskell.org/)
[![SWI-Prolog](https://img.shields.io/badge/SWI--Prolog-11%20%C2%B7%2010-E61B23)](https://www.swi-prolog.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Resoluciones de la práctica de **Paradigmas de Programación** (Ingeniería en Sistemas de Información, UTN FRRe, cursada 2024) para los paradigmas **funcional** y **lógico**:

- **Haskell:** el [Trabajo Práctico 5](docs/catedra/TP5%20-%20Programación%20funcional%20(guía).pdf) completo (problemas aritméticos, listas, funciones de orden superior y estructuras infinitas).
- **Prolog:** los ejemplos de las clases de programación lógica (resolución, árboles SLD, árbol genealógico) y los problemas de búsqueda que se plantearon (jarras de agua, mapa de ciudades, 8-puzzle, misioneros y caníbales, torres de Hanoi).

Cada ejercicio tiene pruebas automáticas que corren en GitHub Actions. Así se ve uno de los problemas de búsqueda, resuelto por el mismo algoritmo de control que los demás:

```text
?- mostrar(amplitud).          % prolog/busqueda/jarras.pl
Solución primero en amplitud (6 pasos):
  inicio: jarras(0,0)
  r1_llenar_jarra_1 -> jarras(4,0)
  r9_volcar_1_en_2_hasta_llenarla -> jarras(1,3)
  r4_vaciar_jarra_2 -> jarras(1,0)
  r7_volcar_1_en_2 -> jarras(0,1)
  r1_llenar_jarra_1 -> jarras(4,1)
  r9_volcar_1_en_2_hasta_llenarla -> jarras(2,3)
```

El paradigma orientado a objetos está en otro repositorio: [La Conquista](https://github.com/wolkowyski/la-conquista-pharo), el trabajo integrador en Pharo (Smalltalk).

## Contenido

```text
paradigmas-haskell-prolog/
├── haskell/
│   ├── src/
│   │   ├── Arithmetic.hs      TP5 §1  problemas aritméticos (1.1 a 1.12)
│   │   ├── Lists.hs           TP5 §2  problemas con listas (2.1 a 2.28)
│   │   ├── HigherOrder.hs     TP5 §3  funciones de orden superior (3.1 a 3.5)
│   │   └── Infinite.hs        TP5 §4  estructuras infinitas (4.1 a 4.5)
│   └── test/Spec.hs           una o más pruebas por ejercicio
├── prolog/
│   ├── clases/                ejemplos de las clases de lógica
│   │   ├── tio.pl             ¿quién es el tío de Diego? (resolución)
│   │   ├── resolucion.pl      ejemplo de resolución y árbol SLD
│   │   ├── amigos.pl          "Manos a la obra 1": las amigas de Matías
│   │   └── ancestros.pl       "Manos a la obra 2": los ancestros de Juan
│   ├── busqueda/
│   │   ├── busqueda.pl        el algoritmo de control: primero en profundidad y en amplitud
│   │   ├── jarras.pl          las jarras de 4 y 3 litros
│   │   ├── ciudades.pl        camino de S a G (comparación de estrategias)
│   │   ├── puzzle8.pl         el 8-puzzle, con detección de casos sin solución
│   │   ├── misioneros.pl      3 misioneros y 3 caníbales
│   │   └── hanoi.pl           torres de Hanoi
│   └── tests/tests.pl         pruebas con plunit
└── docs/catedra/              guía del TP5 y diapositivas de las clases
```

## Cómo ejecutarlo

### Con Docker (sin instalar nada)

```bash
# Haskell: pruebas del TP5
docker run --rm -v "$PWD/haskell:/work" -w /work haskell:9.14.1 runghc -isrc test/Spec.hs

# Haskell: probar funciones a mano
docker run --rm -it -v "$PWD/haskell:/work" -w /work haskell:9.14.1 ghci -isrc src/Lists.hs

# Prolog: pruebas
docker run --rm -v "$PWD:/work" -w /work swipl:11.0.1 swipl -g run_tests -t halt prolog/tests/tests.pl

# Prolog: ver una solución paso a paso
docker run --rm -it -v "$PWD/prolog/busqueda:/work" -w /work swipl:11.0.1 swipl jarras.pl
?- mostrar(amplitud).
```

En Windows con Git Bash, anteponer `MSYS_NO_PATHCONV=1` a los comandos de Docker.

### Con GHC y SWI-Prolog instalados

```bash
cd haskell && runghc -isrc test/Spec.hs     # o: ghci -isrc src/Arithmetic.hs
swipl -g run_tests -t halt prolog/tests/tests.pl
swipl prolog/clases/ancestros.pl            # ?- ancestro(X, juan).
```

## Haskell: TP5

Las funciones están definidas con recursión y ajuste de patrones, como pide la guía, en lugar de usar la función del Prelude que ya hace lo mismo. Donde la guía da un nombre (`cociente`, `resto`, `fact`, `binario`, `carn`, `cola`, `conCola`, `reversa`, `prom`, `palindromo`, `aplicaSeq`, `rechazar`, `parList`, `divide`, `listaSuc`, `rep`, `potencias`) se respetó; el resto tiene nombre en inglés y el número de ejercicio en el comentario.

### Ejercicios de "decir cuáles son verdaderas"

**2.1.** `fi` devuelve la lista sin su último elemento e ignora el segundo argumento. Con la lista vacía falla, porque ninguna ecuación la contempla.

| | Afirmación | | Por qué |
|---|---|---|---|
| a | `fi "abcd" 'a'` → `"ab"` | Falsa | da `"abc"` |
| b | `fi "abcd" 'e'` → `"abcde"` | Falsa | da `"abc"`; el segundo argumento no se usa |
| c | `fi "edcb" 'a'` → `"edcb":'a'` | Falsa | además, `"edcb":'a'` está mal tipado |
| d | `fi "abcd" 'a'` → `"aba"` | Falsa | da `"abc"` |
| e | `fi "abcde" 'f'` → `"abc"++"d"` | **Verdadera** | `"abcd"` |
| f | `fi "abcde" 'f'` → `"abc"++"d" y` | Falsa | la expresión aplica `"d"` a `y`: error de tipos |
| g | `fi "xyzw" 'w'` → `"xyz"` | **Verdadera** | |

**2.2.** `fa` devuelve el último carácter seguido de una `'x'` por cada uno de los otros: `fa "abcd" = "dxxx"`. Con la cadena vacía falla.

| | Afirmación | | Por qué |
|---|---|---|---|
| a | `fa "abcd"` → `"abcx"` | Falsa | da `"dxxx"` |
| b | `fa "abcx"` → `"xxxx"` | **Verdadera** | el último es `'x'` y le siguen tres `'x'` |
| c | `fa "a"` → `"ax"` | Falsa | da `"a"` (primera ecuación) |
| d | `fa "xxxx"` → `"xxxx"` | **Verdadera** | |
| e | `fa ""` → `""` | Falsa | error: ninguna ecuación acepta `""` |
| f | `fa ""` → `"x"` | Falsa | mismo error |
| g | `fa "xxxy"` → `"y"` | Falsa | da `"yxxx"` |

**2.3.** `otro :: [a] -> [[a]] -> [a]`. La clave está en la última ecuación: en `x:a`, `a` tiene que ser una lista de elementos del tipo de `x`, así que el segundo argumento es una lista de listas.

### Interpretaciones

- **1.8:** la guía escribe "Σ(3·i)+1". Se tomó el +1 dentro de la sumatoria, Σ(3i+1), que es la lectura que necesita recursión sobre el término. Lo mismo con Σ(3i−1).
- **2.19 y 2.20:** se distinguieron así: 2.19 busca la secuencia **contigua** dentro de la otra; 2.20 acepta que haya elementos en el medio, respetando el orden (el ejemplo de la guía, `[1,3,5]` en `[1,2,3,4,5,5]`, es de este tipo).
- **2.27:** los dos generadores son infinitos y la comprensión nunca terminaría de recorrer el primero, así que la función recibe un límite.

## Prolog

### Búsqueda

```mermaid
flowchart LR
    subgraph problemas["Cada problema define P = (I, O, C)"]
        J["jarras.pl"]
        C["ciudades.pl"]
        P8["puzzle8.pl"]
        M["misioneros.pl"]
    end
    problemas -- "estado inicial,<br/>mover/3 y meta/1" --> B["busqueda.pl<br/>algoritmo de control"]
    B --> PR["primero en profundidad<br/>(backtracking)"]
    B --> AM["primero en amplitud<br/>(cola: menos pasos)"]
```

[`busqueda.pl`](prolog/busqueda/busqueda.pl) implementa una vez el algoritmo de control de la clase (un problema es *P = (I, O, C)*: estado inicial, operadores y condición) con las dos estrategias, y cada problema solo define sus operadores y su meta. Sirve para ver en la práctica la comparación de la clase:

| Problema | Primero en profundidad | Primero en amplitud |
|---|---|---|
| Jarras (dejar 2 litros en la de 4) | 8 pasos | **6 pasos** (mínimo) |
| Mapa de S a G | S-A-B-E-F-G (el primero que encuentra) | **S-D-E-F-G** (menos rutas) |
| Misioneros y caníbales | | **11 cruces** (mínimo) |

**El 8-puzzle de la diapositiva no tiene solución.** El caso pide pasar de `1 2 3 / 4 5 6 / 8 7 _` a `1 2 3 / 4 5 6 / 7 8 _`. En un tablero de 3×3, cada movimiento del hueco conserva la paridad de la cantidad de inversiones (pares de fichas en orden incorrecto), y esos dos tableros difieren en un intercambio (el 7 y el 8): uno tiene una inversión y el otro ninguna. [`puzzle8.pl`](prolog/busqueda/puzzle8.pl) lo detecta antes de buscar, en vez de recorrer los 181 440 estados alcanzables para llegar a la misma conclusión.

En las jarras se dejaron afuera los operadores 5 y 6 de la clase ("tirar cierta cantidad de agua"): sin marcas en las jarras no se sabe cuánto se tiró, así que no llevan a un estado conocido.

### Ejemplos de las clases

| Archivo | Consulta | Respuesta |
|---|---|---|
| `tio.pl` | `tio(X, diego).` | `ricardo` |
| `resolucion.pl` | `s(a).` | verdadero; el árbol SLD de `m(a)` tiene tres ramas de éxito (comentado en el archivo) |
| `amigos.pl` | `amigo(matias, X).` / `amiga(matias, X).` | `julia, carlos, diego` / `julia` |
| `ancestros.pl` | `ancestro(X, juan).` | `pedro, jorge, mario` |

## Pruebas

| | Qué se prueba | Versiones en CI |
|---|---|---|
| Haskell | [`test/Spec.hs`](haskell/test/Spec.hs): 81 comprobaciones de los ejercicios del TP5, incluidos los casos que tienen que fallar (lista vacía, división por cero, argumentos negativos). No usa ningún framework, así que corre con `runghc` solo | GHC 9.14.1 y 9.10.3, con `-Wall -Werror` |
| Prolog | [`tests/tests.pl`](prolog/tests/tests.pl): 23 pruebas con plunit (más 7 subpruebas) de los ejemplos de clase y de cada problema de búsqueda | SWI-Prolog 11.0.1 y 10.0.2 |

Además, la CI carga cada archivo `.pl` por separado tratando las advertencias como errores y ejecuta las demostraciones de este README (`mostrar/1` de las jarras y `mostrar/0` de los misioneros).

## Límites

- Las funciones del TP5 siguen la guía y son parciales: `fi`, `fa`, `cola` o `maxElement` fallan con la lista vacía, y las aritméticas rechazan los negativos con un error. Las pruebas comprueban esos errores.
- `tuplas` (2.27) recibe un límite porque los dos generadores de la consigna son infinitos.
- La búsqueda primero en amplitud guarda la frontera y todos los estados ya vistos, y encola con `append/3`: alcanza para estos problemas, pero no para espacios grandes. Por eso el 8-puzzle de la clase, que no tiene solución, se descarta por paridad antes de buscar.
- Las jarras no usan los operadores 5 y 6 de la clase (tirar una cantidad de agua sin medirla).

## Material de la cátedra

En [`docs/catedra/`](docs/catedra) están la guía del TP5 y las diapositivas de las clases del **Dr. Rubén A. Bernal** (Paradigmas de Programación, UTN FRRe, 2024): Cálculo lambda, Programación funcional y Haskell, Programación lógica (problemas y búsqueda) y Lógica de predicados. Son material del docente y se incluyen como referencia de los enunciados.

## Licencia

El código es [MIT](LICENSE). El material de `docs/catedra/` pertenece a la cátedra.
