% "Manos a la obra 1": who are Matias's (female) friends?
%
%   ?- amigo(matias, X).          all his friends
%   X = julia ; X = carlos ; X = diego.
%
%   ?- amiga(matias, X).          only the female ones
%   X = julia.
%
% Paula is a girl but Matias does not like her, so the first rule fails for her.

:- module(amigos, [amigo/2, amiga/2, chica/1, gusta/2]).

amigo(matias, X) :- chica(X), gusta(matias, X).
amigo(matias, X) :- gusta(X, futbol).
amigo(matias, X) :- gusta(X, rock).

chica(paula).
chica(julia).

gusta(carlos, futbol).
gusta(diego, rock).
gusta(matias, julia).

% The question asks for female friends: friends who are also girls.
amiga(Y, X) :- amigo(Y, X), chica(X).
