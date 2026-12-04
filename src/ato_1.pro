:- consult('src/funcionalidade.pro').
:- consult('src/audio.pro').
:- consult('src/artsASCII.pro').


%Meu minigame 1
minigame_fugir(Resultado, Palavra, Tempo, GamePoint) :-
    obter_numero(Retorno),
    nl,
    escrever_lento("Digite: ", 0.07), sleep(3), cor_azul, cor_negrito, format('~s', [Palavra]), nl, cor_reset,
    write('-> '), flush_output,

    get_time(Inicio),
    read_line_to_string(user_input, Resposta),
    get_time(Fim),
    
    TempoGasto is Fim - Inicio,

    (   Resposta == Palavra, TempoGasto =< Tempo ->

        cor_ciano, nl,
        escrever_lento("Great!!", 0.7), nl, cor_reset,

        Resultado = sucesso %Pode ser fracasso

    ;   TempoGasto > Tempo ->
        
        cor_vermelho, nl,
        escrever_lento("Loser!!", 0.7), nl, cor_reset,

        Resultado = falha

    ;   cor_vermelho, nl,
        escrever_lento("ERRO!!", 1), nl, cor_reset,
        Resultado = falha
    ),
    minigame_result(Resultado, GamePoint, Retorno).

minigame_result(Resultado, GamePoint, Retorno) :-

    (   Resultado == falha, GamePoint == ci ->

        tocar_musica('machadada.mp3'), sleep(3),
        processar_escolha5_2(Retorno)

    ;   Resultado == falha, GamePoint == sala ->
        tocar_musica('machadada.mp3'), sleep(3),
        processar_escolha3(Retorno)

    ;   Resultado == sucesso ->
        true
    ).
    







% Esse predicado corresponde a uma pequena intrução do nosso projeto.
introducao_do_jogo :-
    limpar_tela,
    tocar_musica('teclado.mp3'), nl,
    cor_negrito, escrever_lento("Bem vindo ao protocolo zero! Um jogo desenvolvido por log.studios.", 0.07), tocar_musica('teclado.mp3'),
    escrever_lento("\nCuidado! Suas escolhas são importantes.\n\n Boa Sorte 😀\n\n", 0.07),
    parar_musica, sleep(2),
    cor_reset,
    pausar,
    cena_introducao. % Cena introdução é chamada


% Cena para a introdução da história
cena_introducao :-
    limpar_tela,
    ato_titulo_1, nl, cor_amarelo,
    repetir_char('─', 102), cor_reset, nl,
    pausar, tocar_musica('ambiente1.mp3'), sleep(2),

    caixa_narrador("Higor um aluno de Ciência da Computação do CI-UFPB, estava se preparando para mais um dia normal de aula"),
    caixa_dialogo("Higor", "Queria tanto jogar GTA VI hoje, será que compensa faltar as aulas de hoje?"), !,
    caixa_narrador("Higor pensa na possibilidade de se recusar a ter uma bela aventura hoje.\nSerá que é uma boa ideia?"), !,
    caixa_escolha('Ficar em Casa', 'Ir para o CI', Opcao),
    

    % Processa a primeira escolha do jogo
    processar_escolha1(Opcao).



% Ficar em Casa. Esse Predicado já leva a um final. Por isso volta ao Menu iniciar
processar_escolha1(1) :-
    tocar_musica('ALazyPerson.mp3'),
    sleep(2),
    caixa_dialogo("Higor", "Rapaz, não irei para aula! Vou é jogar GTA VI !"),
    caixa_narrador("Higor decide faltar para jogar GTA VI o dia todo! Então depois de algumas horas rolando a for you do tik tok ele liga\no PC para enfim jogar o tão esperado GTA VI, porém para tristeza dele, GTA VI foi lançado apenas para console...\nEntão ele passa 30 minutos chorando enquanto olhava pela janela do seu quarto o mundo sendo destruído."), nl, nl,
    cor_vermelho, ending_1, nl,
    repetir_char('─', 102), nl,
    cor_negrito, sleep(2), escrever_lento("Você foi uma pessoa muito preguiçosa...", 0.09), nl, pausar,
    iniciar.

% Ir para o CI
processar_escolha1(2) :-
    tocar_musica('ambiente1.mp3'), sleep(2),
    caixa_narrador("Higor lembrou que teria uma prova de arquitetura de computadores."),
    caixa_dialogo("Higor", "Droga! Hoje tem aquela prova de codar em assembly! Não posso faltar..."),
    caixa_narrador("Como Higor estava atrassado ele acabou esquecendo algo e então ele apenas tateia em cima de sua cama com as suas mãos\ne pega a primeira coisa que sente e que sabe que não é roupa suja.\nO que Higor pega em cima da cama?"),
    caixa_escolha('Machado', 'Walkie-Talkie', Opcao),


    % Historia segue dependendo
    processar_escolha2(Opcao).

