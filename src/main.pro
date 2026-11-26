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



% Atalhos ANSII e estilos. Essa função digita um texto com um estilo específico.
estilo(Codigo, Texto) :-
    write(Codigo),
    write(Texto),
    write('\e[0m').



% Cores ANSII e seus códigos. Cada regra utiliza a regra de estilo genérica.
vermelho(Texto) :- estilo('\e[31m', Texto).
verde(Texto) :- estilo('\e[32m', Texto).
amarelo(Texto) :- estilo('\e[33m', Texto).
azul(Texto) :- estilo('\e[34m', Texto).
ciano(Texto) :- estilo('\e[36m', Texto).

negrito(Texto)  :- estilo('\e[1m', Texto).
italico(Texto)  :- estilo('\e[3m', Texto).

% Funções Utilitárias
limpar_tela :-
    write('\e[2J[H'),
    flush_output.


% Essa função aguarda o usuário pressionar uma tecla para continuar
pausar :-
    nl, escrever_lento("...", 0.7),
    read_line_to_string(user_input, _).

% Criando o MENU PRINCIPAL
 
    

    


