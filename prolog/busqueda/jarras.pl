% The water jugs problem from class.
%
% Two jugs of 4 and 3 litres, without marks. Leave 2 litres in the 4-litre jug.
% State: jarras(X, Y), X = litres in the 4-litre jug (0..4), Y = in the 3-litre jug (0..3).
%   I = jarras(0, 0)        C = jarras(2, _)   (the second jug does not matter)
%
%   ?- resolver_amplitud(Pasos).
%   ?- mostrar(amplitud).
%
% Operators 5 and 6 of the class ("pour away some water") are left out: without marks
% there is no way to know how much was poured, so they do not lead to a known state.

:- module(jarras, [mover/3, meta/1, resolver_profundidad/1, resolver_amplitud/1, mostrar/1]).

:- use_module(busqueda).

meta(jarras(2, _)).

% mover(Estado, Operador, Siguiente): the numbers are the rules of the class.
mover(jarras(X, Y), r1_llenar_jarra_1, jarras(4, Y)) :- X < 4.
mover(jarras(X, Y), r2_llenar_jarra_2, jarras(X, 3)) :- Y < 3.
mover(jarras(X, Y), r3_vaciar_jarra_1, jarras(0, Y)) :- X > 0.
mover(jarras(X, Y), r4_vaciar_jarra_2, jarras(X, 0)) :- Y > 0.
mover(jarras(X, Y), r7_volcar_1_en_2, jarras(0, Z)) :- X > 0, Z is X + Y, Z =< 3.
mover(jarras(X, Y), r8_volcar_2_en_1, jarras(Z, 0)) :- Y > 0, Z is X + Y, Z =< 4.
mover(jarras(X, Y), r9_volcar_1_en_2_hasta_llenarla, jarras(Z, 3)) :-
    Y < 3, X + Y > 3, Z is X - (3 - Y).
mover(jarras(X, Y), r10_volcar_2_en_1_hasta_llenarla, jarras(4, Z)) :-
    X < 4, X + Y > 4, Z is Y - (4 - X).

resolver_profundidad(Pasos) :-
    primero_en_profundidad(mover, meta, jarras(0, 0), Pasos).

resolver_amplitud(Pasos) :-
    primero_en_amplitud(mover, meta, jarras(0, 0), Pasos).

mostrar(Estrategia) :-
    (   Estrategia == amplitud -> resolver_amplitud(Pasos) ; resolver_profundidad(Pasos) ),
    length(Pasos, N),
    format("Solución primero en ~w (~d pasos):~n", [Estrategia, N]),
    format("  inicio: ~w~n", [jarras(0, 0)]),
    forall(member(Accion-Estado, Pasos), format("  ~w -> ~w~n", [Accion, Estado])).
