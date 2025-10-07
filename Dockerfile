# ---- Stage 1: Build the application using Maven ----
# Dùng Maven + JDK 21 để build
FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

# Copy file cấu hình Maven
COPY pom.xml .

# Copy source code
COPY src ./src

# Build ứng dụng WAR
RUN mvn clean package -Dmaven.test.skip=true

# ---- Stage 2: Run the application in Jetty ----
# Sử dụng Jetty (hỗ trợ Servlet/JSP)
FROM jetty:11-jdk21

# Xóa webapp mặc định
RUN rm -rf /var/lib/jetty/webapps/*

# Copy file WAR vào Jetty (ROOT.war để chạy ở "/")
COPY --from=build /app/target/*.war /var/lib/jetty/webapps/ROOT.war

# Expose port 8080
EXPOSE 8080

# Jetty đã có ENTRYPOINT sẵn: java -jar /usr/local/jetty/start.jar
