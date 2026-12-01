% The 8-puzzle ("Búsqueda: encontrar la solución al siguiente caso").
%
% A state is the board read row by row, with 0 for the empty square:
%
%   1 2 3
%   4 5 6     ->  [1,2,3,4,5,6,8,7,0]
%   8 7 _
%
% The case of the class asks to reach 1 2 3 / 4 5 6 / 7 8 _ from that board, and it
% has NO solution. Every move of the empty square keeps the parity of the number of
% inversions (pairs of tiles in the wrong order, ignoring the blank) on a 3x3 board,
% and the two boards differ by one swap (8 and 7), so their parities differ.
% resolver/3 checks that first and answers without exploring the 181 440 reachable
% states; a breadth-first search would end up proving the same thing the slow way.
%
%   ?- resolver([1,2,3,4,5,6,8,7,0], [1,2,3,4,5,6,7,8,0], R).
%   R = sin_solucion(...).
%   ?- resolver([1,2,3,4,0,6,7,5,8], [1,2,3,4,5,6,7,8,0], R).
%   R = solucion([mover_blanco(abajo)-..., mover_blanco(derecha)-...]).

:- module(puzzle8, [mover/3, resoluble/2, inversiones/2, resolver/3, caso_de_la_clase/2]).

:- use_module(busqueda).

caso_de_la_clase([1,2,3,4,5,6,8,7,0], [1,2,3,4,5,6,7,8,0]).

% mover(Tablero, mover_blanco(Direccion), Siguiente)
mover(Tablero, mover_blanco(Direccion), Siguiente) :-
    nth0(Blanco, Tablero, 0),
    destino(Blanco, Direccion, Otro),
    nth0(Otro, Tablero, Ficha),
    intercambiar(Tablero, Blanco, Otro, Ficha, Siguiente).

destino(I, arriba, J) :- I >= 3, J is I - 3.
destino(I, abajo, J) :- I =< 5, J is I + 3.
destino(I, izquierda, J) :- I mod 3 > 0, J is I - 1.
destino(I, derecha, J) :- I mod 3 < 2, J is I + 1.

intercambiar(Tablero, Blanco, Otro, Ficha, Siguiente) :-
    findall(V, (nth0(K, Tablero, T), valor(K, T, Blanco, Otro, Ficha, V)), Siguiente).

valor(Blanco, _, Blanco, _, Ficha, Ficha) :- !.
valor(Otro, _, _, Otro, _, 0) :- !.
valor(_, T, _, _, _, T).

%! inversiones(+Tablero, -N)
%  Pairs of tiles (not the blank) where a larger one comes before a smaller one.
inversiones(Tablero, N) :-
    exclude(==(0), Tablero, Fichas),
    aggregate_all(count, (append(_, [A | Resto], Fichas), member(B, Resto), A > B), N).

resoluble(Inicio, Meta) :-
    inversiones(Inicio, I),
    inversiones(Meta, M),
    I mod 2 =:= M mod 2.

resolver(Inicio, Meta, Resultado) :-
    (   resoluble(Inicio, Meta)
    ->  primero_en_amplitud(mover, ==(Meta), Inicio, Pasos),
        Resultado = solucion(Pasos)
    ;   inversiones(Inicio, I),
        inversiones(Meta, M),
        Resultado = sin_solucion(inversiones(inicio, I), inversiones(meta, M))
    ).
