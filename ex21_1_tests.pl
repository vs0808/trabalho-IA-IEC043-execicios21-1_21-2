% ex21_1_tests.pl
% Testes didaticos do exercicio 21.1.

:- consult('bk_family.pl').
:- consult('hypotheses_has_daughter.pl').

% Conjunto original da Figura 21.1.
ex21_1_original_pos([tom, bob]).
ex21_1_original_neg([pam, jim]).

% Variacoes sugeridas para observar os efeitos no resultado.
% Cada caso tem: nome, positivos, negativos, explicacao curta.
variant(original, [tom, bob], [pam, jim],
        'Original: exige distinguir pais com filhas mulheres de pais com filhos homens.').
variant(sem_negativo_pam, [tom, bob], [jim],
        'Remove pam dos negativos: parent_only passa a ser consistente, gerando regra mais geral.').
variant(com_negativo_pat_extra, [tom, bob], [pam, jim, pat],
        'Adiciona pat como negativo: nao muda a hipotese-alvo, pois pat so tem jim, que e masculino.').
variant(contraditorio_tom, [tom, bob], [pam, jim, tom],
        'Torna tom positivo e negativo ao mesmo tempo: nenhum sistema consistente deve aceitar.').
variant(positivo_pam_sem_pam_negativo, [tom, bob, pam], [jim],
        'Coloca pam como positivo: a regra correta passa a se aproximar de parent_only.').

candidate(hd_target, hd_target).
candidate(hd_parent_only, hd_parent_only).
candidate(hd_always, hd_always).
candidate(hd_memorized, hd_memorized).

covers(PredName, X) :-
    Goal =.. [PredName, X],
    call(Goal).

covers_all(_PredName, []).
covers_all(PredName, [X|Xs]) :-
    covers(PredName, X),
    covers_all(PredName, Xs).

covers_none(_PredName, []).
covers_none(PredName, [X|Xs]) :-
    \+ covers(PredName, X),
    covers_none(PredName, Xs).

status(PredName, Pos, Neg, completo_e_consistente) :-
    covers_all(PredName, Pos),
    covers_none(PredName, Neg),
    !.
status(PredName, Pos, _Neg, incompleto) :-
    \+ covers_all(PredName, Pos),
    !.
status(_PredName, _Pos, _Neg, inconsistente_cobre_negativo).

print_candidate_result(Pos, Neg, Label, PredName) :-
    status(PredName, Pos, Neg, Status),
    format('  ~w (~w): ~w~n', [Label, PredName, Status]).

run_variant(Name) :-
    variant(Name, Pos, Neg, Explanation),
    format('~n=== Variante: ~w ===~n', [Name]),
    format('~w~n', [Explanation]),
    format('Positivos: ~w~n', [Pos]),
    format('Negativos: ~w~n', [Neg]),
    forall(candidate(Label, PredName),
           print_candidate_result(Pos, Neg, Label, PredName)).

run_ex21_1 :-
    writeln('EXERCICIO 21.1 - Experimentos com has_daughter'),
    forall(variant(Name, _Pos, _Neg, _Explanation), run_variant(Name)).