processar_escolha2(1) :-
    pegar_item(machado),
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
    caixa_narrador("Pômulo é o professor de Arquitetura de Computadores da turma do 2° Período.\n"),
    caixa_dialogo("Kaio", "Eae, Higor, como foi a prova cara?"),
    caixa_dialogo("Higor", "Acho que não fui bem mano..."),
    caixa_dialogo("Kaio", "Você é sempre pessimista né Higor"),
    caixa_dialogo("Prof. Pômulo", "Pessoal já venho aqui anunciar que estou desapontado com as notas... Kaio, você tirou 3."),
    caixa_dialogo("Kaio", "Passei a madrugada estudando pra isso, que droga!"),
    caixa_dialogo("Prof. Pômulo", "Foi a maior nota."),

    caixa_narrador("😭 😭 😭 😭 😭 😭 😭 😭"),


    caixa_dialogo("Kaio", "Ah, poderia ser bem pior né Higor..."),
    caixa_dialogo("Higor", "Kaio, você sabia que as vezes eu repenso sobre a nossa relação de amizade?"),
    caixa_narrador("Prof Pômulo estava a falar o restante das notas quando um barulho estranho o interrompeu..."),
    tocar_musica('quebrando.mp3'), sleep(2), parar_musica,
    caixa_dialogo("Prof. Pômulo", "O que será que foi isso? Um momento turma."),
    caixa_narrador("Pômulo sai para averiguar o que causou aquele barulho"), tocar_musica('andando.mp3'), pausar,
    
    caixa_narrador("E pouco tempo depois..."), sleep(3), tocar_musica('gritoPomulo.mp3'), sleep(5), tocar_musica('TypeMoon-14.mp3'), sleep(3),
    caixa_dialogo("Kaio", "O que foi isso??!"), caixa_dialogo("Higor", "Eu não sei cara!"),

    caixa_narrador("Algun estudantes correram para ver o que tinha acontecido\noutros ficaram paralisados..."),

    caixa_dialogo("Kaio", "O que a gente faz cara?!"),

    caixa_escolha('Ficar na sala', 'Sair da sala', Opcao),

    processar_escolha3(Opcao).

processar_escolha2(2) :-
    pegar_item(walkie),
    tocar_musica('ambiente1.mp3'),
    caixa_dialogo("Higor", "Legal, bem que eu queria mostrar isso pra Kaio!"),
    cor_ciano, cor_negrito, write('WALKIE-TALKIE ADICIONADO AO INVENTÁRIO!'), cor_reset, nl,

    caixa_narrador("Levar um Walkie-Talkie de brinquendo que recebeu de Assis 3 anos atrás, como se isso fosse ser útil..."),
    caixa_dialogo("Higor", "Ei! Me lembro que fiquei muito feliz com esse presente!"),
    caixa_dialogo("Higor", "Além disso, Narrador, não quebre a quarta parede cara, deixa o pessoal jogar!"),

    caixa_narrador("Tudo bem, eu entendi :3"),
    caixa_dialogo("Higor", "Caramba! Olha só, vou perder tempo com você e acabo me atrasando!"),
    caixa_narrador("Descupe, poxa...Eu estou fazendo o meu máximo 😭"), nl,
    caixa_narrador("Higor se apressa o mais rápido que pode para o Centro de Informática"), tocar_musica('correndo.mp3'), pausar, parar_musica,

    caixa_narrador("Algum tempo depois..."), tocar_musica('TypeMoon-6.mp3'), sleep(2),

    caixa_dialogo("Higor", "Que prova do cão menino..."),
    caixa_dialogo("Prof. Pômulo", "Pessoal, acabei de corrigir as provas..."),
    caixa_narrador("Pômulo é o professor de Arquitetura de Computadores da turma do 2° Período.\n"),
    caixa_dialogo("Kaio", "Eae, Higor, como foi a prova cara?"),
    caixa_dialogo("Higor", "Acho que não fui bem mano..."),
    caixa_dialogo("Kaio", "Você é sempre pessimista né Higor"),
    caixa_dialogo("Prof. Pômulo", "Pessoal já venho aqui anunciar que estou desapontado com as notas... Kaio, você tirou 3."),
    caixa_dialogo("Kaio", "Passei a madrugada estudando pra isso, que droga!"),
    caixa_dialogo("Prof. Pômulo", "Foi a maior nota."),

    caixa_narrador("😭 😭 😭 😭 😭 😭 😭 😭"),

    caixa_dialogo("Kaio", "Ah, poderia ser bem pior né Higor..."),
    caixa_dialogo("Higor", "Kaio acho que você está me convencendo que o machado teria bem mais utilidade..."),
    caixa_dialogo("Kaio", "Machado?? Do que você ta falando mano?"),
    caixa_dialogo("Higor", "Besteira, esquece..."),
    caixa_narrador("Prof Pômulo estava a falar o restante das notas quando um barulho estranho o interrompeu..."),
    tocar_musica('quebrando.mp3'), sleep(2), parar_musica,
    caixa_dialogo("Prof. Pômulo", "O que será que foi isso? Um momento turma."),
    caixa_narrador("Pômulo sai para averiguar o que causou aquele barulho"), tocar_musica('andando.mp3'), pausar,

    caixa_narrador("E pouco tempo depois..."), sleep(3), tocar_musica('gritoPomulo.mp3'), sleep(6), tocar_musica('TypeMoon-14.mp3'), sleep(3),
    caixa_dialogo("Kaio", "O que foi isso??!"), caixa_dialogo("Higor", "Eu não sei cara!"),

    caixa_narrador("Algun estudantes correram para ver o que tinha acontecido\noutros ficaram paralisados..."),

    caixa_dialogo("Kaio", "O que a gente faz cara?!"),

    caixa_escolha('Ficar na sala', 'Sair da sala', Opcao),

    salvar_numero(Opcao),

    processar_escolha3(Opcao).



