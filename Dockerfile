# Base Image
FROM eclipse-temurin:17-jdk

# Working Directory
WORKDIR /app

# Copy JAR from target folder
COPY target/eureka-server-0.0.1-SNAPSHOT.jar app.jar

# Eureka runs on port 8761
EXPOSE 8761

# Start Eureka Server
ENTRYPOINT ["java","-jar","app.jar"]