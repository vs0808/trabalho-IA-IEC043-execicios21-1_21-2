% hypotheses_predecessor.pl
% Hipoteses candidatas para o exercicio 21.2.

% Hipotese-alvo conceitual do predecessor:
% predecessor(A,B) :- parent(A,B).
% predecessor(A,B) :- parent(A,C), predecessor(C,B).

hyp_predecessor_target(A, B) :-
    bk_parent(A, B).

hyp_predecessor_target(A, B) :-
    bk_parent(A, C),
    hyp_predecessor_target(C, B).

% Versao com atom/1, correspondente ao truque apresentado no texto.
hyp_predecessor_with_atom(A, B) :-
    bk_atom(A),
    bk_parent(A, B).

hyp_predecessor_with_atom(A, B) :-
    bk_atom(A),
    bk_parent(A, C),
    bk_atom(C),
    hyp_predecessor_with_atom(C, B).

% Hipotese incompleta: so reconhece relacao direta de pai/mae.
hyp_parent_only(A, B) :-
    bk_parent(A, B).
