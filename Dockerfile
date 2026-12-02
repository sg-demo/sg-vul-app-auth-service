# Service: auth-service
# Owner: team-identity
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/auth-service
FROM eclipse-temurin:17.0.21.1_2-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.21.1_2-jre-jammy
WORKDIR /opt/app
COPY --from=build /src/target/auth-service.jar /opt/app/auth-service.jar
USER 10001
EXPOSE 8081
ENTRYPOINT ["java","-jar","/opt/app/auth-service.jar"]
