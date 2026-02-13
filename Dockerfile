# Use OpenJDK base image
FROM openjdk:17-jdk-slim

# Create app directory
WORKDIR /app

# Copy source code
COPY src/HelloWorldServer.java .

# Compile
RUN javac HelloWorldServer.java

# Expose port 8084
EXPOSE 8084

# Run application
CMD ["java", "HelloWorldServer"]
