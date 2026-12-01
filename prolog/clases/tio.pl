% Class example 1 (Logic programming, resolution): who is Diego's uncle?
%
%   ?- tio(X, diego).
%   X = ricardo.
%
% Resolution, as done in class:
%   goal       not tio(W, diego)
%   with 3     not padre(Z, diego), not hermano(W, Z)   {Y := diego, X := W}
%   with 1     not hermano(W, jorge)                    {Z := jorge}
%   with 2     empty clause                             {W := ricardo}

:- module(tio, [tio/2, padre/2, hermano/2]).

padre(jorge, diego).
hermano(ricardo, jorge).

tio(X, Y) :- padre(Z, Y), hermano(X, Z).
