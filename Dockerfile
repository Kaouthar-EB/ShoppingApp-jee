# Stage 1: Build the application
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Run the application
FROM tomcat:10.1-jdk17
# Remove default apps
RUN rm -rf /usr/local/tomcat/webapps/*
# Copy the built WAR from the build stage
COPY --from=build /app/target/ShoppingApp.war /usr/local/tomcat/webapps/ShoppingApp.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
