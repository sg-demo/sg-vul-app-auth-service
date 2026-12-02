# syntax=docker/dockerfile:1
# Service: auth-service
# Owner: team-identity
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:17.0.21.1_2-jdk-noble
LABEL org.opencontainers.image.title="auth-service-dev"
ENV JAVA_TOOL_OPTIONS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005"
ENV SPRING_PROFILES_ACTIVE=local
WORKDIR /workspace
COPY . /workspace
RUN mkdir -p /workspace/.m2
EXPOSE 8081 5005
CMD ["sh","-c","./mvnw spring-boot:run"]
