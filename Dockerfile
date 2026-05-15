# Step 1: Build the application using Maven
FROM maven:3.8.5-openjdk-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package

# Step 2: Run the application inside Apache Tomcat
FROM tomcat:10.1-jdk17-temurin
WORKDIR /usr/local/tomcat

# Remove default Tomcat apps to speed up boot time
RUN rm -rf webapps/*

# Copy the built .war file from Step 1 into Tomcat's webapps folder as the main app (ROOT.war)
COPY --from=build /app/target/*.war webapps/ROOT.war

# Expose port 8080 for web traffic
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]