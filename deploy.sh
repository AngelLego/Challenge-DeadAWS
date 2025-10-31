#!/bin/bash

# 🚀 Script de Despliegue Automático - Altar de Almas
# Este script despliega el juego en múltiples plataformas

echo "🌺 Iniciando despliegue de Altar de Almas..."

# Verificar dependencias
echo "📦 Verificando dependencias..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js no está instalado. Instálalo desde https://nodejs.org"
    exit 1
fi

if ! command -v git &> /dev/null; then
    echo "❌ Git no está instalado. Instálalo desde https://git-scm.com"
    exit 1
fi

# Instalar dependencias del proyecto
echo "📥 Instalando dependencias..."
npm install

# Ejecutar tests básicos
echo "🧪 Ejecutando verificaciones..."
if [ -f "game.html" ]; then
    echo "✅ Archivo principal del juego encontrado"
else
    echo "❌ Archivo game.html no encontrado"
    exit 1
fi

# Iniciar servidor local para pruebas
echo "🖥️ Iniciando servidor local para pruebas..."
npm start &
SERVER_PID=$!

# Esperar a que el servidor inicie
sleep 3

# Verificar que el servidor responde
if curl -s http://localhost:3000 > /dev/null; then
    echo "✅ Servidor local funcionando correctamente"
else
    echo "❌ Error: Servidor local no responde"
    kill $SERVER_PID
    exit 1
fi

# Detener servidor de prueba
kill $SERVER_PID

echo "🎯 Opciones de despliegue disponibles:"
echo "1. GitHub Pages"
echo "2. Netlify"
echo "3. Vercel"
echo "4. Heroku"
echo "5. Solo servidor local"

read -p "Selecciona una opción (1-5): " choice

case $choice in
    1)
        echo "📤 Desplegando en GitHub Pages..."
        git add .
        git commit -m "🌺 Altar de Almas - Juego completo funcional"
        git push origin main
        echo "✅ Código subido a GitHub"
        echo "🌐 Habilita GitHub Pages en la configuración del repositorio"
        echo "📱 URL estará disponible en: https://AngelLego.github.io/Challenge-DeadAWS"
        ;;
    2)
        echo "📤 Preparando para Netlify..."
        echo "🌐 Ve a https://netlify.com y arrastra la carpeta del proyecto"
        echo "📁 O conecta tu repositorio de GitHub para despliegue automático"
        ;;
    3)
        echo "📤 Desplegando en Vercel..."
        if command -v vercel &> /dev/null; then
            vercel --prod
        else
            echo "📥 Instala Vercel CLI: npm i -g vercel"
            echo "🚀 Luego ejecuta: vercel --prod"
        fi
        ;;
    4)
        echo "📤 Preparando para Heroku..."
        if command -v heroku &> /dev/null; then
            heroku create altar-de-almas-$(date +%s)
            git push heroku main
            heroku open
        else
            echo "📥 Instala Heroku CLI desde https://devcenter.heroku.com/articles/heroku-cli"
        fi
        ;;
    5)
        echo "🖥️ Iniciando servidor local..."
        echo "🎮 El juego estará disponible en: http://localhost:3000"
        echo "📱 También funciona en dispositivos móviles en la misma red"
        npm start
        ;;
    *)
        echo "❌ Opción no válida"
        exit 1
        ;;
esac

echo ""
echo "🎉 ¡Despliegue completado!"
echo "🌺 Altar de Almas está listo para compartir las tradiciones mexicanas"
echo "🎮 ¡Que comience la travesía cultural!"