# bluster-backend

## How to deploy application

Set environment variables. As an example:

```bash
export BL_SERVER_PORT=8097

export BL_SERVER_JWT_SECRET_KEY=404E635266556A586E3272357538782F413F4428472B4B6250645
export BL_SERVER_JWT_EXPIRATION=86400000 # day
export BL_SERVER_JWT_REFRESH_EXPIRATION=604800000 # 7 days

export BL_SERVER_POSTGRES_DATABASE=bluster
export BL_SERVER_POSTGRES_PORT=5432
export BL_SERVER_POSTGRES_USERNAME=postgres
export BL_SERVER_POSTGRES_PASSWORD=1234

export BL_SERVER_CLICKHOUSE_PORT=8123

export BL_SERVER_REDIS_PORT=6379
```

* `USERNAME`, `PASSWORD` should match with `docker-compose.yml`

Start `docker-compose.yml`:

```bash
docker compose up [-d]
```

Create database as set in environment variable `BL_SERVER_POSTGRES_DATABASE` for `postgres`:

```bash
psql -U postgres
> create database "bluster";
```

> Connection to running postgres container could be done with `docker exec -it <container_id> bash`

Start an application with envvars set:

```bash
java -jar application/target/application-0.1.0.jar
```

