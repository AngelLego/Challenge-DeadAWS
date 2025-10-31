#!/bin/bash

echo "🌺 Iniciando Altar de Almas..."
echo

# Verificar si Node.js está instalado
if ! command -v node &> /dev/null; then
    echo "❌ Node.js no encontrado"
    echo "📥 Abriendo juego directamente en navegador..."
    
    # Intentar abrir en diferentes sistemas
    if command -v open &> /dev/null; then
        open altar-game.html
    elif command -v xdg-open &> /dev/null; then
        xdg-open altar-game.html
    elif command -v start &> /dev/null; then
        start altar-game.html
    else
        echo "🌐 Abre altar-game.html en tu navegador"
    fi
    
    exit 0
fi

echo "✅ Node.js encontrado"
echo "📦 Instalando dependencias..."
npm install

echo "🚀 Iniciando servidor..."
echo "🌐 El juego estará disponible en: http://localhost:3000"
echo "📱 También funciona en móviles en la misma red"
echo
echo "⏹️ Presiona Ctrl+C para detener el servidor"
echo

npm start