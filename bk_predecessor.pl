% bk_predecessor.pl
% Conhecimento de fundo do exercicio predecessor.

bk_parent(pam, bob).
bk_parent(tom, bob).
bk_parent(tom, liz).
bk_parent(bob, ann).
bk_parent(bob, pat).
bk_parent(pat, jim).

% atom/1 ja existe em Prolog. Para evitar conflito, usei bk_atom/1.
bk_atom(pam).
bk_atom(tom).
bk_atom(bob).
bk_atom(liz).
bk_atom(ann).
bk_atom(pat).
bk_atom(jim).
