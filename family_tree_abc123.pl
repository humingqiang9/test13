% База фактов о семье

% Предикаты: parent(Parent, Child), male(Person), female(Person)

% Мужчины
male(john).
male(mike).
male(david).
male(peter).

% Женщины
female(eve).
female(jane).
female(lisa).
female(susan).

% Родительские отношения
parent(john, mike).
parent(john, lisa).
parent(eve, mike).
parent(eve, lisa).
parent(mike, david).
parent(mike, susan).
parent(jane, david).
parent(jane, susan).
parent(david, peter).