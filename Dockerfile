# syntax=docker/dockerfile:1

FROM maven:3.9.16-eclipse-temurin-8 AS build
WORKDIR /src
COPY pom.xml .
RUN mvn -B -DskipTests dependency:go-offline
COPY src ./src
RUN mvn -B -DskipTests package

FROM tomcat:9.0.124-jdk8-temurin
RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/* \
    && rm -rf /usr/local/tomcat/webapps/* \
    && groupadd --system app \
    && useradd --system --gid app --home-dir /usr/local/tomcat --shell /usr/sbin/nologin app

COPY --from=build --chown=app:app /src/target/datch-auction-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war
RUN chown -R app:app /usr/local/tomcat

USER app
ENV CATALINA_OPTS="-Dfile.encoding=UTF-8"
EXPOSE 8080
CMD ["catalina.sh", "run"]
