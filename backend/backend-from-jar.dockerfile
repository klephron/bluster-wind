FROM openjdk:17-alpine

COPY "application/target/application-*.jar" application.jar
