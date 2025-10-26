@echo off
chcp 65001 > nul
echo ====================================
echo     Script de Commit Git
echo ====================================
echo.

REM Vérifier si on est dans un dépôt Git
git status > nul 2>&1
if errorlevel 1 (
    echo Erreur : Ce dossier n'est pas un dépôt Git !
    pause
    exit /b 1
)

REM Afficher le statut
echo Statut actuel :
git status --short
echo.

REM Ajouter tous les fichiers
echo Ajout de tous les fichiers...
git add .
echo.

REM Proposer le choix
echo Choisissez une option :
echo 1 - Entrer un message de commit personnalisé
echo 2 - Commit automatique avec le message "suite"
echo.
set /p choix="Votre choix (1 ou 2) : "

if "%choix%"=="1" (
    set /p message="Entrez votre message de commit : "
    git commit -m "!message!"
) else if "%choix%"=="2" (
    git commit -m "suite"
) else (
    echo Choix invalide !
    pause
    exit /b 1
)

echo.
echo ====================================
echo Commit effectué avec succès !
echo ====================================
pause