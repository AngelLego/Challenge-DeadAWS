@echo off
echo 🌺 Iniciando Altar de Almas...
echo.

REM Verificar si Node.js está instalado
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js no encontrado
    echo 📥 Abriendo juego directamente en navegador...
    start altar-game.html
    pause
    exit /b
)

echo ✅ Node.js encontrado
echo 📦 Instalando dependencias...
npm install

echo 🚀 Iniciando servidor...
echo 🌐 El juego estará disponible en: http://localhost:3000
echo 📱 También funciona en móviles en la misma red
echo.
echo ⏹️ Presiona Ctrl+C para detener el servidor
echo.

npm start