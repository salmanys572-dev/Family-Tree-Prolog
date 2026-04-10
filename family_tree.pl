% =====================================
% FAMILY TREE PROGRAM
% =====================================

% -------- FACTS --------

% Gender
male(john).
male(paul).
male(mike).
male(david).

female(mary).
female(linda).
female(susan).
female(anna).

% Parent relationships
parent(john, mary).
parent(john, paul).

parent(mary, susan).
parent(mary, mike).

parent(paul, anna).
parent(paul, david).

parent(linda, john).  % extended generation

% -------- BASIC RELATIONSHIPS --------

% Mother
mother(X, Y) :-
    parent(X, Y),
    female(X).

% Father
father(X, Y) :-
    parent(X, Y),
    male(X).

% Child
child(X, Y) :-
    parent(Y, X).

% -------- DERIVED RELATIONSHIPS --------

% Grandparent
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Sibling
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% Cousin
cousin(X, Y) :-
    parent(A, X),
    parent(B, Y),
    sibling(A, B).

% -------- RECURSIVE LOGIC --------

% Descendant (Ancestor → Descendant)
descendant(X, Y) :-
    parent(X, Y).

descendant(X, Y) :-
    parent(X, Z),
    descendant(Z, Y).

% Ancestor (reverse relation)
ancestor(X, Y) :-
    parent(X, Y).

ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).