FROM openjdk:17-jdk-slim

WORKDIR /app

# Copiar el archivo JAR del target
COPY target/*.jar app.jar

# Exponer el puerto
EXPOSE 8083

# Comando para ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"] 