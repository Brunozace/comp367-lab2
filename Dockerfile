FROM maven:3.9.9-eclipse-temurin-17 AS build

WORKDIR /app

# Only copy the pom first to leverage Docker layer caching for dependencies
COPY pom.xml .
RUN mvn -B -e -DskipTests dependency:go-offline

# Copy the full source and build the WAR
COPY src ./src
RUN mvn -B clean package

FROM tomcat:10.1-jdk17

# Remove default apps that come with Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the built WAR from the previous stage and deploy it as ROOT
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
