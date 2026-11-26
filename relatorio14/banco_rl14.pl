% ==========================================
% RELATÓRIO 14 - BANCO DE DADOS: O MUNDO NINJA
% ==========================================

% Fatos: Linhagem de treinamento (mestre, discipulo) - HIERARQUIA DE MESTRES
mestre(hashirama, hiruzen).
mestre(tobirama, hiruzen).
mestre(hiruzen, jiraiya).
mestre(hiruzen, tsunade).
mestre(hiruzen, orochimaru).
mestre(jiraiya, minato).
mestre(jiraiya, nagato).
mestre(jiraiya, naruto).
mestre(minato, kakashi).
mestre(minato, obito).
mestre(minato, rin).
mestre(kakashi, naruto).
mestre(kakashi, sasuke).
mestre(kakashi, sakura).
mestre(tsunade, sakura).
mestre(orochimaru, sasuke).
mestre(orochimaru, kabuto).
mestre(guy, lee).
mestre(guy, neji).
mestre(guy, tenten).
mestre(kurenai, hinata).
mestre(kurenai, kiba).
mestre(kurenai, shino).
mestre(asuma, shikamaru).
mestre(asuma, ino).
mestre(asuma, choji).
mestre(naruto, konohamaru).
mestre(sasuke, boruto).
mestre(naruto, boruto).

% Fatos: Natureza do chakra (ninja, elemento)
natureza(naruto, vento).
natureza(sasuke, fogo).
natureza(sasuke, raio).
natureza(sakura, terra).
natureza(kakashi, raio).
natureza(kakashi, agua).
natureza(kakashi, terra).
natureza(jiraiya, fogo).
natureza(jiraiya, terra).
natureza(hiruzen, fogo).
natureza(hiruzen, terra).
natureza(hashirama, terra).
natureza(hashirama, agua).
natureza(tobirama, agua).
natureza(obito, fogo).
natureza(itachi, fogo).
natureza(itachi, agua).
natureza(asuma, vento).
natureza(gaara, vento).
natureza(deidara, terra).
natureza(deidara, raio).
natureza(kisame, agua).
natureza(boruto, raio).
natureza(boruto, vento).

% Fatos: Clã (ninja, cla)
cla(naruto, uzumaki).
cla(nagato, uzumaki).
cla(boruto, uzumaki).
cla(sasuke, uchiha).
cla(itachi, uchiha).
cla(obito, uchiha).
cla(minato, namikaze).
cla(kakashi, hatake).
cla(hashirama, senju).
cla(tobirama, senju).
cla(tsunade, senju).
cla(hiruzen, sarutobi).
cla(asuma, sarutobi).
cla(konohamaru, sarutobi).
cla(hinata, hyuga).
cla(neji, hyuga).
cla(shikamaru, nara).
cla(ino, yamanaka).
cla(choji, akimichi).
cla(kiba, inuzuka).
cla(shino, aburame).

% Fatos: Vila de origem (ninja, vila)
vila(naruto, konoha).
vila(sasuke, konoha).
vila(sakura, konoha).
vila(kakashi, konoha).
vila(jiraiya, konoha).
vila(tsunade, konoha).
vila(hiruzen, konoha).
vila(hashirama, konoha).
vila(minato, konoha).
vila(guy, konoha).
vila(lee, konoha).
vila(hinata, konoha).
vila(shikamaru, konoha).
vila(gaara, suna).
vila(kisame, kiri).
vila(deidara, iwa).
vila(nagato, ame).

% Fatos: Organização (ninja, organizacao)
organizacao(itachi, akatsuki).
organizacao(kisame, akatsuki).
organizacao(deidara, akatsuki).
organizacao(nagato, akatsuki).
organizacao(obito, akatsuki).
organizacao(jiraiya, sannin).
organizacao(tsunade, sannin).
organizacao(orochimaru, sannin).

% Fatos: Invocação (ninja, animal)
invocacao(naruto, sapo).
invocacao(jiraiya, sapo).
invocacao(minato, sapo).
invocacao(tsunade, lesma).
invocacao(orochimaru, cobra).
invocacao(sasuke, falcao).
invocacao(kakashi, cao_ninja).

% Regra 1:
% aprendiz de elite: discipulo de kakashi OU de sasuke, E com chakra de raio OU fogo
% os parenteses sao necessarios, senao o ; engole a conta toda
% (os fatos mestre(sasuke, boruto) e mestre(naruto, boruto) estao la em cima, junto dos outros mestre)
aprendiz_de_elite(Ninja) :-
    ( mestre(kakashi, Ninja) ; mestre(sasuke, Ninja) ),
    ( natureza(Ninja, raio) ; natureza(Ninja, fogo) ).

% Query 1:
% ?- aprendiz_de_elite(Ninja).   -> Ninja = sasuke ; Ninja = sasuke ; Ninja = boruto
% sasuke aparece duas vezes porque ele tem fogo E raio, cada um vira uma resposta


% Regra 2:
% ninja versatil: duas naturezas diferentes E da vila konoha
ninja_versatil(Ninja) :-
    natureza(Ninja, X),
    natureza(Ninja, Y),
    X \= Y,
    vila(Ninja, konoha).

% Query 2:
% ?- ninja_versatil(Ninja).   -> Ninja = sasuke ; kakashi ; jiraiya ; hiruzen ; hashirama
% cada um repete (X e Y trocam de lugar), o kakashi tem 3 naturezas entao repete 6 vezes
% itachi, deidara, kisame e boruto tem duas naturezas, mas nao sao de konoha (ou nem tem vila)


% Regra 3:
% rivais: mesmo mestre, nao sao o mesmo ninja E clas diferentes
rivais(A, B) :-
    mestre(Mestre, A),
    mestre(Mestre, B),
    A \= B,
    cla(A, C1),
    cla(B, C2),
    C1 \= C2.

% Query 3:
% ?- rivais(naruto, B).   -> B = minato ; B = sasuke
% minato (jiraiya) e sasuke (kakashi) tem cla diferente do uzumaki
% nagato tambem e discipulo do jiraiya, mas e uzumaki, entao fica de fora
% sakura nao tem cla no banco, entao o cla(B, C2) falha e ela nao entra


% Regra 4:
% linhagem: recursiva, discipulos diretos ou indiretos
% caso base: o mestre treinou direto
linhagem(Mestre, Discipulo) :-
    mestre(Mestre, Discipulo).

% passo recursivo: o mestre treinou um intermediario que tem o discipulo na linhagem
linhagem(Mestre, Discipulo) :-
    mestre(Mestre, Intermediario),
    linhagem(Intermediario, Discipulo).

% Query 4:
% ?- linhagem(jiraiya, D).
% -> D = minato ; nagato ; naruto ; kakashi ; obito ; rin ; naruto ; sasuke ; sakura ;
%        konohamaru ; boruto ; boruto ; konohamaru ; boruto
% naruto, konohamaru e boruto repetem porque tem mais de um caminho ate eles
% (naruto: direto e via minato > kakashi / boruto: via naruto, via kakashi > naruto e via kakashi > sasuke)
