# Use a base image with Maven and JDK 21 for building
FROM maven:3.9.6-eclipse-temurin-21 AS build

# Set the working directory
WORKDIR /app

# Copy the Maven wrapper and pom.xml
COPY .mvn/ .mvn
COPY mvnw pom.xml ./

# Download dependencies to leverage Docker cache
RUN ./mvnw dependency:go-offline

# Copy the rest of the application source code
COPY src ./src

# Package the application, skipping tests
RUN ./mvnw package -DskipTests

# Use a smaller base image for the runtime
FROM eclipse-temurin:21-jre-jammy

# Set the working directory
WORKDIR /app

# Copy the JAR file from the build stage
# The JAR name is based on the artifactId and version in pom.xml
COPY --from=build /app/target/mvc-0.0.1-SNAPSHOT.jar app.jar

# Expose the port the application runs on (default for Spring Boot is 8080)
EXPOSE 8080

# Run the application

ENTRYPOINT ["java", "-jar", "-Dspring.ai.mcp.server.mode=stdio","-Dspring.ai.mcp.server.transport=STDIO", "app.jar"]
