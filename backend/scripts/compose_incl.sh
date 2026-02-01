#!/bin/bash

COMPOSE_FILES="docker-compose.dev.yml"
PROFILES="registry debug keycloak"

COMPOSE_FILES_F=""
PROFILES_F=""

for file in $COMPOSE_FILES; do
    COMPOSE_FILES_F="$COMPOSE_FILES_F-f $file "
done

for profile in $PROFILES; do
    PROFILES_F="$PROFILES_F--profile $profile "
done

DOCKER_COMPOSE="docker compose $COMPOSE_FILES_F $PROFILES_F"
