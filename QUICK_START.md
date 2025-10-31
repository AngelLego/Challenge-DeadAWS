# 🚀 Inicio Rápido - Altar de Almas

## 🎮 ¡Jugar AHORA!

### Opción 1: Abrir Directamente
```bash
# Simplemente abre el archivo en tu navegador
open game.html
# o
start game.html
```

### Opción 2: Servidor Local (Recomendado)
```bash
# Instalar dependencias
npm install

# Iniciar servidor
npm start

# Abrir en navegador
http://localhost:3000
```

### Opción 3: Servidor Simple Python
```bash
# Python 3
python -m http.server 8000

# Abrir en navegador
http://localhost:8000/game.html
```

## 🌐 Despliegue en la Nube

### Vercel (1 minuto)
```bash
# Instalar Vercel CLI
npm i -g vercel

# Desplegar
vercel

# ¡Listo! Obtienes URL pública
```

### Netlify (Drag & Drop)
1. Ve a [netlify.com](https://netlify.com)
2. Arrastra toda la carpeta del proyecto
3. ¡Listo! URL pública generada

### GitHub Pages
```bash
# Subir a GitHub
git add .
git commit -m "Altar de Almas - Juego completo"
git push origin main

# Habilitar GitHub Pages en configuración del repo
# Seleccionar rama 'main' como source
```

### Heroku
```bash
# Instalar Heroku CLI
# Crear app
heroku create altar-de-almas

# Desplegar
git push heroku main

# Abrir app
heroku open
```

### Docker
```bash
# Construir imagen
docker build -t altar-de-almas .

# Ejecutar contenedor
docker run -p 3000:3000 altar-de-almas

# O usar docker-compose
docker-compose up --build
```

## 🎯 URLs de Acceso

Una vez desplegado, el juego estará disponible en:
- `/` - Página principal (redirige al juego)
- `/game` - Juego principal
- `/info` - Información de la API

## 🎮 Controles del Juego

### PC/Web
- **WASD** o **Flechas** → Mover a Ángel
- **Espacio** → Interactuar con objetos
- **Tab** → Abrir inventario
- **M** → Mapa de estados
- **I** → Información cultural
- **Esc** → Pausa

### Móvil
- **Botones virtuales** en pantalla
- **Toque** para mover
- **Doble toque** para interactuar

## 🌟 Características Implementadas

✅ **Juego Completamente Funcional**
- Personaje Ángel con movimiento fluido
- 3 estados mexicanos (CDMX, Puebla, Oaxaca)
- 7+ objetos culturales recolectables
- Sistema de puntos espirituales
- Tutorial interactivo
- Información cultural auténtica

✅ **Optimizado para Web**
- Funciona en todos los navegadores modernos
- Responsive para móviles y tablets
- Sin necesidad de instalación
- Carga instantánea

✅ **Educativo y Cultural**
- Contenido cultural verificado
- Tradiciones auténticas del Día de Muertos
- Información histórica de cada objeto
- Respeto por sensibilidades culturales

## 🐛 Solución de Problemas

### El juego no carga
```bash
# Verificar que el servidor esté corriendo
npm start

# Verificar puerto
netstat -an | grep 3000
```

### Error de CORS
```bash
# Usar servidor local en lugar de abrir archivo directamente
python -m http.server 8000
```

### Problemas en móvil
- Usar navegador actualizado (Chrome, Safari, Firefox)
- Habilitar JavaScript
- Verificar conexión a internet

## 📱 Compatibilidad

### Navegadores Soportados
- ✅ Chrome 80+
- ✅ Firefox 75+
- ✅ Safari 13+
- ✅ Edge 80+
- ✅ Opera 67+

### Dispositivos
- ✅ PC/Mac/Linux
- ✅ Tablets (iOS/Android)
- ✅ Smartphones (iOS/Android)
- ✅ Chromebooks

## 🎯 Próximos Pasos

1. **Jugar el juego** - Explora y recolecta objetos
2. **Compartir** - Envía el link a amigos y familia
3. **Educar** - Usa en aulas o centros culturales
4. **Contribuir** - Reporta bugs o sugiere mejoras

---

## 🌺 ¡Que Comience la Travesía!

**El juego está 100% listo para jugar.**

Solo necesitas:
1. Abrir `game.html` en tu navegador
2. ¡Disfrutar aprendiendo sobre México! 🇲🇽

🎮 **¡Que vivan nuestras tradiciones digitales!** 🌺