processar_escolha3(1) :-
    tocar_musica('TypeMoon-14.mp3'), sleep(3),
    caixa_dialogo("Higor", "Cara.. acho melhor ficarmos na sala, a gente não sabe qual o perigo que tem lá fora."),
    caixa_dialogo("Kaio", "Ok..."),

    caixa_narrador("A turma decidiu barricar a porta com a mesa do professor, quando de repente..."), tocar_musica('romuloZumbi.mp3'), caixa_dialogo("Kaio", "    !    "), caixa_dialogo("Higor", "    !    "), sleep(6),
    pausar, tocar_musica('romuloQuebrando.mp3'), sleep(4), tocar_musica('romuloQuebrando2.mp3'), sleep(3), tocar_musica('TypeMoon-14.mp3'), sleep(3),
    caixa_narrador("Pômulo dá um chute na porta a quebrando. Porém Pômulo não parecia estar bem, ele estava dando leves tremedeiras\nseus olhos estavam vermelhos, parece que ele tinha entrado em luta corporal com alguém\nalém de uma marca de mordida sangrando em seu braço"),

    caixa_narrador("E sem mais nem menos Pômulo soltou um grunhido que foi seguido pela invasão de\nvárias pessoas com os mesmos sintomas de Pômulo e começaram a atacar os alunos"),

    caixa_dialogo("Higor", "Kaio! Corre mano, por aqui!"), caixa_dialogo("Kaio", "Tô logo atrás! Corre!"),

    caixa_narrador("Higor e Kaio tentaram sair da sala no meio daquele caos, mas quando Higor chegou a porta\nalgo puxou Kaio o derrubando no chão"),
    caixa_dialogo("Kaio", "Ahhh, me larga, seu verme!"),

    caixa_dialogo("Higor", "Kaio..."), sleep(2),
    caixa_escolha('Ajudar Kaio', 'Abandonar Kaio', Opcao),

    salvar_numero(Opcao),

    processar_escolha3_2(Opcao).


processar_escolha3(2) :-

    tocar_musica('TypeMoon-14.mp3'), sleep(2),
    caixa_dialogo("Higor", "Mano.. Vamos sair daqui logo, porque aqui não tem para onde fugir."),
    caixa_dialogo("Kaio", "Beleza mano! Mas a gemte vai ter passar por esses monstros!"),

    caixa_narrador("Higor e Kaio estão escondidos no canto da sala atrás de cadeiras, eles não sabem bem o que fazer...\nMas precisam sair da sala o mais rápido possível!"),

    caixa_dialogo("Kaio", "Cara, tive uma ideia..."), caixa_dialogo("Higor", "Então fale, rápido!!"),

    caixa_dialogo("Kaio", "Esses zumbis são bem lerdos, eu acho que posso distrair eles, contudo você vai ter que acertar eles isso..."),

    caixa_narrador("Kaio mostra um taco de baisebol"), caixa_dialogo("Higor", "Você é doido sabia, tô achando que a amizade acaba aqui..."), caixa_dialogo("Kaio", "KKK não sei por que mas tô me sentido em um jogo..."),
    caixa_dialogo("Higor", "Mas é um jogo..."), caixa_dialogo("Kaio", "É um jogo?"), caixa_dialogo("Higor", "Esquece, esquece. Vamso terminar com isso!"), caixa_narrador("Higor pega o taco e fica espreita de Kaio, ambos indo em direção a saída..."),
    caixa_dialogo("Kaio", "Cara, sério, tô confiando em ti"),caixa_dialogo("Higor", "Fica Tranquillo..."), sleep(2), caixa_dialogo("Kaio", "Se tu errar em morro desgraçado!!!"), caixa_dialogo("Higor", "Ei, por favor. Não faz a classificação indicativa subir..."), nl, nl, nl,
    parar_musica,

    caixa_dialogo("Higor", "Agora assunto é serio!"), sleep(5), tocar_musica('dangarompaAction2.mp3'), nl, nl,

    escrever_lento("Agora vai começar um pequeno minigame. Palavras vão aparecer na tela e voce tem que digitar ela no tempo certo...", 0.09), nl,
    escrever_lento("Caso o contrario...", 0.09), nl,
    escrever_lento("Além disso, o tempo é secreto...Boa Sorte!", 0.09), nl,

    caixa_dialogo("Kaio", "Ei zumbi seboso, olha aqui!"), caixa_narrador("Kaio rebola na frente do zumbi que faz uma cara bem estranha...\nE logo depois avança bem rápido"),
    caixa_dialogo("Kaio", "É agora Higor! Se liga!"), caixa_dialogo("Higor", "Certo..."),

    minigame_fugir(Resultado, "Acerta na Nuca!", 7, sala), caixa_narrador("Higor acerta a nuca do zumbi com muito estilo. Ele cai no chão mole..."), caixa_dialogo("Higor", "Toma essa!"), caixa_dialogo("Kaio", "Boaaaa"),

    caixa_dialogo("Kaio", "Se liga, lá vem mais um Higor!"), caixa_narrador("Mais um zumbi, dessa vez bem rápido avança em Kaio, ele não se preparou..."),

    caixa_dialogo("Kaio", "Droga!"), minigame_fugir(Resultado, "Desviar rápido e acerta o braço dele!", 25, sala),
    caixa_narrador("Higor agilmente empurra Kaio desvia do ataque do zumbi e no momento\nEm que o zumbi tentou acertar um ataque em Kaio Higor acertou o braço dele com o taco"),
    caixa_dialogo("Kaio", "Caramba...tu é o cara..."), caixa_dialogo("Higor", "Nem sei como eu fiz isso..."), caixa_dialogo("Kaio", "Cara vamos só falta aquela orda ali"), caixa_narrador("Ambos avançam em direção a orda de zumbi, eles estavam atacando outros estudantes..."),

    caixa_dialogo("Kaio", "Olha aqui! Um lanche novinho pra vocês!"), caixa_narrador("Kaio acena e dá pulinhos para o ciber zumbis, eles até olham incrédulos...\nLogo depois todos avançam!"),

    caixa_dialogo("Higor", "Fedeu"), caixa_dialogo("Kaio", "Tomamo no papero..."), caixa_narrador("É...agora já era... 😨 😨"), caixa_dialogo("Higor", "Narrador, mais ajuda que não atrapalha..."), caixa_dialogo("Higor", "Tô confiando em ti cara"), caixa_dialogo("Kaio", "Em mim?!"), caixa_dialogo("Higor", "Calado! Isca Viva. Não em você..."),

    caixa_narrador("Todos chegam e pulam em direção a eles..."),

    minigame_fugir(Resultado, "Pular pra cima, girar para esquerda, acertar a nuca do quarto, se abaixar, rasteira no quinto, desviar da garra do sexto e fazer 67", 45, sala), caixa_dialogo("Kaio", "Cara...que isso que tu fez no final?"), caixa_dialogo("Higor", "Sei lá, os cara que programou não tavam bem das ideias..."),

    caixa_dialogo("Higor", "Agora chega de papo! Rumbora!"), tocar_musica('dangarompaAction.mp3'), sleep(3), caixa_narrador("Higor e Kaio saem desesperado da sala e percebem que o CI estava no mais completo caos\npessoas sendo atacadas, conhecidos que pareciam estarem loucos e gritaria por toda a parte"),
    caixa_narrador("Higor e Kaio vem uma pessoa conhecida que parecia estar fugindo de alguns infectados\nvocês conhecem ele! Era Miguel Lisboa"),

    caixa_escolha('Seguir Miguel Lisboa', 'Tentar fugir do CI', Opcao),

    processar_escolha4(Opcao).



