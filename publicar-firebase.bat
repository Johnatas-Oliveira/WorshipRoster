@echo off
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0" || goto :erro
title WorshipRoster - Firebase Hosting
echo ==========================================
echo    WORSHIPROSTER - PUBLICAR NO FIREBASE
echo ==========================================
echo.
for %%F in (index.html style.css app.js firebase.json) do (
  if not exist "%%F" (
    echo ERRO: Arquivo %%F nao encontrado nesta pasta.
    goto :erro
  )
)
where firebase >nul 2>&1
if errorlevel 1 (
  where npm >nul 2>&1
  if errorlevel 1 (
    echo Instale o Node.js LTS em https://nodejs.org/ e execute novamente.
    goto :erro
  )
  echo Instalando Firebase CLI...
  call npm install -g firebase-tools
  if errorlevel 1 goto :erro
)
where firebase >nul 2>&1
if errorlevel 1 (
  echo Firebase CLI nao encontrado no PATH. Reabra o terminal e tente novamente.
  goto :erro
)
echo.
echo Entre na conta Google autorizada no projeto Firebase.
call firebase login
if errorlevel 1 goto :erro
echo.
call firebase projects:list
if errorlevel 1 goto :erro
echo.
set "PROJECT_ID="
set /p "PROJECT_ID=Informe o ID exato do projeto WorshipRoster: "
if not defined PROJECT_ID goto :erro
rem Aceita apenas caracteres validos em IDs de projeto modernos.
echo(!PROJECT_ID!| findstr /r /x "[a-z][a-z0-9-]*[a-z0-9]" >nul
if errorlevel 1 (
  echo ID invalido. Use o ID do projeto, nao a URL nem o nome de exibicao.
  goto :erro
)
echo.
echo ATENCAO: O Hosting do projeto !PROJECT_ID! sera atualizado.
choice /c SN /n /m "Confirma a publicacao neste projeto? [S/N] "
if errorlevel 2 goto :cancelado
rem Usa uma pasta temporaria com apenas os arquivos publicos do projeto.
set "STAGE=.worshiproster-deploy-!RANDOM!-!RANDOM!"
if exist "!STAGE!" goto :erro
mkdir "!STAGE!" || goto :erro
for %%F in (index.html style.css app.js) do (
  copy /y "%%F" "!STAGE!\%%F" >nul || goto :limpar_erro
)
copy /y firebase.json "!STAGE!\firebase.json" >nul || goto :limpar_erro
pushd "!STAGE!" || goto :limpar_erro
call firebase deploy --only hosting --project "!PROJECT_ID!"
set "RESULT=!errorlevel!"
popd
rd /s /q "!STAGE!"
if not "!RESULT!"=="0" goto :erro
echo.
echo Publicacao concluida! Confira a Hosting URL exibida pelo Firebase.
pause
exit /b 0
:limpar_erro
if defined STAGE if exist "!STAGE!" rd /s /q "!STAGE!"
:erro
echo.
echo Publicacao nao concluida. Verifique as mensagens acima.
pause
exit /b 1
:cancelado
echo Publicacao cancelada.
pause
exit /b 0
