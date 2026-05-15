FROM tomcat:10.1-jdk17-temurin
WORKDIR /usr/local/tomcat

# Clear default Tomcat apps
RUN rm -rf webapps/*

# Copy your local web application folder straight into Tomcat's deployment folder
# (Change "WebContent" to "web" or "src/main/webapp" depending on what your local folder is named)
COPY ./WebContent/ webapps/ROOT/

EXPOSE 8080
CMD ["catalina.sh", "run"]