processar_escolha3_2(1) :-
    tocar_musica('TypeMoon-14.mp3'), sleep(3),
    caixa_dialogo("Higor", "KAIOOO! NÃO VOU DEIXAR VOCÊ!"),

    caixa_narrador("Higor corre em direção a Kaio que estava sendo atacado pelo monstro similar a uma biomáquina"), parar_musica,

    caixa_dialogo("Higor", "Eu vou...eu vou..."), sleep(5),

    ( tem_item(machado) ->

    tocar_musica('TypeMoon-14.mp3'), sleep(2),
    caixa_dialogo("Higor", "O Machado!"),
    caixa_narrador("Higor pega o machado em sua bolsa rapidamente...\nMas um zumbi com partes róboticas no rosto o aguarra"),
    caixa_dialogo("Higor", "Saiii!, tenho que salvar meu amigoo!"), parar_musica, sleep(2),

    caixa_narrador("Higor consegue se desvencilhar do monstro semelhante a um zumbir, até que..."), sleep(2), pausar,
    tocar_musica('correndo.mp3'), sleep(3), tocar_musica('machadada.mp3'), cor_vermelho, cor_negrito, nl,
    sleep(2), escrever_lento("Sangue", 0.3), nl, escrever_lento("Sangue\n", 0.2), nl, escrever_lento("Sangue", 0.1), nl, escrever_lento("Sangue", 0.07),
    tocar_musica('dokiTriste.mp3'), pausar,

    caixa_dialogo("Higor", "Você está bem Kaio?"), caixa_dialogo("Kaio", "Muito...o...Obrigado, amigo, doeu um pouco"),

    caixa_narrador("Kaio estava aparentemente bem, o zumbi robô (se é assim que podemos chamar...)\nNão mordeu ele, apesar de ter ficado com marcas por conta do impacto"),
    caixa_dialogo("Kaio", "Estou te devendo uma de verdade..."),

    caixa_narrador("Kaio da um abraço em Higor..."), caixa_dialogo("Higor", "A gente é amigo a muito tempo, nem passou pela minha cabeça te deixar para trás..."),
    caixa_dialogo("Kaio", "Muito obrigado, você não deveria ter feito isso. Aliás...por que você tá com esse machado!?"),

    caixa_dialogo("Higor", "Sei lá, achei que seria útil na prova..."), caixa_dialogo("Kaio", "Cara, acho que eu é que vou repensar mais na hora de escolher amigos!"),
    tocar_musica('ALazyPerson.mp3'), sleep(2), caixa_dialogo("Kaio", "Espera, esse é o Machado de Assis?!"), sleep(2), caixa_dialogo("Higor","Basicamente..." ),
    caixa_dialogo("Kaio", "Carambolas, que massa! Assis é muito Top!"),

    caixa_narrador("Pra quem não sabe, Assis é pai de Higor...legal né? 😂😂"), caixa_dialogo("Kaio", "Opa, eae Narrador!"),

    caixa_dialogo("Higor", "Ignora ele, os meninos vão se atrasar no tempo da apresentação..."), sleep(3),
    caixa_dialogo("Kaio", "Que meninos? Tu tá bem?"), caixa_dialogo("Higor", "Deixa pra lá..."),

    caixa_narrador("O clima tava pesado né gente? É bom pegar mais leve 😃"), caixa_dialogo("Higor", "NARRADORR!"), caixa_narrador("Tá bom...parei...\nVamos continuar a história!"), tocar_musica('dangarompaAction.mp3'), pausar,

    caixa_narrador("Higor e Kaio vão ao corredor, saindo da sala e escapando dos 'Zumbis'\naté que Higor vê uma pessoa conhecida que parecia estar fugindo de alguns infectados\nvocê conhece ele! Era Miguel Lisboa"),

    caixa_dialogo("Kaio", "Cara, aquele cara ali está em apuros hein...espera..."), caixa_dialogo("Higor", "Eu acho que conheço ele..."),
    caixa_dialogo("Kaio", "Cara, a gente tem que aproveitar essa brecha pra sair daqui..."), caixa_dialogo("Kaio", "Vamos fugir desse lugar rápido, eu sei um caminho!"),

    caixa_escolha('Seguir Miguel Lisboa', 'Tentar fugir do CI', Opcao),

    processar_escolha4(Opcao)



    ; %Caso não tenha...

    tocar_musica('TypeMoon-14.mp3'), sleep(2),
    caixa_dialogo("Higor", "Eu não tenho nada aqui pra me ajudar..."),
    caixa_narrador("Higor não tem nada que possa usar como arma e não vê nada útil em sua volta...\nMas mesmo assim..."),
    caixa_dialogo("Higor", "Mas mesmo assim, Kaio é meu melhor amigo!"), parar_musica, sleep(2),

    caixa_narrador("Higor corre em direção a Kaio com toda as forças."), sleep(2), pausar, tocar_musica('correndo.mp3'), sleep(3), parar_musica,
    caixa_dialogo("Higor", "Kaio! Aguenta firme cara, vou te ajudar"), caixa_dialogo("Kaio", "Mano sai daqui, ele já me mordeu, você tem que fugir..."),
    caixa_dialogo("Kaio", "Eu sinto que estou...mudando..."), caixa_dialogo("Higor", "Solta ele seu Zumbi de Merda! Cala boca Kaio!"), tocar_musica('zumbi1.mp3'),
    caixa_dialogo("Higor", "SOLTAAAA!"), sleep(3), caixa_dialogo("Kaio", "HIGOOR! ATRÁS DE VO..."), tocar_musica('machadada.mp3'), sleep(2), parar_musica,
    caixa_dialogo("Higor", "AHH!"),

    tocar_musica('FriendsInDeath.mp3'), cor_vermelho, escrever_lento("S a n g u e", 0.1),nl, sleep(3),
    escrever_lento("S a n g u e", 0.1), pausar, nl, sleep(5), cor_reset,


    escrever_lento("Que frio...", 0.1), sleep(2), escrever_lento("\nEstou com muito sono...", 0.1), nl, nl,


    cor_vermelho, ending_2, nl,
    repetir_char('─', 102), nl,
    cor_negrito, sleep(2), escrever_lento("Você pode até ter perdido...mas em nenhum momento abandonou aqueles\nQue eram especiais para você.\nMuito bem, estou orgulhoso de você...", 0.09), nl, sleep(10), pausar,
    iniciar

    ).

