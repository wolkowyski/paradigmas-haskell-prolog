% Class examples 2 and 3 (Logic programming, resolution and SLD trees).
%
% Example 2: does s(a) follow from the program?
%   s(a)                     hypothesis
%   q(Y), r(a, Y)            resolution with 1, {X := a}
%   p(Y), r(a, Y)            with 2
%   r(a, b)                  with 3, {Y := b}
%   empty clause             with 4: s(a) is true.
%
% Example 3 (SLD): query m(a), selection rule left to right, search rule top to bottom.
% The SLD tree has three success branches and four failures:
%
%   m(a)
%   |-- fact m(a)                                  success
%   |-- s(a), n(b)
%   |     |-- l(a), n(b)          -> n(b)          failure (there is no n(b))
%   |     `-- q(Y), r(a,Y), n(b)  -> ... -> n(b)   failure
%   `-- s(a), n(a)
%         |-- l(a), n(a)          -> n(a)          success
%         `-- q(Y), r(a,Y), n(a)  -> ... -> n(a)   success
%
% That is why findall(x, m(a), L) gives three solutions: Prolog walks the whole tree.

:- module(resolucion, [s/1, q/1, p/1, r/2, m/1, l/1, n/1]).

% Example 2 and the s/q/p/r part of example 3 (the same clauses).
s(X) :- l(X).
s(X) :- q(Y), r(X, Y).
q(X) :- p(X).
p(b).
r(a, b).

% Example 3.
m(a).
m(X) :- s(X), n(b).
m(X) :- s(X), n(X).
l(a).
l(c).
n(a).
