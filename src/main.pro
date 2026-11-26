:- consult('src/artsASCII.pro').
:- consult('src/audio.pro').
:- consult('src/capitulo_1.pro').


% Efeito Datilografo - Está funcionando perfeitamente.
escrever_lento(Texto, 0.06) :-
    write('\e[32m'),
    string_chars(Texto, ListChar),
    imprimir_chars(ListChar, 0.06),
    write('\e[0m').

escrever_lento(Texto, Velocidade) :-
    string_chars(Texto, ListChar),
    imprimir_chars(ListChar, Velocidade).

%Imprimir Chars para o efeito na cor ver
imprimir_chars([], _):- !.

imprimir_chars([Char | Resto], Velocidade):-
    write(Char),
    flush_output,
    sleep(Velocidade),
    imprimir_chars(Resto, Velocidade).

% Para textos da narração
caixa_narrador(Fala) :-
    repetir_char('─', 120), nl,
    escrever_lento(Fala, 0.06), nl.

%Vamos criar uma caixa de diálogo adaptável a fala de personagem
caixa_dialogo(Personagem, Fala) :-
    string_length(Fala, TamFala),
    string_length(Personagem, TamNome),

    Largura is max(TamFala + 4, TamNome + 2),

    EspacosNome is Largura - TamNome - 1,
    EspacosFala is Largura - TamFala - 2,

    nl,
    write('\e[33m┌'), repetir_char('─', Largura), write('┐\e[0m'), nl,

    write('\e[33m│\e[0m \e[1;33m'), write(Personagem), write('\e[0m'),
    repetir_char(' ', EspacosNome),write('\e[33m│\e[0m'), nl,

    write('\e[33m├'), repetir_char('─', Largura), write('┤\e[0m'), nl,

    write('\e[33m│\e[0m '), escrever_lento(Fala, 0.03),
    repetir_char(' ', EspacosFala),
    write('\e[33m │\e[0m'), nl,

    write('\e[33m└'), repetir_char('─', Largura), write('┘\e[0m'), nl,
    pausar.
    

% Repetir Char
repetir_char(_, 0) :- !.
repetir_char(Char, N) :-
    N > 0,
    write(Char),
    N1 is N - 1,
    repetir_char(Char, N1).


%Aplicar uma cor Ansii
cor_amarelo :-
    write('\e[33m').

cor_vermelho :-
    write('\e[31m').

cor_ciano :-
    write('\e[36m').

cor_azul :-
    write('\e[34m').

cor_negrito :-
    write('\e[1m').

cor_italico :-
    write('\e[3m').

cor_reset :-
    write('\e[0m').
    



% Funções Utilitárias
limpar_tela :-
    write('\e[2J[H'),
    flush_output.



% Função para ler uma opção válida em um intervalo informado
ler_opcao(Max, Opcao) :-
    nl,
    cor_amarelo, cor_negrito, write('-> '), cor_reset,

    read_line_to_string(user_input, Texto),

    % Semelhante a estrutura condicional
    (   number_string(Num, Texto),
        integer(Num),
        Num >= 1,
        Num =< Max
    -> Opcao = Num
    ;   nl,
        cor_amarelo, cor_negrito, write('Opção inválida. Tente novamente...'), cor_reset,
        ler_opcao(Max, Opcao)
    ).

    



% Essa função aguarda o usuário pressionar uma tecla para continuar
pausar :-
    nl, escrever_lento("...", 0.7),
    read_line_to_string(user_input, _).



% Exibir o menu principal - Aqui está toda a lógica de apresentação do Menu Inicial
menu_principal :-
    limpar_tela,

    cor_amarelo,
    write('┌'), repetir_char('─', 100), write('┐'), nl,
    menu_titulo, nl,

    repetir_char(' ', 40), cor_negrito, write("A Story Game"), cor_reset, nl,

    cor_amarelo, write('└'), repetir_char('─', 100), write('┘'), nl,
    repetir_char('\n', 5),

    repetir_char(' ', 40), cor_negrito, write('[1] - JOGAR'), nl, nl,
    repetir_char(' ', 40), write('[2] - DETALHES'), nl, nl,
    repetir_char(' ', 40), write('[3] - SAIR'), cor_reset, nl, nl,
    nl, nl,
    cor_amarelo, repetir_char('─', 102),

    cor_reset.




iniciar :-
    tocar_musica('menu.mp3'),
    menu_principal,
    ler_opcao(3, Opcao),
    processar_menu(Opcao).

processar_menu(1) :-
    introducao_do_jogo.

processar_menu(3) :-
    parar_musica,
    write('Saindo'), escrever_lento("...", 1), nl,
    halt.



    
