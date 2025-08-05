# Script para configurar el archivo hosts para minikube
# Ejecutar como Administrador

Write-Host "Configurando archivo hosts para minikube..." -ForegroundColor Green

# Obtener la IP de minikube
$minikubeIP = minikube ip
Write-Host "IP de minikube: $minikubeIP" -ForegroundColor Yellow

# Ruta del archivo hosts
$hostsPath = "C:\Windows\System32\drivers\etc\hosts"

# Entradas a agregar
$hostEntries = @(
    "$minikubeIP eureka.local",
    "$minikubeIP api.local", 
    "$minikubeIP publicaciones.local",
    "$minikubeIP catalogo.local",
    "$minikubeIP notificaciones.local",
    "$minikubeIP sincronizacion.local"
)

# Verificar si las entradas ya existen
$existingContent = Get-Content $hostsPath
$entriesToAdd = @()

foreach ($entry in $hostEntries) {
    if ($existingContent -notcontains $entry) {
        $entriesToAdd += $entry
    } else {
        Write-Host "Entrada ya existe: $entry" -ForegroundColor Gray
    }
}

# Agregar nuevas entradas
if ($entriesToAdd.Count -gt 0) {
    try {
        Add-Content -Path $hostsPath -Value $entriesToAdd -Force
        Write-Host "Entradas agregadas exitosamente:" -ForegroundColor Green
        $entriesToAdd | ForEach-Object { Write-Host "  $_" -ForegroundColor Cyan }
    } catch {
        Write-Host "Error al escribir en el archivo hosts. Ejecutar como Administrador." -ForegroundColor Red
        Write-Host "Agregar manualmente estas líneas a $hostsPath:" -ForegroundColor Yellow
        $entriesToAdd | ForEach-Object { Write-Host "  $_" -ForegroundColor Cyan }
    }
} else {
    Write-Host "Todas las entradas ya están configuradas." -ForegroundColor Green
}

Write-Host "`nConfiguración completada!" -ForegroundColor Green
Write-Host "Ahora puedes acceder a:" -ForegroundColor Yellow
Write-Host "  Eureka: http://eureka.local:8761" -ForegroundColor Cyan
Write-Host "  API Gateway: http://api.local:80" -ForegroundColor Cyan
Write-Host "  Publicaciones: http://publicaciones.local:80" -ForegroundColor Cyan
Write-Host "  Catálogo: http://catalogo.local:80" -ForegroundColor Cyan
Write-Host "  Notificaciones: http://notificaciones.local:80" -ForegroundColor Cyan
Write-Host "  Sincronización: http://sincronizacion.local:80" -ForegroundColor Cyan 