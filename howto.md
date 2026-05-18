# HOWTO resumido essencial — Exercícios 21.1 e 21.2 em Prolog
Este resumo preserva o essencial do tutorial completo.
Use-o para entender a estrutura do projeto, executar testes gerais e fazer testes individuais.
O projeto trabalha com Inductive Logic Programming, ou ILP.
ILP significa Programação Lógica Indutiva.
A ideia é aprender regras lógicas a partir de exemplos positivos, exemplos negativos e conhecimento de fundo.
O exercício 21.1 trabalha com `has_daughter(X)`.
O exercício 21.2 trabalha com `predecessor(X,Y)`.
A solução foi modularizada para separar dados, hipóteses e testes.

---
## 1. Prolog em poucas linhas
Prolog usa fatos e regras.
Um fato declara algo verdadeiro.
Exemplo: `parent(tom,liz).`
Isso significa que Tom é pai/mãe de Liz.
Uma regra declara uma conclusão a partir de condições.
Exemplo:
```prolog
has_daughter(X) :-
    parent(X,Y),
    female(Y).
```
Essa regra significa que X tem filha se X é pai/mãe de Y e Y é mulher.
A vírgula significa E lógico.
Variáveis começam com letra maiúscula, como `X`, `Y` e `Quem`.
Átomos começam com letra minúscula, como `tom`, `bob`, `pam` e `liz`.
Uma consulta é uma pergunta ao Prolog.
Exemplo: `?- has_daughter(tom).`
`true` significa que a consulta foi provada.
`false` significa que a consulta não foi provada.

---
## 2. Estrutura do projeto
A pasta do projeto possui esta organização:
```text
ilp_exercicios_21/
|-- bk_family.pl
|-- hypotheses_has_daughter.pl
|-- ex21_1_tests.pl
|-- bk_predecessor.pl
|-- hypotheses_predecessor.pl
|-- ex21_2_tests.pl
|-- run_all.pl
|-- howto_atualizado.md
```
Os arquivos `bk_` guardam o conhecimento de fundo.
Os arquivos `hypotheses_` guardam hipóteses candidatas.
Os arquivos `tests` guardam exemplos, avaliações e comandos de teste.
O arquivo `run_all.pl` executa todos os testes de uma vez.

---
## 3. Função dos arquivos
`bk_family.pl` contém os fatos familiares do exercício 21.1.
Exemplos: `bk_parent(tom,liz).`, `bk_female(liz).`, `bk_male(bob).`.
Ele fornece os dados usados para avaliar `has_daughter`.
Ele não executa testes sozinho.
`hypotheses_has_daughter.pl` contém hipóteses para `has_daughter`.
A hipótese correta é `hd_target(X) :- bk_parent(X,Y), bk_female(Y).`.
`hd_parent_only` é uma hipótese geral demais, pois basta ter filho ou filha.
`hd_always` é uma hipótese ruim, pois aceita qualquer pessoa.
`hd_memorized` apenas memoriza Tom e Bob.
`ex21_1_tests.pl` contém os testes do exercício 21.1.
Ele define variações de exemplos positivos e negativos.
Ele permite rodar `run_ex21_1` e `run_variant(Nome)`.
`bk_predecessor.pl` contém os fatos familiares do exercício 21.2.
Exemplos: `bk_parent(pam,bob).`, `bk_parent(bob,pat).`, `bk_parent(pat,jim).`.
Esses fatos permitem a cadeia Pam -> Bob -> Pat -> Jim.
`hypotheses_predecessor.pl` contém hipóteses para `predecessor`.
A hipótese principal possui uma cláusula direta e outra recursiva.
`hyp_parent_only` só reconhece parentesco direto.
`ex21_2_tests.pl` contém os testes do exercício 21.2.
Ele define exemplos positivos, negativos, status e contagem de refinamentos.
Ele permite rodar `run_ex21_2` e `print_refinement_count`.
`run_all.pl` carrega os dois exercícios e executa tudo com `run_all`.

