# 🚀 Inicio Rápido - Tu Configuración

## ✅ Estado Actual
- **Minikube:** ✅ Corriendo
- **Ingress:** ✅ Habilitado
- **Dashboard:** ✅ Habilitado
- **IP:** 192.168.49.2

## 🎯 Pasos para Desplegar

### Opción 1: Despliegue Automático (Recomendado)

```powershell
# 1. Abrir PowerShell como Administrador
# 2. Navegar al directorio del proyecto
cd "C:\Users\VonGoethe\Documents\git\Kubernetes_publicaciones\Pry_Distribuidas_Microservicios-main"

# 3. Ejecutar el script de despliegue
.\k8s\deploy.ps1
```

### Opción 2: Despliegue Manual

```powershell
# 1. Construir imágenes
docker build -t eureka-server:latest ./ms-eureka-server/
docker build -t api-gateway:latest ./ms-api-gateway/
docker build -t ms-publicaciones:latest ./ms-publicaciones/
docker build -t ms-catalogo:latest ./ms-catalogo/
docker build -t ms-notificaciones:latest ./notificaciones/
docker build -t ms-sincronizacion:latest ./sincronizacion/

# 2. Aplicar manifiestos
kubectl apply -f k8s/

# 3. Configurar hosts (como Administrador)
.\k8s\configure-hosts.ps1
```

## 🌐 URLs de Acceso

Una vez desplegado, accede a:

- **🔍 Eureka Dashboard:** http://eureka.local:8761
- **🚪 API Gateway:** http://api.local:80
- **📚 Publicaciones:** http://publicaciones.local:80
- **📖 Catálogo:** http://catalogo.local:80
- **🔔 Notificaciones:** http://notificaciones.local:80
- **⏰ Sincronización:** http://sincronizacion.local:80

## 🔍 Verificar Estado

```powershell
# Ver pods
kubectl get pods -n app-publicaciones-ns

# Ver services
kubectl get services -n app-publicaciones-ns

# Ver ingress
kubectl get ingress -n app-publicaciones-ns

# Dashboard de Kubernetes
minikube dashboard
```

## 🚨 Si algo no funciona

```powershell
# Ver logs de un pod
kubectl logs -f <pod-name> -n app-publicaciones-ns

# Describir un pod
kubectl describe pod <pod-name> -n app-publicaciones-ns

# Eliminar todo y empezar de nuevo
kubectl delete -f k8s/
```

## 📱 Comandos Útiles

```powershell
# Ver todos los recursos
kubectl get all -n app-publicaciones-ns

# Escalar un servicio
kubectl scale deployment ms-publicaciones --replicas=3 -n app-publicaciones-ns

# Acceder a un pod
kubectl exec -it <pod-name> -n app-publicaciones-ns -- /bin/bash
```

¡Listo para desplegar! 🎉 