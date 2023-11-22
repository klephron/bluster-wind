#!/bin/bash

# if unset then all services
SERVICE=$1

DIR="$(dirname "$0")"
source $DIR/docker-compose-incl.sh

$DOCKER_COMPOSE rm -svf $SERVICE
$DOCKER_COMPOSE pull $SERVICE
$DOCKER_COMPOSE up -d $SERVICE
