@echo off
rem Abre Claude Code en este repo, con lo ultimo de GitHub y conectado a Chrome.
title Claude - Open Agentic Web Challenge
cd /d "%~dp0"
set "PATH=%PATH%;%USERPROFILE%\.local\bin"

rem Todo va en un bloque: git pull puede cambiar este archivo mientras corre.
(
  echo Descargando lo ultimo del repo...
  git pull --ff-only
  if errorlevel 1 echo AVISO: no se pudo descargar lo ultimo. Dile a Claude: revisa por que fallo git pull.
  where claude >nul 2>nul
  if errorlevel 1 (
    echo ERROR: no encuentro el comando claude. Manda una captura de esta ventana.
    pause
    exit /b 1
  )
  claude --chrome
  if errorlevel 1 pause
  exit /b
)
