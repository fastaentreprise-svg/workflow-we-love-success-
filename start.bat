@echo off
setlocal EnableDelayedExpansion
title Automaflow - Lancement Docker
echo ===============================================
echo   Automaflow - demarrage (100%% Docker)
echo ===============================================
echo.
where docker >nul 2>nul
if errorlevel 1 (
    echo [ERREUR] Docker n'est pas installe ou pas dans le PATH.
    echo Installe Docker Desktop puis relance ce fichier.
    pause
    exit /b 1
)
docker compose version >nul 2>nul
if errorlevel 1 (
    echo [ERREUR] Le plugin "docker compose" est introuvable.
    echo Mets a jour Docker Desktop puis relance ce fichier.
    pause
    exit /b 1
)
echo [OK] Docker detecte.
echo.
if not exist .env (
    echo .env absent - copie depuis .env.example
    copy .env.example .env >nul
    echo [ACTION REQUISE] Edite .env avant de continuer :
    echo   - AP_FRONTEND_URL=https://TON-DOMAINE.COM
    echo   - SMTP_HOST / SMTP_USERNAME / SMTP_PASSWORD / SMTP_SENDER_EMAIL
    echo Secrets generes automatiquement si tu relances apres la copie.
    pause
    exit /b 1
)
echo [OK] .env present.
echo.
echo Build de l'image Automaflow (premier lancement : quelques minutes) puis demarrage...
docker compose up -d --build
if errorlevel 1 (
    echo [ERREUR] docker compose up -d a echoue.
    pause
    exit /b 1
)
echo.
echo ===============================================
echo   Automaflow est lance !
echo ===============================================
docker compose ps
echo.
echo   Interface web : http://localhost:8080
echo   Logs          : docker compose logs -f
echo   Arret         : docker compose down
echo.
start http://localhost:8080
pause
