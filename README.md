# Exercicios 21.1 e 21.2 - ILP / MINIHYPER

Este projeto contem uma resolucao modular e didatica dos exercicios 21.1 e 21.2 do capitulo sobre Inductive Logic Programming.

## Arquivos

- `bk_family.pl`: fatos de parentesco, genero e conhecimento de fundo para `has_daughter`.
- `hypotheses_has_daughter.pl`: hipoteses candidatas para o exercicio 21.1.
- `ex21_1_tests.pl`: experimentos com diferentes conjuntos de exemplos positivos e negativos.
- `bk_predecessor.pl`: fatos de parentesco para o problema `predecessor`.
- `hypotheses_predecessor.pl`: hipoteses candidatas para o exercicio 21.2.
- `ex21_2_tests.pl`: testes da hipotese recursiva de predecessor e contagem dos passos de refinamento.
- `run_all.pl`: carrega tudo e executa todos os testes.

## Como executar com SWI-Prolog

Instale o SWI-Prolog e, dentro desta pasta, rode:

```bash
swipl -q -s run_all.pl -g run_all -t halt
```

Ou interativamente:

```bash
swipl
?- consult('run_all.pl').
?- run_all.
```

## Resultado esperado

No exercicio 21.1, a hipotese `hd_target` deve ser completa e consistente no conjunto original.
Quando o negativo `pam` e removido, a hipotese `hd_parent_only` tambem se torna consistente, mostrando que exemplos negativos fracos permitem regras excessivamente gerais.

No exercicio 21.2, a hipotese recursiva `hyp_predecessor_target` deve ser completa e consistente.
A hipotese `hyp_parent_only` deve ser incompleta, pois so cobre parentesco direto, nao ancestralidade.

A contagem manual dos refinamentos, no modelo do MINIHYPER, e:

- Clausula base: 3 passos.
- Clausula recursiva: 5 passos.
- Total: 8 passos.
