% run_all.pl
% Arquivo principal para executar todos os testes.

:- consult('ex21_1_tests.pl').
:- consult('ex21_2_tests.pl').

run_all :-
    run_ex21_1,
    nl,
    run_ex21_2.