---
## 4. Instalação e execução geral
É necessário instalar o SWI-Prolog.
No Ubuntu/Debian, use: `sudo apt install swi-prolog`.
No macOS com Homebrew, use: `brew install swi-prolog`.
No Windows, instale pelo site oficial do SWI-Prolog.
Depois de instalar, entre na pasta do projeto.
Comando: `cd ilp_exercicios_21`.
Para executar tudo de uma vez, use:
```bash
swipl -q -s run_all.pl -g run_all -t halt
```
Esse comando carrega `run_all.pl`, executa `run_all` e encerra o Prolog.
Ele deve mostrar os resultados do exercício 21.1 e depois os do 21.2.
Esse é o teste geral recomendado para verificar se tudo está funcionando.

---
## 5. Execução interativa
Para abrir o Prolog manualmente, use: `swipl`.
Dentro do Prolog, carregue um arquivo com `consult`.
Exemplo: `?- consult('ex21_1_tests.pl').`
Também é possível usar a forma curta: `?- [ex21_1_tests].`
Para recarregar arquivos após editar, use: `?- make.`
Para sair, use: `?- halt.`
Quando uma consulta com variável mostra uma resposta, pressione `;` para pedir a próxima.
Pressione Enter para parar de buscar novas respostas.

---
## 6. Exercício 21.1 — objetivo
O exercício 21.1 pede experimentar modificações nos exemplos de `has_daughter`.
A pergunta central é: como os exemplos positivos e negativos afetam a hipótese final?
A hipótese esperada é:
```prolog
has_daughter(X) :-
    parent(X,Y),
    female(Y).
```
No conjunto original, Tom e Bob são positivos.
Pam e Jim são negativos.
Tom é positivo porque tem Liz como filha.
Bob é positivo porque tem Ann e Pat como filhas.
Pam é negativa porque só tem Bob, que é homem.
Jim é negativo porque não tem filhos registrados.
O exercício mostra que exemplos negativos bem escolhidos evitam hipóteses gerais demais.
Também mostra que dados contraditórios impedem uma hipótese consistente.

---
## 7. Hipóteses do 21.1
`hd_target` é a hipótese correta.
Ela exige que X tenha um filho/filha Y e que Y seja mulher.
`hd_parent_only` é geral demais.
Ela aceita qualquer pessoa que tenha algum filho, mesmo se for homem.
`hd_always` é ainda pior.
Ela aceita qualquer pessoa, inclusive exemplos negativos.
`hd_memorized` apenas decora Tom e Bob.
Ela pode passar no conjunto original, mas não aprende a regra real.
Uma hipótese é completa quando cobre todos os positivos.
Uma hipótese é consistente quando não cobre negativos.
Uma hipótese é incompleta quando deixa de cobrir algum positivo.
Uma hipótese é inconsistente quando cobre algum negativo.

---
## 8. Variantes do 21.1
`original`: positivos `[tom,bob]`, negativos `[pam,jim]`.
Resultado esperado: `hd_target` é completo e consistente.
Resultado esperado: `hd_parent_only` é inconsistente porque cobre Pam.
`sem_negativo_pam`: remove Pam dos negativos.
Resultado esperado: `hd_parent_only` passa a parecer correta.
Conclusão: Pam era um exemplo negativo essencial.
`com_negativo_pat_extra`: adiciona Pat como negativo.
Resultado esperado: reforça que é preciso verificar `female(Y)`.
`contraditorio_tom`: Tom aparece como positivo e negativo.
Resultado esperado: o conjunto fica incoerente.
`positivo_pam_sem_pam_negativo`: Pam vira positivo.
Resultado esperado: `hd_target` fica incompleta.
Resultado esperado: `hd_parent_only` passa.
Conclusão: um positivo conceitualmente errado pode gerar regra ruim.

---
## 9. Rodando o 21.1
Carregue os testes:
```prolog
?- consult('ex21_1_tests.pl').
```
Rode todas as variantes:
```prolog
?- run_ex21_1.
```
Rode só a variante original:
```prolog
?- run_variant(original).
```
Rode a variante sem Pam negativo:
```prolog
?- run_variant(sem_negativo_pam).
```
Rode a variante com Pam como positivo:
```prolog
?- run_variant(positivo_pam_sem_pam_negativo).
```
Os status principais são `completo_e_consistente`, `incompleto` e `inconsistente_cobre_negativo`.

