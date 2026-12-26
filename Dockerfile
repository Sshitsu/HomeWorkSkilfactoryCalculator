FROM eclipse-temurin:21-jdk AS build
WORKDIR /build
COPY src/Main.java .
RUN javac -encoding UTF-8 -d classes Main.java \
    && jar --create --file calculator.jar --main-class Main -C classes .

FROM eclipse-temurin:21-jre AS runtime
WORKDIR /app
COPY --from=build /build/calculator.jar .
USER 10001:10001
ENTRYPOINT ["java", "-jar", "/app/calculator.jar"]
