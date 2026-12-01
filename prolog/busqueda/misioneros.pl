% Three missionaries and three cannibals (one of the example problems of the class).
%
% Everyone must cross the river in a boat for at most two people. On either bank, if
% there are missionaries, there may not be more cannibals than missionaries.
%
% State: orilla(M, C, Bote) = missionaries and cannibals on the starting (left) bank
% and the side where the boat is.
%   I = orilla(3, 3, izquierda)     C = orilla(0, 0, derecha)
%
%   ?- mostrar.
%   11 crossings, the minimum, found breadth first.

:- module(misioneros, [mover/3, seguro/1, resolver/1, mostrar/0]).

:- use_module(busqueda).

% Who can travel in the boat: misioneros-canibales.
viaje(2, 0).
viaje(1, 0).
viaje(1, 1).
viaje(0, 1).
viaje(0, 2).

mover(orilla(M, C, izquierda), cruzan(DM, DC), orilla(M1, C1, derecha)) :-
    viaje(DM, DC),
    M1 is M - DM, C1 is C - DC,
    seguro(orilla(M1, C1, derecha)).
mover(orilla(M, C, derecha), vuelven(DM, DC), orilla(M1, C1, izquierda)) :-
    viaje(DM, DC),
    M1 is M + DM, C1 is C + DC,
    seguro(orilla(M1, C1, izquierda)).

% Valid counts, and nobody outnumbered on either bank.
seguro(orilla(M, C, _)) :-
    between(0, 3, M), between(0, 3, C),
    MD is 3 - M, CD is 3 - C,
    ( M =:= 0 ; M >= C ),
    ( MD =:= 0 ; MD >= CD ).

meta(orilla(0, 0, derecha)).

resolver(Pasos) :-
    primero_en_amplitud(mover, meta, orilla(3, 3, izquierda), Pasos).

mostrar :-
    resolver(Pasos),
    length(Pasos, N),
    format("~d cruces:~n", [N]),
    forall(member(Accion-Estado, Pasos), format("  ~w -> ~w~n", [Accion, Estado])).
