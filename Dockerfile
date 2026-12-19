# Compiles every .java file in the project and runs one main class.
# Usage: docker build -t javasample . && docker run --rm javasample [MainClass]
FROM eclipse-temurin:21-jdk
WORKDIR /app
COPY . .
RUN mkdir out && javac -d out $(find . -name "*.java")
ENTRYPOINT ["java", "-cp", "out"]
CMD ["Demo"]