---
## 10. Testes individuais do 21.1
Teste a hipótese correta com Tom:
```prolog
?- hd_target(tom).
```
Resultado esperado: `true`.
Teste a hipótese correta com Bob:
```prolog
?- hd_target(bob).
```
Resultado esperado: `true`.
Teste a hipótese correta com Pam:
```prolog
?- hd_target(pam).
```
Resultado esperado: `false`.
Teste a hipótese correta com Jim:
```prolog
?- hd_target(jim).
```
Resultado esperado: `false`.
Teste a hipótese geral demais:
```prolog
?- hd_parent_only(pam).
```
Resultado esperado: `true`.
Esse resultado mostra o erro de `hd_parent_only`.
Ela aceita Pam porque Pam tem Bob, mas Bob é homem.
Teste a hipótese sempre verdadeira:
```prolog
?- hd_always(jim).
```
Resultado esperado: `true`.
Isso mostra que `hd_always` cobre negativos.
Teste a hipótese memorizada:
```prolog
?- hd_memorized(tom).
?- hd_memorized(pam).
```
Resultados esperados: Tom `true`, Pam `false`.

---
## 11. Predicados auxiliares do 21.1
`covers(Hipotese, Exemplo)` verifica se uma hipótese cobre um exemplo.
Exemplo: `?- covers(hd_target, tom).`
Resultado esperado: `true`.
`covers_all(Hipotese, Lista)` verifica se cobre todos os positivos.
Exemplo: `?- covers_all(hd_target, [tom,bob]).`
Resultado esperado: `true`.
`covers_none(Hipotese, Lista)` verifica se não cobre nenhum negativo.
Exemplo: `?- covers_none(hd_target, [pam,jim]).`
Resultado esperado: `true`.
`status(Hipotese, Positivos, Negativos, Status)` classifica uma hipótese.
Exemplo: `?- status(hd_target, [tom,bob], [pam,jim], Status).`
Resultado esperado: `Status = completo_e_consistente`.

---
## 12. Exercício 21.2 — objetivo
O exercício 21.2 pede contar refinamentos para chegar à hipótese de `predecessor`.
A hipótese final precisa de uma cláusula base e uma cláusula recursiva.
A cláusula base é:
```prolog
predecessor(A,B) :- parent(A,B).
```
A cláusula recursiva é:
```prolog
predecessor(A,B) :-
    parent(A,C),
    predecessor(C,B).
```
A regra direta cobre parentesco imediato.
A regra recursiva cobre cadeias familiares maiores.
Sem recursão, não se prova que Pam é predecessor de Jim.
A cadeia é Pam -> Bob -> Pat -> Jim.

---
## 13. Contagem dos refinamentos do 21.2
Para a cláusula base, partimos de `predecessor(D,E)`.
Queremos chegar a `predecessor(D,E) :- parent(D,E)`.
Passo 1: adicionar `parent(U,V)`.
Passo 2: unificar `U` com `D`.
Passo 3: unificar `V` com `E`.
Total da cláusula base: 3 passos.
Para a cláusula recursiva, partimos de `predecessor(A,B)`.
Queremos `predecessor(A,B) :- parent(A,C), predecessor(C,B)`.
Passo 1: adicionar `parent(U,V)`.
Passo 2: unificar `U` com `A`.
Passo 3: adicionar `predecessor(P,Q)`.
Passo 4: unificar `P` com `V`, formando `C`.
Passo 5: unificar `Q` com `B`.
Total da cláusula recursiva: 5 passos.
Total final: 3 + 5 = 8 refinamentos.

---
## 14. Rodando o 21.2
Carregue os testes:
```prolog
?- consult('ex21_2_tests.pl').
```
Rode o exercício completo:
```prolog
?- run_ex21_2.
```
Rode só a contagem:
```prolog
?- print_refinement_count.
```
Resultado esperado: a contagem deve mostrar 8 passos.
Resultado esperado: `hyp_predecessor_target` deve ser completo e consistente.
Resultado esperado: `hyp_predecessor_with_atom` deve ser completo e consistente.
Resultado esperado: `hyp_parent_only` deve ser incompleto.

