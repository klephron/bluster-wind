# bluster-backend

## How to deploy application

### Environment variables

Servers and `docker-compose.yml` depends on environment variables:

```bash
BL_SERVER_PORT=8097
BL_SERVER_HOST=localhost

BL_SERVER_JWT_SECRET_KEY=404E635266556A586E3272357538782F413F4428472B4B6250645
BL_SERVER_JWT_EXPIRATION=86400000 # day
BL_SERVER_JWT_REFRESH_EXPIRATION=604800000 # 7 days

BL_SERVER_POSTGRES_DATABASE=bluster
BL_SERVER_POSTGRES_PORT=5432
BL_SERVER_POSTGRES_USERNAME=postgres
BL_SERVER_POSTGRES_PASSWORD=1234

BL_SERVER_REDIS_PORT=6379

BL_SERVER_MONGO_USERNAME=root
BL_SERVER_MONGO_PASSWORD=1234
BL_SERVER_MONGO_PORT=27017
BL_SERVER_MONGO_DATABASE=bluster

BL_SERVER_PGADMIN_PORT=5050
BL_SERVER_PGADMIN_EMAIL=raj@nola.com
BL_SERVER_PGADMIN_PASSWORD=admin

BL_SERVER_MONGO_EXPRESS_PORT=8081
```

Use script to source environment variables. If env file is `.env`:

```bash
source ./scripts/export_envs.sh .env
```

### `docker-compose.yml`

Start `docker-compose.yml`:

```
docker compose -f docker-compose-{build|local}.yml -f docker-compose.yml [--profile debug] [--profile app-maven] up [-d]
```

* use `docker-compose-build.yml` when using built image with scripts inside
* use `docker-compose-local.yml` when want to mount scripts to image
* use `--profile debug` to start `mongo-express` and `pgadmin`
* use `--profile app-maven` to start and build `application`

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
