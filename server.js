const express = require('express');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 3000;

// Servir archivos estáticos
app.use(express.static('.'));

// Configurar headers para WebGL
app.use((req, res, next) => {
    // Permitir CORS
    res.header('Access-Control-Allow-Origin', '*');
    res.header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
    res.header('Access-Control-Allow-Headers', 'Origin, X-Requested-With, Content-Type, Accept');
    
    // Headers específicos para Unity WebGL
    if (req.url.endsWith('.unityweb')) {
        res.header('Content-Type', 'application/octet-stream');
        res.header('Content-Encoding', 'gzip');
    }
    
    next();
});

// Ruta principal - redirigir al juego
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'altar-game.html'));
});

// Ruta del juego
app.get('/game', (req, res) => {
    res.sendFile(path.join(__dirname, 'altar-game.html'));
});

// Ruta alternativa
app.get('/altar-game.html', (req, res) => {
    res.sendFile(path.join(__dirname, 'altar-game.html'));
});

// Ruta de información
app.get('/info', (req, res) => {
    res.json({
        name: 'Altar de Almas: La Travesía de Ángel',
        version: '1.0.0',
        description: 'Videojuego educativo sobre las tradiciones mexicanas del Día de Muertos',
        author: 'Equipo de Desarrollo Cultural',
        status: 'Funcionando correctamente',
        features: [
            'Exploración de estados mexicanos',
            'Recolección de objetos culturales',
            'Sistema educativo interactivo',
            'Construcción de altar tradicional',
            'Contenido cultural auténtico'
        ]
    });
});

// Iniciar servidor
app.listen(PORT, () => {
    console.log(`🌺 Altar de Almas servidor iniciado en puerto ${PORT}`);
    console.log(`🎮 Juega en: http://localhost:${PORT}`);
    console.log(`📱 También funciona en móviles y tablets`);
    console.log(`🌐 Listo para desplegar en cualquier hosting web`);
});

module.exports = app;