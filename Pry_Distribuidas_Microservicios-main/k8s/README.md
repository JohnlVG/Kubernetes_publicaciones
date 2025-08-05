# 🚀 Despliegue de Microservicios en Kubernetes

Este directorio contiene todos los archivos necesarios para desplegar la aplicación de microservicios en Kubernetes.

## 📁 Estructura de Archivos

```
k8s/
├── 1namespace.yml                    # Namespace de la aplicación
├── 2deployment-eureka.yml           # Deployment del Eureka Server
├── 3deployment-api-gateway.yml      # Deployment del API Gateway
├── 3service-eureka.yml              # Service para Eureka
├── 4deployment-publicaciones.yml    # Deployment de Publicaciones
├── 4ingress.yml                     # Ingress para acceso externo
├── 4service-api-gateway.yml         # Service para API Gateway
├── 5deployment-catalogo.yml         # Deployment de Catálogo
├── 5service-publicaciones.yml       # Service para Publicaciones
├── 6deployment-notificaciones.yml   # Deployment de Notificaciones
├── 6service-catalogo.yml            # Service para Catálogo
├── 7deployment-sincronizacion.yml   # Deployment de Sincronización
├── 7service-notificaciones.yml      # Service para Notificaciones
├── 8service-sincronizacion.yml      # Service para Sincronización
├── hosts-example.txt                # Ejemplo de configuración hosts
└── README.md                        # Este archivo
```

## 🔧 Prerrequisitos

1. **Kubernetes Cluster** configurado (minikube, Docker Desktop, o cluster real)
2. **kubectl** instalado y configurado
3. **NGINX Ingress Controller** instalado
4. **Docker** para construir las imágenes

### ✅ Tu Configuración Actual
- **Cluster:** minikube v1.36.0
- **Kubernetes:** v1.33.1
- **Driver:** docker
- **IP:** 192.168.49.2
- **Ingress:** Habilitado ✅
- **Dashboard:** Habilitado ✅

## 📋 Pasos de Despliegue

### 1. Despliegue Automático (Recomendado)

```powershell
# Ejecutar como Administrador desde el directorio raíz del proyecto
.\k8s\deploy.ps1
```

### 2. Despliegue Manual

#### 2.1 Construir las Imágenes Docker

```bash
# Construir todas las imágenes
docker build -t eureka-server:latest ./ms-eureka-server/
docker build -t api-gateway:latest ./ms-api-gateway/
docker build -t ms-publicaciones:latest ./ms-publicaciones/
docker build -t ms-catalogo:latest ./ms-catalogo/
docker build -t ms-notificaciones:latest ./notificaciones/
docker build -t ms-sincronizacion:latest ./sincronizacion/
```

#### 2.2 Aplicar los Manifiestos de Kubernetes

```bash
# Aplicar todo el directorio
kubectl apply -f k8s/

# O aplicar archivo por archivo en orden:
kubectl apply -f k8s/1namespace.yml
kubectl apply -f k8s/2deployment-eureka.yml
kubectl apply -f k8s/3service-eureka.yml
kubectl apply -f k8s/3deployment-api-gateway.yml
kubectl apply -f k8s/4service-api-gateway.yml
kubectl apply -f k8s/4deployment-publicaciones.yml
kubectl apply -f k8s/5service-publicaciones.yml
kubectl apply -f k8s/5deployment-catalogo.yml
kubectl apply -f k8s/6service-catalogo.yml
kubectl apply -f k8s/6deployment-notificaciones.yml
kubectl apply -f k8s/7service-notificaciones.yml
kubectl apply -f k8s/7deployment-sincronizacion.yml
kubectl apply -f k8s/8service-sincronizacion.yml
kubectl apply -f k8s/4ingress.yml
```

#### 2.3 Verificar el Despliegue

```bash
# Verificar pods
kubectl get pods -n app-publicaciones-ns

# Verificar services
kubectl get services -n app-publicaciones-ns

# Verificar ingress
kubectl get ingress -n app-publicaciones-ns

# Verificar logs de un pod específico
kubectl logs -f <pod-name> -n app-publicaciones-ns
```

#### 2.4 Configurar Acceso Externo

#### Para Minikube:
```bash
# Habilitar ingress
minikube addons enable ingress

# Obtener IP
minikube ip
```

#### Para Docker Desktop:
```bash
# Verificar que ingress esté habilitado
kubectl get pods -n ingress-nginx
```

#### 2.5 Configurar Archivo Hosts

Editar el archivo hosts del sistema:

**Windows:** `C:\Windows\System32\drivers\etc\hosts`
**Linux/Mac:** `/etc/hosts`

Agregar las siguientes líneas (para tu configuración específica):

```
192.168.49.2 eureka.local
192.168.49.2 api.local
192.168.49.2 publicaciones.local
192.168.49.2 catalogo.local
192.168.49.2 notificaciones.local
192.168.49.2 sincronizacion.local
```

**O usar el script automático:**
```powershell
# Ejecutar como Administrador
.\k8s\configure-hosts.ps1
```

## 🌐 URLs de Acceso

Una vez configurado, podrás acceder a:

- **Eureka Server:** http://eureka.local:8761
- **API Gateway:** http://api.local:80
- **Publicaciones:** http://publicaciones.local:80
- **Catálogo:** http://catalogo.local:80
- **Notificaciones:** http://notificaciones.local:80
- **Sincronización:** http://sincronizacion.local:80

## 🔍 Comandos Útiles

```bash
# Ver todos los recursos
kubectl get all -n app-publicaciones-ns

# Describir un pod
kubectl describe pod <pod-name> -n app-publicaciones-ns

# Ejecutar comando en un pod
kubectl exec -it <pod-name> -n app-publicaciones-ns -- /bin/bash

# Ver logs de todos los pods
kubectl logs -l app=eureka -n app-publicaciones-ns

# Escalar un deployment
kubectl scale deployment ms-publicaciones --replicas=3 -n app-publicaciones-ns

# Eliminar todo
kubectl delete -f k8s/
```

## 🚨 Solución de Problemas

### Pods en estado Pending
```bash
kubectl describe pod <pod-name> -n app-publicaciones-ns
```

### Pods en estado CrashLoopBackOff
```bash
kubectl logs <pod-name> -n app-publicaciones-ns
```

### Ingress no funciona
```bash
kubectl get ingress -n app-publicaciones-ns
kubectl describe ingress publicaciones-ingress -n app-publicaciones-ns
```

### Verificar conectividad entre servicios
```bash
kubectl exec -it <pod-name> -n app-publicaciones-ns -- curl eureka-service:8761
```

## 📊 Monitoreo

```bash
# Ver métricas de recursos
kubectl top pods -n app-publicaciones-ns
kubectl top nodes

# Ver eventos del namespace
kubectl get events -n app-publicaciones-ns --sort-by='.lastTimestamp'
``` 