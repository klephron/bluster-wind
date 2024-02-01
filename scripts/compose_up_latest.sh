#!/bin/bash

# if unset then all services
SERVICE=$@

DIR="$(dirname "$0")"
source $DIR/compose_incl.sh

$DOCKER_COMPOSE rm -svf $SERVICE
$DOCKER_COMPOSE pull $SERVICE
$DOCKER_COMPOSE up -d $SERVICE
