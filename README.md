# bluster-backend

## How to deploy application

### Environment variables

Servers and `docker-compose.yml` depends on environment variables:

```bash
export BL_SERVER_PORT=8097

export BL_SERVER_JWT_SECRET_KEY=404E635266556A586E3272357538782F413F4428472B4B6250645
export BL_SERVER_JWT_EXPIRATION=86400000 # day
export BL_SERVER_JWT_REFRESH_EXPIRATION=604800000 # 7 days

export BL_SERVER_POSTGRES_DATABASE=bluster
export BL_SERVER_POSTGRES_PORT=5432
export BL_SERVER_POSTGRES_USERNAME=postgres
export BL_SERVER_POSTGRES_PASSWORD=1234

export BL_SERVER_REDIS_PORT=6379

export BL_SERVER_MONGO_USERNAME=root
export BL_SERVER_MONGO_PASSWORD=1234
export BL_SERVER_MONGO_PORT=27017
export BL_SERVER_MONGO_DATABASE=bluster

export BL_SERVER_PGADMIN_PORT=5050
export BL_SERVER_PGADMIN_EMAIL=raj@nola.com
export BL_SERVER_PGADMIN_PASSWORD=admin

export BL_SERVER_MONGO_EXPRESS_PORT=8081
```

### `docker-compose.yml`

Start `docker-compose.yml`:

```
docker compose -f docker-compose-{build|local}.yml -f docker-compose.yml [--profile debug] up [-d]
```

* use `docker-compose-build.yml` when using built image with scripts inside
* use `docker-compose-local.yml` when want to mount scripts to image
* use `--profile debug` to start `mongo-express` and `pgadmin`

> Connection to running postgres container could be done with `docker exec -it <container_id> bash`

Watch logs:

```
docker compose -f docker-compose-{build|local}.yml -f docker-compose.yml [--profile debug] logs --follow *{service}
```

Stop everything:

```bash
docker compose -f docker-compose-{build|local}.yml -f docker-compose.yml [--profile debug] down [--volumes]
```

* use `--volumes` to remove persisted data

Debug:

* Pgadmin: [`http://localhost:5050`](http://localhost:5050)
* Mongo Express: [`http://localhost:8081`](http://localhost:8081)


### Application

Start an application with envvars set:

```bash
java -jar application/target/application-0.1.0.jar
```

Check:

* Swagger: [`http://localhost:8097/swagger-ui/index.html`](http://localhost:8097/swagger-ui/index.html)
