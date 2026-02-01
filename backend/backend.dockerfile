FROM ubuntu:latest as builder

WORKDIR /builder

RUN apt-get update -y && \
    apt-get install -y \
    openjdk-17-jdk \
    maven

COPY pom.xml .
COPY modules ./modules/
COPY application ./application/

RUN mvn package -DskipTests

FROM openjdk:17-alpine as runner

COPY --from=builder "/builder/application/target/application-*.jar" application.jar
