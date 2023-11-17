FROM openjdk:17-alpine

COPY "application/target/application-*.jar" application.jar
COPY "calculation-service/target/calculation-service-*.jar" calculation.jar
