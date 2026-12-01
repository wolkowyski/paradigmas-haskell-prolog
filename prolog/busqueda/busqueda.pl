% The control algorithm from the class "Programación Lógica: Introducción", written once
% and reused by every problem in this folder.
%
% A problem is P = (I, O, C): an initial state I, operators O and a goal condition C.
% Each problem file defines
%   - an operator predicate   Mover(Estado, Accion, Siguiente)
%   - a goal predicate        Meta(Estado)
% and calls one of the two strategies seen in class:
%
%   primero_en_profundidad/4  depth first with backtracking. Needs little memory but the
%                             first solution it finds may not be the shortest one.
%   primero_en_amplitud/4     breadth first. Tries every alternative of one level before
%                             going deeper, so it finds the solution with fewest steps.
%
% Both satisfy the two requirements of a control algorithm: they cause movement without
% returning to a state already seen (no cycles), and they are systematic.
%
% The solution is a list of Accion-Estado pairs, from the first move to the goal.

:- module(busqueda, [primero_en_profundidad/4, primero_en_amplitud/4, estados/3]).

:- use_module(library(assoc)).
:- use_module(library(lists)).

:- meta_predicate
    primero_en_profundidad(3, 1, +, -),
    primero_en_amplitud(3, 1, +, -).

%! primero_en_profundidad(:Mover, :Meta, +Inicio, -Pasos) is semidet.
primero_en_profundidad(Mover, Meta, Inicio, Pasos) :-
    profundidad(Mover, Meta, Inicio, [Inicio], Pasos).

profundidad(_, Meta, Estado, _, []) :-
    call(Meta, Estado), !.
profundidad(Mover, Meta, Estado, Visitados, [Accion-Siguiente | Pasos]) :-
    call(Mover, Estado, Accion, Siguiente),
    \+ memberchk(Siguiente, Visitados),          % do not go back to a state on this path
    profundidad(Mover, Meta, Siguiente, [Siguiente | Visitados], Pasos).

%! primero_en_amplitud(:Mover, :Meta, +Inicio, -Pasos) is semidet.
%  Fails if the goal cannot be reached (the whole space was explored).
primero_en_amplitud(Mover, Meta, Inicio, Pasos) :-
    list_to_assoc([Inicio-true], Vistos),
    amplitud([Inicio-[]], Mover, Meta, Vistos, PasosAlReves),
    reverse(PasosAlReves, Pasos).

% The queue holds each frontier state with the path that reached it (reversed).
amplitud([Estado-Camino | _], _, Meta, _, Camino) :-
    call(Meta, Estado), !.
amplitud([Estado-Camino | Cola], Mover, Meta, Vistos, Solucion) :-
    findall(Accion-Siguiente, call(Mover, Estado, Accion, Siguiente), Hijos),
    nuevos(Hijos, Camino, Vistos, Vistos1, Nuevos),
    append(Cola, Nuevos, Cola1),
    amplitud(Cola1, Mover, Meta, Vistos1, Solucion).

% Keeps the children not seen before (also among themselves) and marks them as seen.
nuevos([], _, Vistos, Vistos, []).
nuevos([Accion-Siguiente | Hijos], Camino, Vistos0, Vistos, Nuevos) :-
    (   get_assoc(Siguiente, Vistos0, _)
    ->  nuevos(Hijos, Camino, Vistos0, Vistos, Nuevos)
    ;   put_assoc(Siguiente, Vistos0, true, Vistos1),
        Nuevos = [Siguiente-[Accion-Siguiente | Camino] | Resto],
        nuevos(Hijos, Camino, Vistos1, Vistos, Resto)
    ).

%! estados(+Inicio, +Pasos, -Estados) is det.
%  The sequence of states of a solution, starting with the initial one.
estados(Inicio, Pasos, [Inicio | Estados]) :-
    findall(E, member(_-E, Pasos), Estados).
