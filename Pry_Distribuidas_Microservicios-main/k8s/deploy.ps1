# Script de despliegue completo para microservicios en minikube
# Ejecutar desde el directorio raíz del proyecto

Write-Host "🚀 Iniciando despliegue de microservicios en minikube..." -ForegroundColor Green

# Verificar que minikube esté corriendo
Write-Host "`n📋 Verificando estado de minikube..." -ForegroundColor Yellow
$minikubeStatus = minikube status --format=json | ConvertFrom-Json
if ($minikubeStatus.Host -ne "Running") {
    Write-Host "❌ Minikube no está corriendo. Iniciando..." -ForegroundColor Red
    minikube start --driver=docker
} else {
    Write-Host "✅ Minikube está corriendo" -ForegroundColor Green
}

# Habilitar addons necesarios
Write-Host "`n🔧 Habilitando addons necesarios..." -ForegroundColor Yellow
minikube addons enable ingress
minikube addons enable metrics-server

# Construir imágenes Docker
Write-Host "`n🐳 Construyendo imágenes Docker..." -ForegroundColor Yellow

$images = @(
    @{name="eureka-server"; path="./ms-eureka-server/"},
    @{name="api-gateway"; path="./ms-api-gateway/"},
    @{name="ms-publicaciones"; path="./ms-publicaciones/"},
    @{name="ms-catalogo"; path="./ms-catalogo/"},
    @{name="ms-notificaciones"; path="./notificaciones/"},
    @{name="ms-sincronizacion"; path="./sincronizacion/"}
)

foreach ($image in $images) {
    Write-Host "  Construyendo $($image.name)..." -ForegroundColor Cyan
    docker build -t $($image.name):latest $($image.path)
    if ($LASTEXITCODE -eq 0) {
        Write-Host "    ✅ $($image.name) construido exitosamente" -ForegroundColor Green
    } else {
        Write-Host "    ❌ Error construyendo $($image.name)" -ForegroundColor Red
        exit 1
    }
}

# Aplicar manifiestos de Kubernetes
Write-Host "`n⚙️ Aplicando manifiestos de Kubernetes..." -ForegroundColor Yellow

$manifests = @(
    "1namespace.yml",
    "2deployment-eureka.yml",
    "3service-eureka.yml",
    "3deployment-api-gateway.yml",
    "4service-api-gateway.yml",
    "4deployment-publicaciones.yml",
    "5service-publicaciones.yml",
    "5deployment-catalogo.yml",
    "6service-catalogo.yml",
    "6deployment-notificaciones.yml",
    "7service-notificaciones.yml",
    "7deployment-sincronizacion.yml",
    "8service-sincronizacion.yml",
    "4ingress.yml"
)

foreach ($manifest in $manifests) {
    Write-Host "  Aplicando $manifest..." -ForegroundColor Cyan
    kubectl apply -f "k8s/$manifest"
    if ($LASTEXITCODE -eq 0) {
        Write-Host "    ✅ $manifest aplicado exitosamente" -ForegroundColor Green
    } else {
        Write-Host "    ❌ Error aplicando $manifest" -ForegroundColor Red
        exit 1
    }
}

# Esperar a que los pods estén listos
Write-Host "`n⏳ Esperando a que los pods estén listos..." -ForegroundColor Yellow
kubectl wait --for=condition=ready pod -l app=eureka -n app-publicaciones-ns --timeout=300s
kubectl wait --for=condition=ready pod -l app=api-gateway -n app-publicaciones-ns --timeout=300s
kubectl wait --for=condition=ready pod -l app=ms-publicaciones -n app-publicaciones-ns --timeout=300s
kubectl wait --for=condition=ready pod -l app=ms-catalogo -n app-publicaciones-ns --timeout=300s
kubectl wait --for=condition=ready pod -l app=ms-notificaciones -n app-publicaciones-ns --timeout=300s
kubectl wait --for=condition=ready pod -l app=ms-sincronizacion -n app-publicaciones-ns --timeout=300s

# Mostrar estado final
Write-Host "`n📊 Estado final del despliegue:" -ForegroundColor Yellow
kubectl get pods -n app-publicaciones-ns
kubectl get services -n app-publicaciones-ns
kubectl get ingress -n app-publicaciones-ns

# Configurar archivo hosts
Write-Host "`n🌐 Configurando archivo hosts..." -ForegroundColor Yellow
& "$PSScriptRoot\configure-hosts.ps1"

Write-Host "`n🎉 ¡Despliegue completado exitosamente!" -ForegroundColor Green
Write-Host "`n📱 URLs de acceso:" -ForegroundColor Yellow
Write-Host "  🔍 Eureka Dashboard: http://eureka.local:8761" -ForegroundColor Cyan
Write-Host "  🚪 API Gateway: http://api.local:80" -ForegroundColor Cyan
Write-Host "  📚 Publicaciones: http://publicaciones.local:80" -ForegroundColor Cyan
Write-Host "  📖 Catálogo: http://catalogo.local:80" -ForegroundColor Cyan
Write-Host "  🔔 Notificaciones: http://notificaciones.local:80" -ForegroundColor Cyan
Write-Host "  ⏰ Sincronización: http://sincronizacion.local:80" -ForegroundColor Cyan

Write-Host "`n💡 Comandos útiles:" -ForegroundColor Yellow
Write-Host "  kubectl get pods -n app-publicaciones-ns" -ForegroundColor Gray
Write-Host "  kubectl logs -f <pod-name> -n app-publicaciones-ns" -ForegroundColor Gray
Write-Host "  minikube dashboard" -ForegroundColor Gray
Write-Host "  kubectl delete -f k8s/  # Para eliminar todo" -ForegroundColor Gray 