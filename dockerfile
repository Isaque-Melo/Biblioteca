# Etapa 1: Build (Compilação)
FROM eclipse-temurin:17-jdk-alpine AS build
WORKDIR /app

# Copia os arquivos de dependência
COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .

# Dá permissão de execução ao mvnw e baixa dependências (para cache)
RUN chmod +x mvnw
RUN ./mvnw dependency:go-offline

# Copia o código fonte e compila
COPY src src
RUN ./mvnw clean package -DskipTests

# Etapa 2: Runtime (Execução)
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copia o JAR gerado na etapa anterior
COPY --from=build /app/target/*.jar app.jar

# Expõe a porta definida no application.properties
EXPOSE 8081

# Comando para rodar
ENTRYPOINT ["java", "-jar", "app.jar"]