% ex21_2_tests.pl
% Testes e contagem de refinamentos do exercicio 21.2.

:- consult('bk_predecessor.pl').
:- consult('hypotheses_predecessor.pl').

ex21_2_pos([
    predecessor(pam,bob),
    predecessor(pam,jim),
    predecessor(tom,ann),
    predecessor(tom,jim),
    predecessor(tom,liz)
]).

ex21_2_neg([
    predecessor(liz,bob),
    predecessor(pat,bob),
    predecessor(pam,liz),
    predecessor(liz,jim),
    predecessor(liz,liz)
]).

pred_candidate(target_recursivo, hyp_predecessor_target).
pred_candidate(com_atom, hyp_predecessor_with_atom).
pred_candidate(apenas_parent_direto, hyp_parent_only).

pred_covers(PredName, predecessor(A, B)) :-
    Goal =.. [PredName, A, B],
    call(Goal).

pred_covers_all(_PredName, []).
pred_covers_all(PredName, [E|Es]) :-
    pred_covers(PredName, E),
    pred_covers_all(PredName, Es).

pred_covers_none(_PredName, []).
pred_covers_none(PredName, [E|Es]) :-
    \+ pred_covers(PredName, E),
    pred_covers_none(PredName, Es).

pred_status(PredName, Pos, Neg, completo_e_consistente) :-
    pred_covers_all(PredName, Pos),
    pred_covers_none(PredName, Neg),
    !.
pred_status(PredName, Pos, _Neg, incompleto) :-
    \+ pred_covers_all(PredName, Pos),
    !.
pred_status(_PredName, _Pos, _Neg, inconsistente_cobre_negativo).

print_pred_candidate(Label, PredName) :-
    ex21_2_pos(Pos),
    ex21_2_neg(Neg),
    pred_status(PredName, Pos, Neg, Status),
    format('  ~w (~w): ~w~n', [Label, PredName, Status]).

print_refinement_count :-
    writeln('Contagem manual de refinamentos, usando o operador do MINIHYPER:'),
    writeln('  Clausula base:'),
    writeln('    predecessor(D,E)  ->  predecessor(D,E) :- parent(D,E).'),
    writeln('    1. adicionar parent(U,V)'),
    writeln('    2. unificar U com D'),
    writeln('    3. unificar V com E'),
    writeln('    Total da clausula base: 3 passos.'),
    writeln('  Clausula recursiva:'),
    writeln('    predecessor(A,B)  ->  predecessor(A,B) :- parent(A,C), predecessor(C,B).'),
    writeln('    1. adicionar parent(U,V)'),
    writeln('    2. unificar U com A'),
    writeln('    3. adicionar predecessor(P,Q)'),
    writeln('    4. unificar P com V, formando C'),
    writeln('    5. unificar Q com B'),
    writeln('    Total da clausula recursiva: 5 passos.'),
    writeln('  Total geral: 3 + 5 = 8 passos de refinamento.').

run_ex21_2 :-
    writeln('EXERCICIO 21.2 - Predecessor'),
    print_refinement_count,
    writeln(''),
    writeln('Teste das hipoteses contra exemplos positivos e negativos:'),
    forall(pred_candidate(Label, PredName), print_pred_candidate(Label, PredName)).
