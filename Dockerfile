# Use official Java runtime
FROM eclipse-temurin:17-jdk

# Set working dir
WORKDIR /app

# Copy project JAR (make sure it's built first with mvn clean package)
COPY target/HelloWorld-0.0.1-SNAPSHOT.jar app.jar

# Run the jar
ENTRYPOINT ["java", "-jar", "app.jar"]

# Expose port 8080
EXPOSE 8080
