# bluster-backend

## Deployment and operation using `docker-compose.yml`

### Environment variables

Override defaults. Can use helper script to source envvars:

```bash
source ./scripts/export_env.sh .env
```

### Profiles

* `--profile keycloak` - keycloak
* `--profile debug` - mongo express, pgadmin
* `--profile registry` - registry, registry ui
* `--profile application` - (local only) run application inside docker

Add to docker-compose commands. Example:

```sh
docker compose --profile keycloak --profile debug up -d
```

### Start

#### Local environment

```sh
docker compose build
docker compose up [-d]
```

> Build manually on updates to configuration files and scripts.

Environment variables for application service (default) to run locally:

```bash
BL_APP_POSTGRES_HOST=localhost

BL_APP_POSTGRES_USERNAME=backend
BL_APP_POSTGRES_PASSWORD=backend
BL_APP_POSTGRES_PORT=5432
BL_APP_POSTGRES_DATABASE=db_backend

BL_APP_REDIS_HOST=localhost
BL_APP_REDIS_PORT=6379

BL_APP_JWT_SECRET_KEY=404E635266556A586E3272357538782F413F4428472B4B6250645
BL_APP_JWT_EXPIRATION=86400000 # day
BL_APP_JWT_REFRESH_EXPIRATION=604800000 # week
BL_APP_PORT=8871

BL_APP_MONGO_DATABASE=db_backend
BL_APP_MONGO_USERNAME=backend
BL_APP_MONGO_PASSWORD=backend
BL_APP_MONGO_AUTH_DATABASE=admin
BL_APP_MONGO_HOST=localhost
BL_APP_MONGO_PORT=27017
```

#### Dev server environment

Very difficult. Contact devops.

```sh
docker compose -f docker-compose.dev.yml up [-d]
```

### Connection to running container

> Connection to running postgres container could be done with `docker exec -it <container_id> bash`

### Logs

```sh
docker compose logs [--follow]
```

### Stop

```sh
docker compose  down [--volumes]
```

* use `--volumes` to remove persisted data

## Debug

* Pgadmin: [`http://localhost:5050`](http://localhost:5050)
* Mongo Express: [`http://localhost:8081`](http://localhost:8081)

## Generation of openapi.yml file with api description

```bash
mvn clean install -DskipTests
```

> The file will appear in the `target` folder in the `application` module

## Start application without docker

Start an application with envvars set:

```bash
java -jar application/target/application-0.1.0.jar
```

Check:

* Swagger: [`http://localhost:8871/swagger-ui/index.html`](http://localhost:8871/swagger-ui/index.html)
