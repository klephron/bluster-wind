# bluster-backend

## Deployment and operation using `docker-compose.yml`

### Environment variables

Servers and `docker-compose.yml` depends on environment variables:

```bash
BL_SERVER_APP_PORT=8097
BL_SERVER_APP_POSTGRES_HOST=localhost

BL_SERVER_CALC_PORT=8098
BL_SERVER_CALC_POSTGRES_HOST=localhost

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

Production envs:

```bash
SSL_PATH=/some/path
BL_SERVER_REGISTRY_PORT=5000
BL_SERVER_REGISTRY_UI_PORT=3000
```

Use script to source environment variables. If env file is `.env`:

```bash
source ./scripts/export_envs.sh .env
```

### Start

#### Local environment

```
docker compose \
    -f docker-compose.yml \
    -f docker-compose.local.yml \
    -f {docker-compose.ovrd.use-local.yml|docker-compose.ovrd.use-build.yml} \
    -f {docker-compose.ovrd.backend-from-jar|docker-compose.ovrd.backend.yml} \
    *{profiles} up [-d]
```

#### Dev server environment

```
docker compose \
    -f docker-compose.yml \
    -f docker-compose.dev.yml \
    -f docker-compose.ovrd.use-local.yml \
    -f docker-compose.ovrd.backend-from-registry.yml \
    *{profiles} \
    up [-d]
```

* use`--profile registry` to start `docker-registry`.

Profiles:

```
--profile app --profile debug --profile registry \
```

#### Profiles

* use `--profile debug` to start `mongo-express` and `pgadmin`
* use `--profile app` to start `application`
* use `--profile calc` to start `calculation-service`

#### Docker-compose overrides

* `docker-compose.ovrd.use-build.yml` - builds container with initdb files
* `docker-compose.ovrd.use-local.yml` - mounts initdb files to container

* `docker-compose.ovrd.backend.yml` - build project in docker container
* `docker-compose.ovrd.backend-from-jar.yml` - copy existing jar files to docker container
* `docker-compose.ovrd.backend-from-registry.yml` - download from registry

### Connection to running container

> Connection to running postgres container could be done with `docker exec -it <container_id> bash`

### Logs

```
docker compose *{*.yml} *{profiles} logs --follow *{service}
```

### Stop

```
docker compose *{*.yml} *{profiles} down [--volumes]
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

* Swagger: [`http://localhost:8097/swagger-ui/index.html`](http://localhost:8097/swagger-ui/index.html)