processar_escolha3_2(2) :-

    tocar_musica('FriendsInDeath.mp3'), sleep(5),

    caixa_narrador("Higor está com medo, ele quer ajudar seu amigo...mas suas pernas não obedecem..."),
    caixa_dialogo("Higor", "Kaio...."), caixa_dialogo("Higor", "Desculpe kaio..."), nl,

    caixa_narrador("Higor sai da sala...\nAo fundo foi possível notar um grito de desespero de Kaio..."),
    caixa_narrador("Contudo, Higor rejeitou a realidade no fundo da sua alma...\nAgora no lado de fora da sala no corredor destruido..."), nl,

    caixa_dialogo("Higor", "O que eu faço agora...Estou perdido..."), caixa_narrador("Higor vê uma pessoa conhecida que parecia estar fugindo de alguns infectados, você conhece ele! Era Miguel Lisboa"),

    caixa_escolha('Seguir Miguel Lisboa', 'Tentar fugir do CI', Opcao),

    processar_escolha4_2(Opcao).


processar_escolha4(1) :-
    tocar_musica('dangarompaAction.mp3'), sleep(3),
    caixa_narrador("Higor pensa Miguel Lisboa está ali, preciso segui-lo rápido\nEle então corre em direção a Miguel Lisboa que estava fugindo...\naté que o alcança"),

    caixa_dialogo("Kaio", "Miguel!! Eu conheço você...que loucura toda é essa cara?!"), caixa_dialogo("Higor", "Tudo isso é estranho demais..."),

    caixa_narrador("Todos olharam ao redor e viram por todas as partes destroços, sujeira, monstros se arrastando..."),
    caixa_narrador("E até mesmo corpos de alguns alunos...eles não estavam mortos, mas estavam com caracteríticas estranhas\nalguns começavam a se levantar e ir em direção a ele lentamente..."),

    caixa_dialogo("Miguel", "Entrem logo imbecis!"), caixa_narrador("Ambos entram na sala, no térreo do Liepe"), caixa_dialogo("Miguel", "Acredito que vocês não sabem o que está acontecendo aqui"),
    caixa_dialogo("Higor", "Não, tá tudo destruido, as pessoas estão malucas"), caixa_dialogo("Kaio", "Sim muito bizarro cara."),

    caixa_dialogo("Miguel", "Basicamente eu tenho uma teoria, vocês sabem dos computadores quânticos que chegaram aqui na Paraíba certo?"),
    caixa_dialogo("Miguel", "Mas com certeza não sabem do projeto Éden, correto?"),

    caixa_dialogo("Higor", "Projeto o que?"), caixa_dialogo("Miguel", "Pois é, como eu imaginei..."),

    caixa_dialogo("Miguel", "O projeto Éden é um projeto que busca ampliar a consciência das IAs, por meio de estudos do cérebro humano"),
    caixa_dialogo("Miguel", "Ele utiliza a recém chegada tecnologia quântica."),
    caixa_dialogo("Miguel", "Pelo que me falaram, essa tecnologia seria implementada diretamente em humanos"),
    caixa_dialogo("Miguel", "Eu não tenho certeza se isso aconteceu, porém nós temos que ir atrás da Professora Katiane, ela sabe muito mais do projeto"),

    caixa_dialogo("Kaio", "Ir atrás dela? A gente nem sabe onde ela está, é loucura isso, nós temos que fugir daqui!"),
    caixa_dialogo("Miguel", "Ela deve estar na sala dela, e se não estiver talvez tenham informaçõe úteis lá..."),
    caixa_dialogo("Kaio", "Higor, esse cara é louco, você viu o que esse monstros podem fazer!"),

    caixa_dialogo("Miguel", "Nós somos os únicos agora com condição de fazer algo..."),
    caixa_dialogo("Kaio", "E então Higor?"),

    caixa_escolha('Ajudar Miguel', 'Fugir do CI', Opcao),
    iniciar.


