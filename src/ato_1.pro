:- consult('src/funcionalidade.pro').
:- consult('src/audio.pro').
:- consult('src/artsASCII.pro').

introducao_do_jogo :-
    limpar_tela,
    tocar_musica('teclado.mp3'),
    cor_negrito, sleep(1), escrever_lento("Bem vindo ao protocolo zero! Um jogo desenvolvido por log.studios. Cuidado! Suas escolhas são importantes.\n\n Boa Sorte 😀\n\n", 0.07), nl,
    parar_musica, sleep(2), tocar_musica('teclado.mp3'),
    parar_musica, cor_reset,
    pausar,
    cena_introducao.

processar_escolha1(1) :-
    tocar_musica('Ending-ALazyPerson.mp3'),
    sleep(2),
    caixa_dialogo("Rapaz, não irei para aula! Vou é jogar GTA VI 😈"),
    caixa_narrador("Higor decide faltar para jogar GTA VI o dia todo! Então depois de algumas horas rolando a for you do tik tok ele liga o PC para enfim jogar o tão esperado GTA VI\n, porém para tristeza dele, GTA VI foi lançado apenas para consolo... \nEntão ele passa 30 minutos chorando enquanto olhava pela janela do seu quarto o mundo sendo destruído"), nl, nl,
    endind_1.


    
    

cena_introducao :-
    limpar_tela,
    ato_titulo_1, nl, cor_amarelo,
    repetir_char('─', 102), cor_reset, nl,
    pausar, tocar_musica('ambiente1.mp3'), sleep(1),

    caixa_narrador("Higor um aluno de Ciência da Computação do CI-UFPB, estava se preparando para mais um dia normal de aula"),
    caixa_dialogo("Higor", "Queria tanto jogar GTA VI hoje, será que compensa faltar as aulas de hoje?"),
    caixa_narrador("Já percebemos que ele é bem preguiçoso né?"),
    caixa_escolha('Ficar em Casa', 'Ir pr escola', Opcao),

    
    processar_escolha1(Opcao).













