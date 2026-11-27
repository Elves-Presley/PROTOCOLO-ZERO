:- consult('src/audio.pro').
:- consult('src/funcionalidade.pro').
:- consult('src/ato_1.pro').




iniciar :-
    tocar_musica('menu.mp3'),
    menu_principal,
    ler_opcao(3, Opcao),
    processar_menu(Opcao).

processar_menu(1) :-
    tocar_musica('start.mp3'),
    sleep(3),
    introducao_do_jogo.
    

processar_menu(3) :-
    tocar_musica('start.mp3'),
    sleep(3),
    parar_musica,
    write('Saindo'), escrever_lento("...", 1), nl,
    halt.



    