processar_escolha4(2) :-
    iniciar.

processar_escolha4_2(1) :-
    tocar_musica('dangarompaAction.mp3'), sleep(2),
    caixa_dialogo("Aquele é Miguel Lisboa!! Eu preciso entender o que está acontecendo aqui!"),
    caixa_narrador("Higor vai em direção a Miguel Lisboa")
    processar_escolha6_2(opcao).

processar_escolha4_2(2) :-
    tocar_musica('dangarompaAction.mp3'), sleep(3),

    caixa_narrador("Higor enxerga uma brecha ao perceber que boa parte dos infectados está perseguindo Miguel Lisboa"),

    caixa_dialogo("Higor", "Tenho que aproveitar esssa brecha, não adianta mais salvar ninguém"),
    caixa_dialogo("Higor", "Minha vida em primeiro lugar, o azar é daquele cara!"),

    caixa_narrador("Ele então consegue sair do Liepe e se depara com duas rotas de fuga..."),

    caixa_dialogo("Higor", "Vamos usar a cabeça! Seu imbecil, jogo sério agora!"), caixa_dialogo("Higor", "Tá cheio de zumbi por toda a parte, eu tenho 2 escolhas... "),
    caixa_dialogo("Higor", "Posso tentar fugir de carro. Acho que consigo fazer ligação direta em um desses..."), caixa_dialogo("Higor", "Contudo eu vou ter que passar por todos esses monstros..."),
    caixa_dialogo("Higor", "Eles não são muito rápidos, mas tem muita força individual..."), caixa_dialogo("Higor", "É como se fossem 'metade robôs'"),

    caixa_dialogo("Higor", "Plano B: O circular do CI, acho que tô vendo outros alunos ali...Parecem estar brigando?!"),
    caixa_dialogo("Higor", "Seria mais simples, tem poucos zumbis nesse caminho, o problema é aquele grandão ali..."), sleep(2),

    caixa_narrador("Tinha um zumbi que era bem maior que os demais, um dos seus braços estava completamente com peças róboticas\nEle parecia estar de olho em qualquer um que aparecesse..."),
    caixa_narrador("Era o prof. Pômulo...\nO braço onde ele levou a mordida ficou gigante e com várias partes afiadas..."), caixa_dialogo("Higor", "Vamos lá, idependente do que eu escolher...não vai ser fácil..."),

    caixa_escolha('Fugir de carro', 'Fugir de Circular', Opcao),

    salvar_numero(Opcao), %Salvei a opção de escolha, é necessário para o minigame saber que predicado voltar se o jogador falhar

    processar_escolha5_2(Opcao).



