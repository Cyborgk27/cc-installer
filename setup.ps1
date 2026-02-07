# --- CONFIGURACIÓN ---
$repoBack = "https://github.com/Cyborgk27/cc.backend.git"
$repoFront = "https://github.com/Cyborgk27/cc.frontend.git"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "   INSTALADOR AUTOMÁTICO CC-SYSTEM" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

# 1. Clonar Repositorios
if (!(Test-Path "backend")) {
    Write-Host "[i] Descargando Backend..." -ForegroundColor Gray
    git clone $repoBack backend
}
if (!(Test-Path "frontend")) {
    Write-Host "[i] Descargando Frontend..." -ForegroundColor Gray
    git clone $repoFront frontend
}

# 2. Detectar Motor de Contenedores
$engine = ""

if (Get-Command "docker" -ErrorAction SilentlyContinue) {
    $engine = "docker"
    Write-Host "[+] Motor detectado: Docker" -ForegroundColor Green
} 
elseif (Get-Command "podman" -ErrorAction SilentlyContinue) {
    $engine = "podman"
    Write-Host "[+] Motor detectado: Podman" -ForegroundColor Green
} 
else {
    Write-Host "[!] ERROR: No se encontró Docker ni Podman instalado." -ForegroundColor Red
    exit
}

# 3. Construir y Levantar
Write-Host "`n[+] Iniciando construcción de imágenes con $engine compose..." -ForegroundColor Yellow

# Ejecutamos el comando según el motor detectado
& $engine compose up --build -d

# Validar si el comando anterior falló
if ($LASTEXITCODE -ne 0) {
    Write-Host "[!] Hubo un error al levantar los contenedores." -ForegroundColor Red
    exit
}

# 4. Resumen
Write-Host "`n==========================================" -ForegroundColor Green
Write-Host "   DESPLIEGUE COMPLETADO EXITOSAMENTE" -ForegroundColor Green
Write-Host "   API Backend: http://localhost:5000"
Write-Host "   App Frontend: http://localhost:4200"
Write-Host "==========================================" -ForegroundColor Green

# Abrir el navegador automáticamente
Start-Process "http://localhost:4200"