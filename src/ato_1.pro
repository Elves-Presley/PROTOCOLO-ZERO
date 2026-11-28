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
    iniciar.

processar_escolha3(1) :-
    tocar_musica('TypeMoon-14.mp3'), sleep(3),
    caixa_dialogo("Higor", "Cara.. acho melhor ficarmos na sala, a gente não sabe qual o perigo que tem lá fora."),
    caixa_dialogo("Kaio", "Ok..."),

    caixa_narrador("A turma decidiu barricar a porta com a mesa do professor, quando de repente..."), tocar_musica('romuloZumbi.mp3'), sleep(6),
    pausar, tocar_musica('romuloQuebrando.mp3'), sleep(4), tocar_musica('romuloQuebrando2.mp3'), sleep(3), tocar_musica('TypeMoon-14.mp3'), sleep(3),
    caixa_narrador("Pômulo dá um chute na porta a quebrando. Porém Pômulo não parecia estar bem, ele estava dando leves tremedeiras\nseus olhos estavam vermelhos, parece que ele tinha entrado em luta corporal com alguém\nalém de uma marca de mordida sangrando em seu braço"),

    caixa_narrador("E sem mais nem menos Pômulo soltou um grunhido que foi seguido pela invasão de\nvárias pessoas com os mesmos sintomas de Pômulo e começaram a atacar os alunos"),

    caixa_narrador("Higor e Kaio tentaram sair da sala no meio daquele caos, mas quando Higor chegou a porta\nalgo puxou Kaio o derrubando no chão. O que você faz?"),
    caixa_escolha('Ajudar Kaio', 'Abandonar Kaio', Opcao),

    processar_escolha4(Opcao).


processar_escolha3(2) :-
    iniciar.

processar_escolha4(1) :-
    tocar_musica('TypeMoon-14.mp3'), sleep(3),
    caixa_dialogo("Higor", "KAIOOO! NÃO VOU DEIXAR VOCÊ!"),

    caixa_narrador("Higor corre em direção a Kaio desesperadamente mas não sabe bem o que fazer..."), parar_musica,

    caixa_dialogo("Higor", "Eu vou...eu vou..."), sleep(5),

    ( tem_item(machado) ->
    tocar_musica('dokiTriste.mp3'),sleep(10),
    tocar_musica('correndo.mp3'),sleep(10),
    
    tocar_musica('TypeMoon-14.mp3'), sleep(2),
    caixa_dialogo("Higor", "O Machado!"),
    caixa_narrador("Higor pega o machado em sua bolsa rapidamente...\nMas um zumbi com partes róboticas no rosto o aguarra"),
    caixa_dialogo("Higor", "Saiii!, tenho que salvar meu amigoo!"), parar_musica, sleep(2),

    caixa_narrador("Higor consegue se desvencilhar do monstro semelhante a um zumbir, até que..."), sleep(2), pausar,
    tocar_musica('correndo.mp3'), sleep(3), tocar_musica('machadada.mp3'), cor_vermelho, cor_negrito, nl,
    sleep(2), escrever_lento("Sangue", 0.3), nl, escrever_lento("Sangue\n", 0.2), nl, escrever_lento("Sangue", 0.1), nl, escrever_lento("Sangue", 0.07), cor_reset,
    tocar_musica('dokiTriste.mp3'), pausar,

    caixa_dialogo("Higor", "Você está bem Kaio?"), caixa_dialogo("Kaio      ", "Muito...o...Obrigado, amigo, doeu um pouco"),

    caixa_narrador("Kaio estava aparentemente bem, o zumbi robô (se é assim que podemos chamar...)\nNão mordeu ele, apesar de ter ficado com marcas por conta do impacto"),
    caixa_dialogo("Kaio", "Estou te devendo uma de verdade..."),

    caixa_narrador("Kaio da um abraço em Higor..."), caixa_dialogo("Higor", "A gente é amigo a muito tempo, nem passou pela minha cabeça te deixar para trás..."),
    caixa_dialogo("Kaio", "Muito obrigado, você não deveria ter feito isso. Aliás...por que você tá com esse machado!?"),

    caixa_dialogo("Higor", "Sei lá, achei que seria útil na prova..."), caixa_dialogo("Kaio", "Cara, acho que eu é que vou repensar mais na hora de escolher amigos!"),
    tocar_musica('ALazyPerson.mp3'), pausar, caixa_dialogo("Kaio", "Espera, esse é o Machado de Assis?!"), sleep(2), caixa_dialogo("Higor","Basicamente..." ),
    caixa_dialogo("Kaio", "Carambolas, que massa! Assis é muito Top!"),

    caixa_narrador("Pra quem não sabe, Assis é pai de Higor...legal né? 😂😂"), caixa_dialogo("Kaio", "Opa, eae Narrador!"),

    caixa_dialogo("Higor", "Ignora ele, os meninos vão se atrasar no tempo da apresentação..."), sleep(3),
    caixa_dialogo("Kaio", "Que meninos? Tu tá bem?"), caixa_dialogo("Higor", "Deixa pra lá..."),

    caixa_narrador("O clima tava pesado né gente? É bom pegar mais leve 😃"), caixa_dialogo("Higor", "NARRADORR!"), caixa_narrador("Tá bom...parei...\nVamos continuar a história!"), tocar_musica('dangarompaAction.mp3'), pausar,

    caixa_narrador("Higor e Kaio vão ao corredor, saindo da sala e escapando dos 'Zumbis'\naté que Higor vê uma pessoa conhecida que parecia estar fugindo de alguns infectados\nvocê conhece ele! Era Miguel Lisboa"),

    caixa_dialogo("Kaio", "Cara, aquele cara ali está em apuros hein...espera..."), caixa_dialogo("Higor", "Eu acho que conheço ele..."),
    caixa_dialogo("Kaio", "Cara, a gente tem que aproveitar essa brecha pra sair daqui..."), caixa_dialogo("Kaio", "Vamos fugir desse lugar rápido, eu sei um caminho!"),

    caixa_escolha('Seguir Miguel Lisboa', 'Tentar fugir do CI', Opcao),

    processar_escolha5(Opcao)



    ; %Caso não tenha...

    iniciar

    ).

