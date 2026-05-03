# Linkboard

A Rails 7.2 application for managing links and boards.

## Requirements

- Docker & Docker Compose
- Ruby 3.3
- PostgreSQL 16
- Redis 7

## Setup

1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd linkboard
   ```

2. Set up environment variables:
   ```bash
   cp .env.example .env
   ```

3. Build and start containers:
   ```bash
   docker-compose build
   docker-compose up -d
   ```

4. Create and migrate the database:
   ```bash
   docker-compose run web rails db:create
   docker-compose run web rails db:migrate
   ```

## Usage

- **Web Server**: http://localhost:3000
- **PostgreSQL**: localhost:5432
- **Redis**: localhost:6379

## Running Commands

```bash
# Rails console
docker-compose run web rails console

# Run tests
docker-compose run web rails test

# Database tasks
docker-compose run web rails db:reset
```

## Services

- **Web**: Rails application server
- **Sidekiq**: Background job processor
- **PostgreSQL**: Primary database
- **Redis**: Cache and job queue backend
