FROM ubuntu:latest as builder

WORKDIR /builder

RUN apt-get update -y && \
    apt-get install -y \
    openjdk-17-jdk \
    maven

COPY pom.xml .
COPY modules ./modules
COPY application ./application
COPY calculation-service ./calculation-service

RUN mvn -amd --projects modules,application -DskipTests package


FROM openjdk:17-alpine as runner

COPY --from=builder "/builder/application/target/application-0.1.0.jar" application.jar

CMD ["java", "-jar", "application.jar"]

