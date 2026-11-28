:- consult('src/audio.pro').
:- consult('src/funcionalidade.pro').
:- consult('src/ato_1.pro').




iniciar :-
    resetar_inventario,
    tocar_musica('menu.mp3'),
    menu_principal,
    ler_opcao(3, Opcao),
    processar_menu(Opcao).

processar_menu(1) :-
    introducao_do_jogo.
    

processar_menu(3) :-
    write('Saindo'), escrever_lento("...", 1), nl,
    halt.



    
