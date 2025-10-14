% База фактов о семье

% Предикаты: parent(Parent, Child), male(Person), female(Person)
% parent(X, Y) означает, что X - родитель Y

% Мужчины
male(jack).
male(mike).
male(oliver).
male(james).

% Женщины
female(eve).
female(amy).
female(liz).
female(sarah).

% Родители
parent(jack, amy).
parent(jack, mike).
parent(eve, amy).
parent(eve, mike).
parent(mike, oliver).
parent(amy, oliver).
parent(mike, sarah).
parent(amy, sarah).
parent(oliver, james).
parent(liz, james).
parent(oliver, liz).