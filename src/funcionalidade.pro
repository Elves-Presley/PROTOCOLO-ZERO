:- consult('src/artsASCII.pro').
:- consult('src/ato_1.pro').
:- consult('src/audio.pro').
:- dynamic tem_item/1.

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




% Essa função aguarda o usuário pressionar uma tecla para continuar
pausar :-
    nl, escrever_lento("...", 0.7),
    read_line_to_string(user_input, _).

% Repetir Char
repetir_char(_, 0) :- !.
repetir_char(Char, N) :-
    N > 0,
    write(Char),
    N1 is N - 1,
    repetir_char(Char, N1).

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

% Funções Utilitárias
limpar_tela :-
    write('\e[2J[H'),
    flush_output.


% Função para ler uma opção válida em um intervalo informado
ler_opcao(Max, Opcao) :-
    nl, nl,
    cor_amarelo, cor_negrito, write('-> '), cor_reset,

    read_line_to_string(user_input, Texto),
    tocar_musica('start.mp3'), sleep(2), parar_musica,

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

ler_opcao(Max, Opcao, escolha) :-
    nl, nl,
    cor_ciano, cor_negrito, write('-> '), cor_reset,

    read_line_to_string(user_input, Texto),
    tocar_musica('selectChoice.mp3'), sleep(1.5), parar_musica,

    % Semelhante a estrutura condicional
    (   number_string(Num, Texto),
        integer(Num),
        Num >= 1,
        Num =< Max,
        tocar_musica('selectChoice.mp3'),
        parar_musica, sleep(2)

    -> Opcao = Num
    ;   nl,
        cor_amarelo, cor_negrito, write('Opção inválida. Tente novamente...'), cor_reset,
        ler_opcao(Max, Opcao, escolha)
    ).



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




caixa_escolha(Escolha1, Escolha2, Opcao) :-

    string_length(Escolha1, Len1),
    string_length(Escolha2, Len2),

    Largura is max(Len1, Len2),

    LarguraMax is Largura + 20,

    desenhar_caixa(1, Escolha1, LarguraMax),
    desenhar_caixa(2, Escolha2, LarguraMax),

    ler_opcao(2, Opcao, escolha).
    




desenhar_caixa(Num, Texto, LarguraMax) :-
    format(string(LinhaTexto), '[~w] - ~w', [Num, Texto]),
    string_length(LinhaTexto, LenAtual),

    Espacos is LarguraMax - LenAtual - 1,

    %Escrevendo a borda
    cor_ciano, nl, nl,
    write('┌'), repetir_char('─', LarguraMax), write('┐'), nl,
    write('│ '), cor_negrito, write(LinhaTexto), repetir_char(' ', Espacos), cor_reset, cor_ciano, write('│'), nl,
    write('└'), repetir_char('─', LarguraMax), write('┘'), cor_reset.

%Você pegou um item aqui
pegar_item(Item) :-
    ( tem_item(Item) -> true ; assertz(tem_item(Item)) ).

%Resetar o inventário
resetar_inventario :-
    retractall(tem_item(_)).



%Meu minigame
% Exemplo: O jogador tem 3 segundos para digitar "esquivar"
minigame_fugir(Resultado, Palavra, Tempo) :-
    nl,
    write('Digite ~s.', [Palavra]), nl,
    write('-> '),

    get_time(Inicio),
    read_line_to_string(user_input, Resposta),
    get_time(Fim),
    
    TempoGasto is Fim - Inicio,

    (   Resposta == Palavra, TempoGasto =< Tempo ->

        cor_ciano, nl,
        escrever_lento("Great!!", 0.7), cor_reset,

        Resultado = sucesso %Pode ser fracasso
    ;   TempoGasto > Tempo ->
        
        cor_vermelho, nl,
        escrever_lento("Loser!!", 0.7), cor_reset,

        Resultado = falha

    ;   cor_vermelho, nl,
        escrever_lento("ERRO!!", 1), cor_reset,
        Resultado = falha
    ),
    minigame_result(Resultado).

minigame_result(falha) :-
    tocar_musica('machadada.mp3'), sleep(3),
    processar_escolha6_2(1).

    



