# 🚀 Guía de Despliegue - Altar de Almas

Esta guía explica cómo compilar y desplegar "Altar de Almas: La Travesía de Ángel" como aplicación web.

## 📋 Requisitos Previos

### Software Necesario
- **Unity 2022.3 LTS** o superior
- **WebGL Build Support** instalado en Unity
- Navegador web moderno (Chrome, Firefox, Safari, Edge)
- Servidor web local o hosting web

### Especificaciones Técnicas
- **Plataforma objetivo**: WebGL
- **Resolución recomendada**: 960x600 (escalable)
- **Memoria requerida**: 512 MB RAM
- **Almacenamiento**: ~50 MB para build completo

## 🔧 Configuración de Unity

### 1. Configuración del Proyecto
```
File → Build Settings → WebGL
```

### 2. Player Settings Recomendadas
```
Resolution and Presentation:
- Default Canvas Width: 960
- Default Canvas Height: 600
- Run In Background: ✓

Publishing Settings:
- Compression Format: Gzip
- Name Files As Hashes: ✓
- Data Caching: ✓

XR Settings:
- Virtual Reality Supported: ✗
```

### 3. Configuración de Calidad
```
Edit → Project Settings → Quality

Configuración WebGL:
- Texture Quality: Full Res
- Anisotropic Textures: Per Texture
- Anti Aliasing: 2x Multi Sampling
- Soft Particles: ✓
- Realtime Reflection Probes: ✗
```

## 🏗️ Proceso de Build

### 1. Preparar Assets
```bash
# Verificar que todos los ScriptableObjects estén creados
# Asegurar que las texturas estén comprimidas para web
# Validar que los clips de audio estén en formato comprimido
```

### 2. Configurar Escenas
```
File → Build Settings → Scenes In Build:
1. MainMenu.unity
2. Gameplay.unity  
3. AltarBuilding.unity
```

### 3. Build del Proyecto
```
1. File → Build Settings
2. Seleccionar WebGL
3. Click "Build"
4. Elegir carpeta de destino (ej: "WebGL_Build")
```

### 4. Estructura de Build Generada
```
WebGL_Build/
├── Build/
│   ├── AltarDeAlmas.data.unityweb
│   ├── AltarDeAlmas.framework.js.unityweb
│   ├── AltarDeAlmas.loader.js
│   └── AltarDeAlmas.wasm.unityweb
├── TemplateData/
│   ├── favicon.ico
│   ├── fullscreen-button.png
│   ├── progress-bar-empty-dark.png
│   ├── progress-bar-full-dark.png
│   ├── style.css
│   ├── unity-logo-dark.png
│   └── webgl-logo.png
└── index.html
```

## 🌐 Despliegue Web

### Opción 1: Servidor Local (Desarrollo)
```bash
# Python 3
cd WebGL_Build
python -m http.server 8000

# Node.js
npx http-server WebGL_Build -p 8000

# Acceder en: http://localhost:8000
```

### Opción 2: Hosting Gratuito

#### GitHub Pages
```bash
1. Crear repositorio en GitHub
2. Subir archivos del build a rama 'gh-pages'
3. Habilitar GitHub Pages en configuración
4. Acceder en: https://usuario.github.io/repositorio
```

#### Netlify
```bash
1. Arrastrar carpeta WebGL_Build a netlify.com
2. Configurar redirects si es necesario
3. Obtener URL personalizada
```

#### Vercel
```bash
1. Instalar Vercel CLI: npm i -g vercel
2. cd WebGL_Build && vercel
3. Seguir instrucciones de despliegue
```

### Opción 3: Hosting Comercial
- **Recomendado para producción**
- Asegurar soporte para archivos .unityweb
- Configurar compresión GZIP
- Habilitar HTTPS

## ⚙️ Configuración del Servidor

### Headers HTTP Requeridos
```apache
# .htaccess para Apache
<IfModule mod_mime.c>
    AddType application/octet-stream .unityweb
</IfModule>

<IfModule mod_rewrite.c>
    RewriteEngine On
    RewriteCond %{HTTP:Accept-Encoding} gzip
    RewriteCond %{REQUEST_FILENAME}\.gz -s
    RewriteRule ^(.*)\.unityweb$ $1\.unityweb\.gz [QSA]
    
    RewriteRule \.unityweb\.gz$ - [T=application/octet-stream,E=no-gzip:1]
</IfModule>
```