---
## 15. Testes individuais do 21.2
Teste uma relação direta:
```prolog
?- hyp_predecessor_target(pam, bob).
```
Resultado esperado: `true`.
Pam é pai/mãe direto de Bob.
Teste uma relação indireta:
```prolog
?- hyp_predecessor_target(pam, jim).
```
Resultado esperado: `true`.
Pam é predecessor de Jim pela cadeia Pam -> Bob -> Pat -> Jim.
Teste outro caso indireto:
```prolog
?- hyp_predecessor_target(tom, ann).
```
Resultado esperado: `true`.
Tom é predecessor de Ann pela cadeia Tom -> Bob -> Ann.
Teste um negativo:
```prolog
?- hyp_predecessor_target(liz, bob).
```
Resultado esperado: `false`.
Liz não é predecessor de Bob.

---
## 16. Testando a hipótese incompleta
`hyp_parent_only` só reconhece parentesco direto.
Teste:
```prolog
?- hyp_parent_only(pam, bob).
```
Resultado esperado: `true`.
Teste:
```prolog
?- hyp_parent_only(pam, jim).
```
Resultado esperado: `false`.
Esse falso mostra a incompletude da hipótese direta.
Pam é predecessor de Jim, mas não é pai/mãe direto de Jim.
A regra recursiva é necessária para encontrar a cadeia completa.

---
## 17. Consultas com variáveis
Prolog permite consultar respostas usando variáveis.
Exemplo:
```prolog
?- hyp_predecessor_target(pam, Quem).
```
Saídas esperadas incluem `Quem = bob`, `Quem = ann`, `Quem = pat` e `Quem = jim`.
Use `;` para pedir a próxima resposta.
Pressione Enter para encerrar a busca.
Outro exemplo:
```prolog
?- hyp_predecessor_target(Quem, jim).
```
Saídas esperadas incluem `pat`, `bob`, `pam` e `tom`.
A ordem das respostas pode variar.

---
## 18. Testando status no 21.2
Para a hipótese correta, use `pred_status`.
Consulta essencial:
```prolog
?- pred_status(hyp_predecessor_target,
               [predecessor(pam,bob), predecessor(pam,jim), predecessor(tom,ann), predecessor(tom,jim), predecessor(tom,liz)],
               [predecessor(liz,bob), predecessor(pat,bob), predecessor(pam,liz), predecessor(liz,jim), predecessor(liz,liz)],
               Status).
```
Resultado esperado: `Status = completo_e_consistente`.
Para a hipótese direta, troque `hyp_predecessor_target` por `hyp_parent_only`.
Resultado esperado: `Status = incompleto`.

---
## 19. Sequência recomendada de estudo
1. Rode o teste geral com `swipl -q -s run_all.pl -g run_all -t halt`.
2. Abra o modo interativo com `swipl`.
3. Carregue `ex21_1_tests.pl`.
4. Rode `run_variant(original)`.
5. Rode `run_variant(sem_negativo_pam)`.
6. Teste `hd_target(tom)`.
7. Teste `hd_parent_only(pam)`.
8. Carregue `ex21_2_tests.pl`.
9. Rode `print_refinement_count`.
10. Teste `hyp_predecessor_target(pam,jim)`.
11. Teste `hyp_parent_only(pam,jim)`.
12. Teste `hyp_predecessor_target(pam,Quem)`.

---
## 20. Resultados essenciais
No 21.1, `hd_target` funciona no conjunto original.
No 21.1, `hd_parent_only` falha no conjunto original porque cobre Pam.
Sem Pam como negativo, `hd_parent_only` passa.
Com Tom positivo e negativo, os dados ficam contraditórios.
Com Pam como positivo, `hd_target` fica incompleta.
No 21.2, a hipótese recursiva é completa e consistente.
No 21.2, a hipótese direta é incompleta.
A contagem correta é 8 refinamentos.
São 3 passos na cláusula base e 5 passos na cláusula recursiva.

---
## 21. Conclusão
O exercício 21.1 mostra que exemplos positivos e negativos moldam a hipótese aprendida.
Negativos bem escolhidos impedem hipóteses gerais demais.
Dados contraditórios impedem uma hipótese consistente.
Dados positivos ruins podem gerar uma regra conceitualmente errada.
O exercício 21.2 mostra que relações de ancestralidade exigem recursão.
A regra `parent(A,B)` não basta para representar `predecessor(A,B)`.
A cláusula recursiva permite percorrer cadeias familiares de tamanho variável.
O projeto modular permite testar cada hipótese separadamente.
A frase final é: hipóteses lógicas precisam ser completas, consistentes e suficientemente gerais para explicar os exemplos sem cobrir os negativos.