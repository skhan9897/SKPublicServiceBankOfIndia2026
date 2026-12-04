# Build Stage using Maven with OpenJDK 17
FROM maven:3.9.2-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Runtime Stage using Apache Tomcat 9
FROM tomcat:9.0-jdk17-temurin
LABEL maintainer="SK Public Service Bank of India DevOps"

# Remove default Tomcat apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy packaged WAR file to Tomcat webapps
COPY --from=build /app/target/SKPublicServiceBankOfIndia.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["sh", "-c", "sed -i \"s/8080/${PORT:-8080}/g\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
