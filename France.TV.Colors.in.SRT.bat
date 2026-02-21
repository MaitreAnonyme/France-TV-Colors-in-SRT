@echo off
:: Permet d'afficher correctement les accents dans la console
chcp 65001 >nul

:: Vérification qu'au moins un fichier a été passé en argument
if "%~1"=="" (
    echo Utilisation : Glissez-deposez un ou plusieurs fichiers .srt directement sur l'icone de ce script.
    pause
    exit /b
)

:loop
:: Si plus aucun fichier n'est dans la liste d'attente, on termine
if "%~1"=="" goto done

echo Traitement de : %~nx1...

:: Définition des variables d'environnement pour esquiver les bugs de guillemets/espaces
set "INPUT_FILE=%~1"
set "OUTPUT_FILE=%~dp1%~n1_Colors_Valide%~x1"

:: Utilisation de PowerShell en lisant directement les variables d'environnement
powershell -NoProfile -Command "$in = $env:INPUT_FILE; $out = $env:OUTPUT_FILE; $q = [char]34; (Get-Content -LiteralPath $in -Raw) -replace '<c\.white>', ('<font color='+$q+'#ffffff'+$q+'>') -replace '<c\.yellow>', ('<font color='+$q+'#ffff00'+$q+'>') -replace '<c\.red>', ('<font color='+$q+'#ff0000'+$q+'>') -replace '<c\.green>', ('<font color='+$q+'#00ff00'+$q+'>') -replace '<c\.cyan>', ('<font color='+$q+'#00ffff'+$q+'>') -replace '<c\.magenta>', ('<font color='+$q+'#ff00ff'+$q+'>') -replace '</c>', '</font>' | Set-Content -LiteralPath $out -Encoding UTF8"

echo -^> Termine : %OUTPUT_FILE%

:: Passe au fichier suivant
shift
goto loop

:done
echo.
echo Toutes les conversions sont terminees !
pause