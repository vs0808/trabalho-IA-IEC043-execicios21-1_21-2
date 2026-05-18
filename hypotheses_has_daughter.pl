% hypotheses_has_daughter.pl
% Hipoteses candidatas para o exercicio 21.1.

% Hipotese-alvo esperada pelo livro.
hd_target(X) :-
    bk_parent(X, Y),
    bk_female(Y).

% Hipotese excessivamente geral: qualquer pessoa que tenha filho/filha.
hd_parent_only(X) :-
    bk_parent(X, _Y).

% Hipotese ainda mais geral: todo mundo tem filha.
hd_always(_X).

% Hipotese muito especifica, apenas para Tom e Bob.
hd_memorized(tom).
hd_memorized(bob).
