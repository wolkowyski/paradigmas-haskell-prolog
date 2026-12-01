% Towers of Hanoi (one of the example problems of the class).
%
% Move N disks from one peg to another, one at a time, never putting a larger disk on a
% smaller one. Unlike the other problems there is no need to search: the recursive
% decomposition is the solution.
%   - move the N-1 smaller disks out of the way, to the auxiliary peg;
%   - move the largest disk to the destination;
%   - move the N-1 disks from the auxiliary peg onto it.
% So it takes 2^N - 1 moves, which is also the minimum.
%
%   ?- hanoi(3, izquierda, derecha, centro, Movs).
%   Movs = [izquierda-derecha, izquierda-centro, derecha-centro, ...] (7 moves)

:- module(hanoi, [hanoi/5, valido/4]).

hanoi(0, _, _, _, []) :- !.
hanoi(N, Origen, Destino, Auxiliar, Movimientos) :-
    N > 0,
    N1 is N - 1,
    hanoi(N1, Origen, Auxiliar, Destino, Antes),
    hanoi(N1, Auxiliar, Destino, Origen, Despues),
    append(Antes, [Origen-Destino | Despues], Movimientos).

%! valido(+N, +Origen, +Destino, +Movimientos)
%  Replays the moves on real pegs and checks the rules and the final position.
%  Used by the tests, so the answer is checked independently of how it was built.
valido(N, Origen, Destino, Movimientos) :-
    numlist(1, N, Discos),
    torres([Origen, Destino], Discos, Inicio),
    jugar(Movimientos, Inicio, Final),
    get_dict(Destino, Final, Discos),
    get_dict(Origen, Final, []).

torres(Nombres, Discos, Torres) :-
    Nombres = [Origen | _],
    dict_pairs(Vacias, torres, []),
    foldl(vaciar, [izquierda, centro, derecha | Nombres], Vacias, Torres0),
    put_dict(Origen, Torres0, Discos, Torres).

vaciar(Nombre, T0, T) :- put_dict(Nombre, T0, [], T).

jugar([], Torres, Torres).
jugar([De-A | Resto], Torres0, Torres) :-
    get_dict(De, Torres0, [Disco | Quedan]),
    get_dict(A, Torres0, Destino),
    ( Destino = [Arriba | _] -> Disco < Arriba ; true ),
    put_dict(De, Torres0, Quedan, Torres1),
    put_dict(A, Torres1, [Disco | Destino], Torres2),
    jugar(Resto, Torres2, Torres).
