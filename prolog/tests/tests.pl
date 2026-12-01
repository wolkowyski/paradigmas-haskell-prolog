% Tests for the logic programming examples (plunit, included in SWI-Prolog).
%
%   swipl -g run_tests -t halt prolog/tests/tests.pl

:- use_module(library(plunit)).
:- use_module('../clases/tio').
:- use_module('../clases/resolucion').
:- use_module('../clases/amigos').
:- use_module('../clases/ancestros', [ancestro/2]).
:- use_module('../busqueda/busqueda').
:- use_module('../busqueda/jarras', []).
:- use_module('../busqueda/ciudades', []).
:- use_module('../busqueda/puzzle8', []).
:- use_module('../busqueda/misioneros', []).
:- use_module('../busqueda/hanoi').

:- begin_tests(clases).

test(tio_de_diego, all(X == [ricardo])) :-
    tio(X, diego).

test(resolucion_s_de_a, nondet) :-
    resolucion:s(a).

test(resolucion_s_de_b, fail) :-
    resolucion:s(b).

test(arbol_sld_tiene_tres_exitos) :-
    findall(x, resolucion:m(a), Exitos),
    length(Exitos, 3).

test(amigos_de_matias, all(X == [julia, carlos, diego])) :-
    amigo(matias, X).

test(amigas_de_matias, all(X == [julia])) :-
    amiga(matias, X).

test(ancestros_de_juan, all(X == [pedro, jorge, mario])) :-
    ancestro(X, juan).

test(emilio_no_es_ancestro_de_juan, fail) :-
    ancestro(emilio, juan).

:- end_tests(clases).

:- begin_tests(jarras).

test(amplitud_encuentra_la_solucion_mas_corta) :-
    jarras:resolver_amplitud(Pasos),
    length(Pasos, 6),
    last(Pasos, _-jarras(2, _)).

test(profundidad_tambien_llega_aunque_no_sea_la_mas_corta, nondet) :-
    jarras:resolver_profundidad(Pasos),
    last(Pasos, _-jarras(2, _)),
    length(Pasos, N),
    N >= 6.

test(cada_paso_es_un_operador_valido) :-
    jarras:resolver_amplitud(Pasos),
    estados(jarras(0, 0), Pasos, Estados),
    forall(nextto(A, B, Estados), jarras:mover(A, _, B)).

test(los_trasvases_conservan_el_agua) :-
    forall(( between(0, 4, X), between(0, 3, Y),
             jarras:mover(jarras(X, Y), Op, jarras(X1, Y1)),
             sub_atom(Op, _, _, _, volcar) ),
           X + Y =:= X1 + Y1).

:- end_tests(jarras).

:- begin_tests(ciudades).

test(profundidad_toma_el_primer_camino, nondet) :-
    ciudades:camino(profundidad, [s, a, b, e, f, g]).

test(amplitud_toma_el_camino_con_menos_rutas) :-
    ciudades:camino(amplitud, [s, d, e, f, g]).

test(los_cuatro_caminos_de_la_clase_existen) :-
    ciudades:caminos_posibles(Caminos),
    forall(member(C, [[s, a, b, e, f, g], [s, d, a, b, e, f, g], [s, d, e, f, g], [s, a, d, e, f, g]]),
           memberchk(C, Caminos)).

:- end_tests(ciudades).

:- begin_tests(puzzle8).

test(el_caso_de_la_clase_no_tiene_solucion) :-
    puzzle8:caso_de_la_clase(Inicio, Meta),
    \+ puzzle8:resoluble(Inicio, Meta),
    puzzle8:resolver(Inicio, Meta, sin_solucion(_, _)).

test(un_caso_resoluble_en_dos_movimientos) :-
    puzzle8:resolver([1,2,3,4,0,6,7,5,8], [1,2,3,4,5,6,7,8,0], solucion(Pasos)),
    length(Pasos, 2).

test(un_caso_mas_largo_es_minimo) :-
    puzzle8:resolver([0,1,3,4,2,5,7,8,6], [1,2,3,4,5,6,7,8,0], solucion(Pasos)),
    length(Pasos, 4),
    last(Pasos, _-[1,2,3,4,5,6,7,8,0]).

test(los_movimientos_conservan_la_paridad) :-
    forall(puzzle8:mover([2,8,3,1,6,4,7,0,5], _, Siguiente),
           ( puzzle8:inversiones([2,8,3,1,6,4,7,0,5], A),
             puzzle8:inversiones(Siguiente, B),
             A mod 2 =:= B mod 2 )).

:- end_tests(puzzle8).

:- begin_tests(misioneros).

test(once_cruces) :-
    misioneros:resolver(Pasos),
    length(Pasos, 11).

test(nadie_queda_en_minoria) :-
    misioneros:resolver(Pasos),
    forall(member(_-Estado, Pasos), misioneros:seguro(Estado)).

:- end_tests(misioneros).

:- begin_tests(hanoi).

test(tres_discos_siete_movimientos) :-
    hanoi(3, izquierda, derecha, centro, Movs),
    length(Movs, 7),
    valido(3, izquierda, derecha, Movs).

test(dos_a_la_n_menos_uno, forall(between(1, 8, N))) :-
    hanoi(N, izquierda, derecha, centro, Movs),
    length(Movs, L),
    L =:= 2 ** N - 1,
    valido(N, izquierda, derecha, Movs).

:- end_tests(hanoi).
