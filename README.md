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

Add to docker-compose commands. Example:

```sh
docker compose --profile keycloak --profile debug up -d
```

### Start

#### Local environment

```sh
docker compose up [-d]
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
