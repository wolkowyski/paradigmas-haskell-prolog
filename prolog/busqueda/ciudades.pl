% "Métodos de búsqueda": find a road from city S to city G.
%
%       A ---- B ---- C
%      /|      |
%     S |      |
%      \|      |
%       D ---- E ---- F ---- G
%
% The class lists four possible roads (S-A-B-E-F-G, S-D-A-B-E-F-G, S-D-E-F-G,
% S-A-D-E-F-G) and compares the two strategies on this map:
%
%   ?- camino(profundidad, P).   P = [s, a, b, e, f, g]   the first one it meets
%   ?- camino(amplitud, P).      P = [s, d, e, f, g]      the one with fewest roads
%
% Depth first explores A, then B, then C (a dead end), backtracks to B and continues;
% breadth first looks at every city one road away, then two, and so on.

:- module(ciudades, [vecino/3, camino/2, caminos_posibles/1]).

:- use_module(busqueda).

% Roads in both directions; the order of the facts is the order in which they are tried.
ruta(s, a).
ruta(s, d).
ruta(a, b).
ruta(a, d).
ruta(b, c).
ruta(b, e).
ruta(d, e).
ruta(e, f).
ruta(f, g).

vecino(X, ir_a(Y), Y) :- ruta(X, Y).
vecino(X, ir_a(Y), Y) :- ruta(Y, X).

destino(g).

camino(Estrategia, [s | Ciudades]) :-
    (   Estrategia == amplitud
    ->  primero_en_amplitud(vecino, destino, s, Pasos)
    ;   primero_en_profundidad(vecino, destino, s, Pasos)
    ),
    findall(C, member(_-C, Pasos), Ciudades).

% Every road from S to G that does not repeat a city (the whole search tree).
caminos_posibles(Caminos) :-
    findall([s | Resto], sin_repetir(s, [s], Resto), Caminos).

sin_repetir(g, _, []) :- !.
sin_repetir(X, Vistos, [Y | Resto]) :-
    vecino(X, _, Y),
    \+ memberchk(Y, Vistos),
    sin_repetir(Y, [Y | Vistos], Resto).
