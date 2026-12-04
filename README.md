# Projeto Biblioteca

API backend da aplicação Biblioteca, desenvolvida em Java 17 com Spring Boot e PostgreSQL. Este repositório fornece a API REST consumida pelo frontend Angular.

O backend utiliza a porta `8081` e se conecta ao PostgreSQL pelo banco `biblioteca_db`.

## Pré-requisitos

- Git
- Docker
- Docker Compose

Verifique as instalações:

```bash
git --version
docker --version
docker compose version
```

## Preparar os repositórios

Crie uma pasta principal e clone os repositórios com os nomes usados no exemplo abaixo:

```bash
mkdir sistema-biblioteca
cd sistema-biblioteca

git clone https://github.com/Isaque-Melo/biblioteca-backend.git
git clone https://github.com/Isaque-Melo/biblioteca-frontend.git
```

Na raiz de `sistema-biblioteca`, crie o arquivo `docker-compose.yml` com o conteúdo a seguir:

```yaml
services:
  db:
    image: postgres:15-alpine
    container_name: biblioteca-db
    environment:
      POSTGRES_DB: biblioteca_db
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres -d biblioteca_db"]
      interval: 5s
      timeout: 5s
      retries: 10
    restart: unless-stopped

  backend:
    build:
      context: ./biblioteca-backend
      dockerfile: Dockerfile
    container_name: biblioteca-api
    environment:
      SPRING_DATASOURCE_URL: jdbc:postgresql://db:5432/biblioteca_db
      SPRING_DATASOURCE_USERNAME: postgres
      SPRING_DATASOURCE_PASSWORD: postgres
      DB_USERNAME: postgres
      DB_PASSWORD: postgres
      SERVER_PORT: 8081
    ports:
      - "8081:8081"
    depends_on:
      db:
        condition: service_healthy
    restart: unless-stopped

  frontend:
    build:
      context: ./biblioteca-frontend
      dockerfile: Dockerfile
    container_name: biblioteca-ui
    ports:
      - "4200:80"
    depends_on:
      - backend
    restart: unless-stopped

volumes:
  postgres_data:
```

## Subir a aplicação

Na pasta `sistema-biblioteca`, onde está o arquivo `docker-compose.yml`, execute:

```bash
docker compose up -d --build
```

Na primeira execução, aguarde o PostgreSQL, o backend e o frontend ficarem prontos. Para acompanhar a inicialização:

```bash
docker compose logs -f
```

## Acessos

- Frontend: http://localhost:4200
- Swagger: http://localhost:8081/swagger-ui/index.html
- PostgreSQL: `localhost:5432`

## Banco de dados

- Banco: `biblioteca_db`
- Usuário: `postgres`
- Senha: `postgres`

Exemplo de conexão local:

```text
Host: localhost
Porta: 5432
Banco: biblioteca_db
Usuário: postgres
Senha: postgres
```

## Usuário administrador inicial

Na primeira inicialização, o backend cria o usuário administrador:

- E-mail: `admin@biblioteca.com`
- Senha: `admin123`

## Comandos Docker Compose

Iniciar os containers em segundo plano:

```bash
docker compose up -d
```

Criar ou atualizar as imagens e iniciar os containers:

```bash
docker compose up -d --build
```

Parar os containers:

```bash
docker compose stop
```

Parar e remover os containers e a rede:

```bash
docker compose down
```

Parar, remover containers e apagar os dados do PostgreSQL:

```bash
docker compose down -v
```

Reiniciar todos os serviços:

```bash
docker compose restart
```

Ver logs de todos os serviços:

```bash
docker compose logs
```

Acompanhar os logs em tempo real:

```bash
docker compose logs -f
```

Ver os logs de um serviço específico:

```bash
docker compose logs -f backend
docker compose logs -f frontend
docker compose logs -f db
```

Se sua instalação usa Docker Compose na sintaxe antiga, substitua `docker compose` por `docker-compose` nos comandos acima. Exemplo:

```bash
docker-compose up -d --build
docker-compose down
docker-compose restart
docker-compose logs -f
```

## Estrutura de diretórios

```text
sistema-biblioteca/
├── docker-compose.yml
├── biblioteca-backend/
│   ├── Dockerfile
│   ├── pom.xml
│   ├── mvnw
│   └── src/
└── biblioteca-frontend/
    ├── Dockerfile
    └── src/
```