### Nginx Configuration
```nginx
location ~ \.unityweb$ {
    gzip_static on;
    add_header Content-Encoding gzip;
    default_type application/octet-stream;
}
```

## 🔍 Optimizaciones de Rendimiento

### 1. Compresión de Assets
```csharp
// En Unity, configurar:
- Texturas: Compressed, Max Size 1024
- Audio: Compressed, Quality 70%
- Modelos: Optimize Mesh ✓
```

### 2. Code Stripping
```
Player Settings → Publishing Settings:
- Managed Stripping Level: High
- Strip Engine Code: ✓ (si no usas funciones específicas)
```

### 3. Carga Asíncrona
```csharp
// Ya implementado en DataManager.cs
yield return StartCoroutine(LoadAllDataAsync());
```

## 📱 Compatibilidad Móvil

### Configuración Responsive
```css
/* Ya incluido en index.html */
@media (max-width: 768px) {
    #unityContainer {
        width: 100% !important;
        height: 70vh !important;
    }
}
```

### Touch Controls
- Joystick virtual automáticamente habilitado en móviles
- Botones de acción adaptativos
- Gestos táctiles configurados

## 🐛 Solución de Problemas

### Error: "Unable to parse Build/AltarDeAlmas.framework.js.unityweb"
```bash
Solución: Verificar que el servidor soporte archivos .unityweb
Configurar MIME types correctamente
```

### Error: "The code execution cannot proceed"
```bash
Solución: Habilitar WebAssembly en el navegador
Verificar que no hay bloqueadores de contenido
```

### Rendimiento Lento
```bash
Solución: 
1. Reducir calidad gráfica en Unity
2. Optimizar texturas y audio
3. Usar servidor con compresión GZIP
```

### Problemas de Audio
```bash
Solución:
1. Verificar que audio esté comprimido
2. Implementar user gesture para iniciar audio
3. Usar AudioContext API si es necesario
```

## 📊 Métricas de Rendimiento

### Objetivos de Rendimiento
- **Tiempo de carga inicial**: < 10 segundos
- **FPS objetivo**: 30 FPS estables
- **Uso de memoria**: < 512 MB
- **Tamaño de descarga**: < 50 MB

### Herramientas de Monitoreo
```javascript
// Incluir en index.html para métricas
console.log('Memoria usada:', performance.memory.usedJSHeapSize / 1024 / 1024, 'MB');
console.log('FPS:', 1000 / deltaTime);
```

## 🔒 Consideraciones de Seguridad

### HTTPS Requerido
- Muchas APIs web requieren HTTPS
- Necesario para PWA features
- Recomendado para producción

### CORS Configuration
```javascript
// Si necesitas cargar recursos externos
Access-Control-Allow-Origin: *
Access-Control-Allow-Methods: GET, POST
```

## 📈 Analytics y Tracking

### Google Analytics (Opcional)
```html
<!-- Añadir a index.html -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_TRACKING_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_TRACKING_ID');
</script>
```

## ✅ Checklist de Despliegue

- [ ] Build de Unity completado sin errores
- [ ] Archivos .unityweb se cargan correctamente
- [ ] Audio funciona en todos los navegadores
- [ ] Controles táctiles funcionan en móviles
- [ ] Rendimiento aceptable en dispositivos objetivo
- [ ] Contenido cultural validado
- [ ] Tutorial funciona correctamente
- [ ] Sistema de guardado persiste datos
- [ ] Todas las transiciones son suaves
- [ ] No hay errores en consola del navegador

## 🎯 Próximos Pasos

1. **Testing**: Probar en múltiples dispositivos y navegadores
2. **Feedback**: Recopilar comentarios de usuarios beta
3. **Optimización**: Ajustar rendimiento basado en métricas
4. **Contenido**: Añadir más estados mexicanos si es necesario
5. **Localización**: Considerar traducción a otros idiomas

---

¡El juego está listo para compartir la rica cultura mexicana del Día de Muertos con el mundo! 🌺💀🎮