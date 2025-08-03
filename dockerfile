# Use Maven to build the app
FROM maven:3.8.1-openjdk-8 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

# Use JDK base image to run the jar
FROM openjdk:8-jdk-alpine
WORKDIR /app
COPY --from=build /app/target/bookstore-spring-boot-demo-0.0.1-SNAPSHOT.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]
