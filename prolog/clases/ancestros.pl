% "Manos a la obra 2": who are Juan's ancestors?
%
%   ?- ancestro(X, juan).
%   X = pedro ; X = jorge ; X = mario.
%
% The recursive rule climbs one generation at a time: the father of Juan, then the
% ancestors of that father. The base case (a father is an ancestor) is written first,
% so the closest ancestors come out first.

:- module(ancestros, [ancestro/2, padre/2]).

padre(mario, jorge).
padre(jorge, emilio).
padre(jorge, pedro).
padre(pedro, juan).

ancestro(X, Y) :- padre(X, Y).
ancestro(X, Y) :- padre(Z, Y), ancestro(X, Z).
