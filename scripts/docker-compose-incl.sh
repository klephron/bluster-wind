#!/bin/bash

COMPOSE_FILES="docker-compose.yml docker-compose.dev.yml docker-compose.ovrd.use-local.yml docker-compose.ovrd.backend-from-registry.yml"
PROFILES="calc app registry debug keycloak"

COMPOSE_FILES_F=""
PROFILES_F=""

for file in $COMPOSE_FILES; do
    COMPOSE_FILES_F="$COMPOSE_FILES_F-f $file "
done

for profile in $PROFILES; do
    PROFILES_F="$PROFILES_F--profile $profile "
done

DOCKER_COMPOSE="docker compose $COMPOSE_FILES_F $PROFILES_F"
