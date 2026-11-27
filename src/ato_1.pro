:- consult('src/funcionalidade.pro').
:- consult('src/audio.pro').
:- consult('src/artsASCII.pro').

introducao_do_jogo :-
    limpar_tela,
    tocar_musica('teclado.mp3'),
    cor_negrito, sleep(2), escrever_lento("Bem vindo ao protocolo zero! Um jogo desenvolvido por log.studios. Cuidado! Suas escolhas são importantes.\n\n Boa Sorte 😀\n\n", 0.07), nl,
    parar_musica, sleep(2), tocar_musica('teclado.mp3'),
    parar_musica, cor_reset,
    pausar,
    cena_introducao.

cena_introducao :-
    limpar_tela,
    ato_titulo_1, nl, cor_amarelo,
    repetir_char('─', 102), cor_reset, nl,
    pausar, tocar_musica('ambiente1.mp3'), sleep(2),

    caixa_narrador("Higor um aluno de Ciência da Computação do CI-UFPB, estava se preparando para mais um dia normal de aula"),
    caixa_dialogo("Higor", "Queria tanto jogar GTA VI hoje, será que compensa faltar as aulas de hoje?"), !,
    caixa_narrador("Higor pensa na possibilidade de se recusar a ter uma bela aventura hoje.\nSerá que é uma boa ideia?"), !,
    caixa_escolha('Ficar em Casa', 'Ir para o CI', Opcao), 
    

    processar_escolha1(Opcao).

processar_escolha1(1) :-
    tocar_musica('ALazyPerson.mp3'),
    sleep(2),
    caixa_dialogo("Higor", "Rapaz, não irei para aula! Vou é jogar GTA VI !"),
    caixa_narrador("Higor decide faltar para jogar GTA VI o dia todo! Então depois de algumas horas rolando a for you do tik tok ele liga\no PC para enfim jogar o tão esperado GTA VI, porém para tristeza dele, GTA VI foi lançado apenas para console...\nEntão ele passa 30 minutos chorando enquanto olhava pela janela do seu quarto o mundo sendo destruído."), nl, nl,
    cor_vermelho, ending_1,nl,
    repetir_char('─', 102), nl,
    cor_negrito, sleep(2), escrever_lento("Você foi uma pessoa muito preguiçosa...", 0.07), nl, pausar,
    iniciar.

processar_escolha1(2) :-
    tocar_musica('ambiente1.mp3'), sleep(2),
    caixa_narrador("Higor lembrou que teria uma prova de arquitetura de computadores."),
    caixa_dialogo("Higor", "Droga! Hoje tem aquela prova de codar em assembly! Não posso faltar..."),
    caixa_narrador("Como Higor estava atrassado ele acabou esquecendo algo e então ele apenas tateia em cima de sua cama com as suas mãos\ne pega a primeira coisa que sente e que sabe que não é roupa suja.\nO que Higor pega em cima da cama?"),
    caixa_escolha('Machado', 'Walkie-Talkie', Opcao),
    processar_escolha2(Opcao).

processar_escolha2(1) :-
    tocar_musica('ambiente1.mp3'), sleep(2),
    caixa_dialogo("Higor", "Ué, o que o machado do meu pai está fazendo na minha cama? Ah... vai isso mesmo então..."),
    cor_ciano, cor_negrito, write('MACHADO DE ASSIS ADICIONADO AO INVENTÁRIO!'), cor_reset, nl,

    caixa_narrador("Levar um machado para a aula é algo bem diferente né? Pois bem, não julgarei..."),
    caixa_dialogo("Higor", "Narrador, não quebre a quarta parede essa história é do pessoal que tá jogando..."),
    caixa_narrador("Certo, certo...vamos continuar então, não está mais aqui quem falou..."),

    caixa_dialogo("Higor", "Cara! Estou muito atrasado, e você ainda me atrapalha."),
    caixa_narrador("Desculpe, poxa...eu tô fazendo o meu melhor 🥺"), nl,
    caixa_narrador("Higor se apressa o mais rápido que pode para o Centro de Informática"), tocar_musica('correndo.mp3'), pausar, parar_musica,

    caixa_narrador("Algum tempo depois..."), tocar_musica('TypeMoon-6.mp3'), sleep(2),

    caixa_dialogo("Higor", "Que prova do cão menino..."),
    caixa_dialogo("Prof. Pômulo", "Pessoal, acabei de corrigir as provas..."),
    caixa_narrador("Põmulo é o professor de Arquitetura de Computadores da turma do 2° Período.\n"),
    caixa_dialogo("Kaio", "Eae, Higor, como foi a prova cara?"),
    caixa_dialogo("Higor", "Acho que não foi bem mano..."),
    caixa_dialogo("Kaio", "Você é sempre pessimista né Higor"),
    caixa_dialogo("Prof. Pômulo", "Pessoal já venho aqui anunciar que estou desapontado com as notas... Kaio, você tirou 3."),
    caixa_dialogo("Kaio", "Passei a madrugada estudando pra isso, que droga!"),
    caixa_dialogo("Prof. Pômulo", "Foi a maior nota."),

    caixa_narrador("😭 😭 😭 😭 😭 😭 😭 😭"),

    caixa_dialogo("Higor", "Kaio, você sabia que as vezes eu repenso sobre a nossa relação de amizade?"),
    caixa_narrador("Prof Pômulo estava a falar o restante das notas quando um barulho estranho o interrompeu..."),
    tocar_musica('quebrando.mp3'), sleep(2), parar_musica,
    caixa_dialogo("Prof. Pômulo", "O que será que foi isso? Um momento turma."),
    caixa_narrador("Pômulo sai para averiguar o que causou aquele barulho"), tocar_musica('andando.mp3'), pausar,
    
    caixa_narrador("E pouco tempo depois..."), sleep(3), tocar_musica('gritoPomulo.mp3'), sleep(5), tocar_musica('TypeMoon-14.mp3'),
    caixa_dialogo("Kaio", "O que foi isso??!"), caixa_dialogo("Higor", "Eu não sei cara!"),

    caixa_narrador("Algun estudantes correram para ver o que tinha acontecido\noutros ficaram paralisados..."),

    caixa_dialogo("Kaio", "O que a gente faz cara?!"),

    caixa_escolha('Ficar na sala', 'Sair da sala', Opcao),

    processar_escolha3(Opcao).



processar_escolha2(2) :-
    tocar_musica('ambiente1.mp3'),
    caixa_dialogo("Higor", "Legal, bem que eu queria mostrar isso pra Kaio!"),
    cor_ciano, cor_negrito, write('WALKIE-TALKIE ADICIONADO AO INVENTÁRIO!'), cor_reset, nl,
    iniciar.

processar_escolha3(1) :-
    iniciar.

processar_escolha3(2) :-
    iniciar.














