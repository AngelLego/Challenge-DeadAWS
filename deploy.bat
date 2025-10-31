@echo off
REM 🚀 Script de Despliegue para Windows - Altar de Almas

echo 🌺 Iniciando despliegue de Altar de Almas...

REM Verificar Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js no está instalado. Descárgalo desde https://nodejs.org
    pause
    exit /b 1
)

REM Instalar dependencias
echo 📦 Instalando dependencias...
npm install

REM Verificar archivos
if not exist "game.html" (
    echo ❌ Archivo game.html no encontrado
    pause
    exit /b 1
)

echo ✅ Todos los archivos están listos

echo.
echo 🎯 Opciones de despliegue:
echo 1. Servidor local
echo 2. GitHub Pages
echo 3. Netlify
echo 4. Vercel

set /p choice="Selecciona una opción (1-4): "

if "%choice%"=="1" (
    echo 🖥️ Iniciando servidor local...
    echo 🎮 El juego estará en: http://localhost:3000
    echo 📱 Presiona Ctrl+C para detener
    npm start
) else if "%choice%"=="2" (
    echo 📤 Preparando para GitHub Pages...
    git add .
    git commit -m "🌺 Altar de Almas - Juego completo"
    git push origin main
    echo ✅ Subido a GitHub
    echo 🌐 Habilita GitHub Pages en configuración del repo
) else if "%choice%"=="3" (
    echo 📤 Para Netlify:
    echo 🌐 Ve a https://netlify.com
    echo 📁 Arrastra toda la carpeta del proyecto
    echo ✅ ¡Listo!
) else if "%choice%"=="4" (
    echo 📤 Para Vercel:
    echo 📥 Instala: npm i -g vercel
    echo 🚀 Ejecuta: vercel --prod
) else (
    echo ❌ Opción no válida
)

echo.
echo 🎉 ¡Proceso completado!
echo 🌺 Altar de Almas listo para compartir
pause