# === Stage 1: Build the JAR using Maven ===
FROM maven:3.9.4-eclipse-temurin-17 AS builder

# Set working directory inside container
WORKDIR /workspace

# Copy source code
COPY . .

# Build the application (skip tests for speed)
RUN mvn -B -DskipTests package

# === Stage 2: Run the JAR in a lightweight runtime image ===
FROM eclipse-temurin:17-jre-jammy

# Working directory inside runtime container
WORKDIR /app

# Copy only the JAR from the builder stage
COPY --from=builder /workspace/target/HelloWorld-0.0.1-SNAPSHOT.jar app.jar

# Expose Spring Boot default port
EXPOSE 8080

# Run the JAR
ENTRYPOINT ["java","-jar","/app/app.jar"]



## Use official Java runtime
#FROM eclipse-temurin:17-jdk
#
## Set working dir
#WORKDIR /app
#
## Copy project JAR (make sure it's built first with mvn clean package)
#COPY target/HelloWorld-0.0.1-SNAPSHOT.jar app.jar
#
## Run the jar
#ENTRYPOINT ["java", "-jar", "app.jar"]
#
## Expose port 8080
#EXPOSE 8080
