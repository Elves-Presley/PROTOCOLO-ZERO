% Aqui é onde ficará a história do jogo e as rotas
:- consult('src/audio.pro').
:- consult('src/main.pro').

introducao_do_jogo :-
    limpar_tela,
    tocar_musica('teclado.mp3'),
    cor_negrito, write('Bem vindo ao protocolo zero! Um jogo desenvolvido por log.studios. Cuidado! Suas escolhas são importantes. Boa sorte.),
    parar_musica('teclado.mp3'),
    pausar.
