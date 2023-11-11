FROM ubuntu:latest as builder

WORKDIR /builder

RUN apt-get update -y && \
    apt-get install -y \
    openjdk-17-jdk \
    maven

COPY pom.xml .
COPY modules ./modules/
COPY application ./application/
COPY calculation-service ./calculation-service/

RUN mvn package -DskipTests

FROM openjdk:17-alpine as runner

COPY --from=builder "/builder/application/target/application-0.1.0.jar" application.jar
COPY --from=builder "/builder/calculation-service/target/calculation-service-0.1.0.jar" calculation.jar
