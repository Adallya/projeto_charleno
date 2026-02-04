# Recados App

Este projeto é um aplicativo de Recados (estilo Twitter) feito com Flutter e FastAPI.

## Estrutura do Projeto

- `backend/`: Código fonte da API (FastAPI)
- `lib/`: Código fonte do Frontend (Flutter)
- `docker-compose.yml`: Orquestração dos serviços (Postgres + Backend)

## Como Rodar

### 1. Pré-requisitos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) instalado e rodando

### 2. Backend (FastAPI + Postgres)

Para rodar o backend e o banco de dados:

```bash
docker-compose up --build
```

Isso irá iniciar:
- **Banco de Dados Postgres** na porta `5432`
- **PGAdmin** (Interface do banco) na porta `5050`
- **API Backend** na porta `8000`

Você pode acessar a documentação da API em: [http://localhost:8000/docs](http://localhost:8000/docs)

### 3. Frontend (Flutter)

Em um novo terminal, na pasta raiz do projeto:

```bash
# Baixar dependências
flutter pub get

# Rodar o app
flutter run
```

### Notas Importantes

- **Android Emulator**: O app já está configurado para usar `10.0.2.2` quando rodando no emulador Android para acessar o backend local.
- **Web / iOS / Windows**: O app usa `localhost`.

## Desenvolvimento

Para editar o backend:
- O código do backend está em `./backend`.
- O Docker está configurado com "working directory" mapeado, mas para hot-reload funcionar perfeitamente com alterações de dependências, pode ser necessário rebuildar o container.
