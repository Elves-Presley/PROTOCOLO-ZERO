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

    % Usa ~c com código 34 para injetar aspas duplas limpas sem quebrar o PowerShell
    format(atom(ComandoPS),
        'Add-Type -TypeDefinition \'using System.Runtime.InteropServices; public class Audio { [DllImport("winmm.dll")] public static extern int mciSendString(string command, System.Text.StringBuilder buffer, int bufferSize, System.IntPtr hwndCallback); }\'; [Audio]::mciSendString(\'open ~c~w~c type mpegvideo alias bgm\', $null, 0, [IntPtr]::Zero); [Audio]::mciSendString(\'play bgm repeat\', $null, 0, [IntPtr]::Zero); while($true) { Start-Sleep -Seconds 1 }',
        [34, CaminhoWindows, 34]),

    process_create(
        path(powershell),
        ['-NoProfile', '-WindowStyle', 'Hidden', '-Command', ComandoPS],
        [process(PID)]
    ),
    assertz(musica_atual_pid(PID)).

parar_musica :-
    (   retract(musica_atual_pid(PID))
    ->  catch(process_kill(PID), _, true)
    ;   true
    ).