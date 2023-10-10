# bluster-backend

## How to deploy application

Set environment variables. As an example:

```bash
export BL_SERVER_DATASOURCE_DATABASE=bluster
export BL_SERVER_DATASOURCE_PORT=5432
export BL_SERVER_DATASOURCE_USERNAME=postgres
export BL_SERVER_DATASOURCE_PASSWORD=54321
export BL_SERVER_PORT=8097
export BL_SERVER_JWT_SECRET_KEY=404E6372B4B6250645367566B5970
export BL_SERVER_JWT_EXPIRATION=86400000
export BL_SERVER_JWT_REFRESH_EXPIRATION=604800000
```

* `USERNAME`, `PASSWORD` should match with `docker-compose.yml`

Start `docker-compose.yml`:

```bash
docker compose up [-d]
```

Create database as set in environment variable `BL_SERVER_DATASOURCE_DATABASE` for `postgres`:

```bash
psql -U postgres
> create database "bluster";
```

> Connection to running postgres container could be done with `docker exec -it <container_id> bash`

Start an application with envvars set:

```bash
java -jar application/target/application-0.1.0.jar
```