processar_escolha5_2(1) :-
    tocar_musica('dangarompaAction2.mp3'), sleep(2),

    caixa_dialogo("Higor", "Vamoooo!"), caixa_narrador("Higor olha ao redor e encontra uma bara de ferro solta do destroços do teto..."),
    caixa_dialogo("Higor", "Vai ser difícil mas é isso ou morrer!"), caixa_narrador("Higor pega a barra de ferro e avança na visão de todos os zumbis na direção do carro"), nl, nl,

    escrever_lento("Agora vai começar um pequeno minigame. Palavras vão aparecer na tela e voce tem que digitar ela no tempo certo...", 0.09), nl,
    escrever_lento("Caso o contrario...", 0.09), nl,
    escrever_lento("Além disso, o tempo é secreto...Boa Sorte!", 0.09), nl,


    caixa_dialogo("Higor", "Vem pra cima, fracotes!"),

    caixa_narrador("Um zumbi avança rápido em direção a Higor"), pausar,

    minigame_fugir(Resultado, "Desviar", 4, ci), !,

    caixa_narrador("Higor desvia com muita agilidade!"),

    caixa_dialogo("Higor", "Errou! Seu otário! Avançar!!"), caixa_narrador("Igor corre mas um zumbi que estava no chão agarra sua perna!"),

    caixa_dialogo("Higor", "Solta bixo feio!!"),

    minigame_fugir(Resultado, "Chutar a cabeça dele!", 7, ci), !,

    caixa_dialogo("Higor", "Toma essa!!"), caixa_narrador("Higor acerta um chute em cheio na cabeça do zumbi que estava agarrando sua perna..."),

    caixa_dialogo("Higor", "Falta bem pouco agora! Eu já estou bem próximo do carro!"), caixa_narrador("Higor chega bem próximo ao carro mas algo cai em cima dele..."),

    caixa_narrador("Um zumbi pulou do teto do CI o derrubando no chão..."), caixa_dialogo("Higor", "Ahhh, que droga! Me larga"), caixa_narrador("Outros zumbis começam a se aproximar rapidamente..."),
    caixa_dialogo("Higor", "Soltaaa! Eu não quero morrer!"),

    minigame_fugir(Resultado, "eU nAo qUeRo mOrREr, nAO QUeRo MorrEr", 30, ci), caixa_dialogo("Higor", "Eu não quero morrer!"), !,

    caixa_narrador("Higor consegue se desvencilhar do zumbi e ir em direção ao carro"), caixa_dialogo("Higor", "Agora é só entrar! Vai, liga, liga, liga!"),
    caixa_dialogo("Higor", "Boaaa, ligou! Vamos lá!"), parar_musica, tocar_musica('TheRunnerAndTheCrush.mp3'), sleep(5), nl,

    caixa_narrador("Higor consegue fugir de carro e avisar seus familiares sobre o ocorrido\nHigor e sua família conseguiram fugir de João Pessoa, mas agora, em quarentena, eles assistem pela TV\no apocalipse em João Pessoa. As forças armadas foram chamadas e a cidade estava cercada"), nl, nl,

    cor_vermelho, ending_3, nl,
    repetir_char('─', 102), nl,
    cor_negrito, sleep(2), escrever_lento("Você se esforçou para garantir sua sobrevivência...", 0.09), nl, sleep(10), pausar,
    iniciar.


processar_escolha5_2(2) :-
tocar_musica('dangarompaAction.mp3'), sleep(2),

caixa_dialogo("Higor", "É não quero me arriscar com essa quantidade de zumbi.. melhor o circular, mas..."), caixa_narrador("Higor olha para Pômulo zumbi cibernético gigante, parado olhando tudo que se move..."),
caixa_narrador("Depois uma pequena baratinha chega aos pés de Pômulo..."), parar_musica, tocar_musica('pomuloEsmaga.mp3'), sleep(3), tocar_musica('dangarompaAction.mp3'), pausar,

caixa_dialogo("Higor", "Rapaz..."), caixa_narrador("Se ferrou..."), caixa_dialogo("Higor", "Me ferrei..."), caixa_narrador("Onde Pômulo realizou o impacto com o seu braço gigante formou um cratera de 2 metros de diâmetro...\nE não se preocupem, a baratinha não foi atingida. Pômulo usou pouca força só para assustar."),
caixa_dialogo("Higor", "Narrador seus comentários não ajudam tanto sabe..."), caixa_dialogo("Higor", "Se aquilo foi pra apenas assustar uma barata, imagina o que ele faria pra me assustar..."), caixa_narrador("Não assustaria tanto quanto uma prova em Assembly..."), caixa_dialogo("Higor", "Realmente faz sentido..."),

caixa_dialogo("Higor", "Agora chega de brincadeira..."), caixa_dialogo("Higor", "Se prepare Pômulo..."), caixa_narrador("Higor pega um bastão de beisebol que estava jogado no chão\nMuito provavelmente usado por outro estudante..."), caixa_dialogo("Higor", "Boraa!!"),

escrever_lento("Agora vai começar um pequeno minigame. Palavras vão aparecer na tela e voce tem que digitar ela no tempo certo...", 0.09), nl,
escrever_lento("Caso o contrario...", 0.09), nl,
escrever_lento("Além disso, o tempo é secreto...Boa Sorte!", 0.09), nl,

caixa_narrador("Higor avança com cuidado e de forma discreta se escodendo nos escombros dos poucos zumbis\nque estavam na área..."), caixa_dialogo("Higor", "Droga, tem mesmo no caminho, e eu tenho que passar por ali..."), caixa_dialogo("Higor", "Preciso evitar Pômulo ao máximo..."),

caixa_narrador("Higor se aproxima do zumbi que estava parado de costas..."),

minigame_fugir(Resultado, "Pausa, Mira, e Home Run!", 15, ci),

caixa_narrador("Higor acerta em cheio o zumbi que desmaia na hora!"), caixa_dialogo("Higor", "Toma essa! Agora vamos, tenho que tomar cuidado"), caixa_narrador("Higor segue e está tomando muito cuidado para não chamar a atenção do grandão\nSó tem mais um zumbi para ele ter o caminho livre..."),

caixa_narrador("Um zumbi percebe Higor e avança nele rapidamente o empurrando no chão e tentando morde-lo!"), caixa_dialogo("Higor", "Sai! Droga!"), 

