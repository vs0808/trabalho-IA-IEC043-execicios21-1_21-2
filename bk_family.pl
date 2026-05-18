% bk_family.pl
% Conhecimento de fundo do exemplo has_daughter, baseado na Figura 21.1.

bk_parent(tom, bob).
bk_parent(tom, liz).
bk_parent(bob, ann).
bk_parent(bob, pat).
bk_parent(pat, jim).
bk_parent(pam, bob).

bk_female(pam).
bk_female(liz).
bk_female(ann).
bk_female(pat).

bk_male(jim).
bk_male(bob).
