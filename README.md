# bluster-backend

## Deployment and operation using `docker-compose.yml`

### Environment variables

Servers and `docker-compose.yml` depends on environment variables:

```bash
outdated
```

Production envs:

```bash
outdated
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