processar_escolha4(2) :-
    iniciar.

processar_escolha5(1) :-
    tocar_musica('dangarompaAction.mp3'), sleep(3),
    caixa_narrador("Higor pensa Miguel Lisboa está ali, preciso segui-lo rápido\nEle então corre em direção a Miguel Lisboa que estava fugindo...\naté que o alcança"),

    caixa_dialogo("Kaio", "Miguel!! Eu conheço você...que loucura toda é essa cara?!"), caixa_dialogo("Higor", "Tudo isso é estranho demais..."),

    caixa_narrador("Todos olharam ao redor e viram por todas as partes destroços, sujeira, monstros se arrastando..."),
    caixa_narrador("E até mesmo corpos de alguns alunos...eles não estavam mortos, mas estavam com caracteríticas estranhas\nalguns começavam a se levantar e ir em direção a ele lentamente..."),

    caixa_dialogo("Miguel", "Entrem logo imbecis!"), caixa_narrador("Ambos entram na sala, no térreo do Liepe"), caixa_dialogo("Miguel", "Acredito que vocês não sabem o que está acontecendo aqui"),
    caixa_dialogo("Higor", "Não, tá tudo destruido, as pessoas estão malucas"), caixa_dialogo("Kaio", "Sim muito bizarro cara."), parar_musica, pausar,

    caixa_dialogo("Miguel", "Basicamente eu tenho uma teoria, vocês sabem dos computadores quânticos que chegaram aqui na Paraíba certo? Mas com certeza não sabem do projeto Éden, correto?"),
    tocar_musica('TypeMoon-15.mp3'), sleep(3),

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
    processar_escolha6(Opcao).

processar_escolha5(2) :-
    iniciar.

processar_escolha6(1) :-
    iniciar.

processar_escolha6(2) :-
    iniciar.