minigame_fugir(Resultado, "Defender a mordida!!", 15, ci), caixa_narrador("Higor consegue se defende com o taco de beisobol e lenvantando."),
caixa_narrador("Depois ele acerta um ataque brutal no zumbi na sua frente!"), caixa_dialogo("Higor", "Toma essa idiota!"), caixa_narrador("O zumbi cai em uma lata de lixo cheia de destroços que estava atrás dele, fazendo\num grande barulho, até que..."),

caixa_dialogo("Higor", "Quase fui de catatau..."), caixa_dialogo("Higor", "     ?     "), parar_musica, caixa_narrador("Ao longe estava Pômulo olhando nos fundos dos olhos de Higor..."), caixa_narrador("Higor não entendia a lingua dos zumbis mas sabia o que Pômulo estava querendo dizer com olhar..."),
tocar_musica('gritoZumbiPomulo.mp3'), sleep(3), nl, cor_vermelho, cor_negrito, escrever_lento("WASTED...", 0.8),nl, cor_reset, tocar_musica('dangarompaAction2.mp3'), caixa_narrador("Corre! Ué, cadê ele??"),


caixa_dialogo("Higor (Gritos ao Longe)", "Não precisa avisar!!"), caixa_narrador("Pômulo correu em direção a Higor, MUITO RÁPIDO, e destruindo tudo pela frente, seja rápido\nEle não vai pegar leve como com a baratinha..."),nl,

caixa_narrador("Pômulo avança em direção a um carro e não desviar o chutando, você está bem a frente mas o carro\nVoa em sua direção!"), caixa_dialogo("Higor", "Que isso mano!"),

minigame_fugir(Resultado, "Pular para a lateral direta rolando!", 20, ci), caixa_narrador("Higor desvia do carro que se estraçalhou no chão\nnão acho que Higor sobreviveria a isso!"),

caixa_dialogo("Higor", "Caramba, se ferrar!"), caixa_narrador("Higor não tem tempo para pensar e só se lavanta e continua correndo em direção ao circular...\ncontudo quanto mais tempo passa mais Pômulo se aproxima!"),

caixa_narrador("Pômulo chega próximo a Higor que estava correndo e levanta seu braço gigante! Higor ver um carro, vai ter que pular!"), caixa_dialogo("Higor", "Pular o carro?!"), caixa_narrador("Pule não pra tu ver. Decide ai então peste!"),

caixa_escolha("Pular o Carro", "Pular o Carro mas com muita fé", Opcao), tocar_musica('dangarompaAction2'), caixa_dialogo("Higor", "Pular com fé pelo menos né!"),

minigame_fugir(Resultado, "Pular o carro com muita mas muita fé mesmo!", 30, ci), caixa_narrador("Pômulo esmaga o carro como se fosse uma bola de papel..."),

caixa_dialogo("Higor", "Acaba pelo amor de Deus...espera..."), caixa_narrador("Que foi Higor?"), caixa_dialogo("Higor", "Esse cara é muito atrapalhado, muito pesado...hum..."),

caixa_narrador("Higor corre em direção a uma parede do CI ao lado do circular sem motivo algum...\nPômulo consegue remover o seu braço do carro ou melhor o carro do braço pois ele estava balançando ele para o carro sair"), caixa_narrador("Depois sem pensar duas vezes avança em direção a Higor muito rápido e aparentemente bastante irritado!"),

caixa_dialogo("Higor", "Agora preciso correr de verdade..."), 

minigame_fugir(Resultado, "Correr de verdade", 12, ci), caixa_dialogo("Higor", "Vamos, vamos!"), caixa_narrador("Pômulo se aproxima e fica muito próximo a Higor focando toda sua atenção na sua vítima!"),

caixa_narrador("A parede está  a poucos metros Pômulo levanta o braço sem tirar os olhos de Higor e..."),

minigame_fugir(Resultado, "Para abruptamente e pular para a direita!!", 15, ci), tocar_musica('pomuloBateMuro.mp3'), sleep(2), tocar_musica('TheRunnerAndTheCrush.mp3'), caixa_dialogo("Higor", "Não acredito..."),

caixa_narrador("Higor se levanta e começa a descer lágrimas dos seus olhos..."), caixa_dialogo("Higor", "Ué por que estou chorando?? Não faz..."), caixa_dialogo("Higor", "Ah, É por que eu estou vivo...queria estar com o meu amigo também..."),

caixa_narrador("Higor vai em direção ao circular, outros alunos estvam assustados com aquilo e fora  em direção elogiando e agradecendo pelo\nque ele fez mas ele apenas ficou calado"),
caixa_narrador("Ambos ligaram o circular e conseguriram fugir do CI. Não foi fácil mas tudo foi explicado e as autoridades foram chamadas..."),
caixa_narrador("Higor na verdade sabia que ele te sobrevivido não significava que esse apocalipse teria acabado, era apenas o inicio..."), nl, nl, sleep(3),

tocar_musica('TheRunnerAndTheCrush.mp3'), sleep(2),
cor_vermelho, ending_4, nl,
repetir_char('─', 102), nl,
cor_negrito, sleep(2), escrever_lento("Você sobreviveu mas isso fez você perceber algo que machucou muito\nvocê era mais forte do que pensava e poderia ter feito mais, salvando aqueles que considera especiais", 0.09), nl, sleep(10), pausar,
iniciar.



processar_escolha6_2(1) :-
    iniciar.

processar_escolha6_2(2) :-
    iniciar.



















