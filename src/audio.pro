% Código feito por IA simplimente para tocar a música em segundo plano. Estudamos um pouco do código mas achamos um pouco complexo
% Vamos estudar esse predicado depois

tocar_musica(NomeArquivo) :-
    parar_musica,
    source_file(iniciar, ArquivoMain),
    file_directory_name(ArquivoMain, PastaSrc),
    atomic_list_concat([PastaSrc, '/audio/', NomeArquivo], CaminhoBruto),
    absolute_file_name(CaminhoBruto, CaminhoAbsoluto),
    exists_file(CaminhoAbsoluto),
    prolog_to_os_filename(CaminhoAbsoluto, CaminhoWindows),

    % Usa PresentationCore (MediaPlayer moderno do Windows) em vez do winmm.dll antigo
    format(atom(ComandoPS),
        'Add-Type -AssemblyName presentationCore; $p = New-Object System.Windows.Media.MediaPlayer; $p.Open([uri]~c~w~c); $p.add_MediaEnded({ $p.Position = [TimeSpan]::Zero; $p.Play() }); $p.Play(); while($true) { Start-Sleep -Seconds 1 }',
        [34, CaminhoWindows, 34]),

    process_create(
        path(powershell),
        ['-NoProfile', '-WindowStyle', 'Hidden', '-Command', ComandoPS],
        [stdin(null), stdout(null), stderr(null), process(PID)]
    ),
    assertz(musica_atual_pid(PID)), !.

parar_musica :-
    (   retract(musica_atual_pid(PID))
    ->  catch(process_kill(PID), _, true)
    ;   true
    ).

