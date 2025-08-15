# Start from a Java runtime
FROM eclipse-temurin:17-jdk

# Set working directory
WORKDIR /app

# Copy Maven project files
COPY pom.xml .
COPY src ./src

# Build the project
RUN ./mvnw dependency:go-offline || true
RUN apt-get update && apt-get install -y maven
RUN mvn package -DskipTests

# Run the JAR
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "target/springboot-docker-1.0.0.jar"]
