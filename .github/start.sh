#!/bin/bash

service docker start

docker login --username ${RUNNER_REGISTRY_LOGIN} --password-stdin ${RUNNER_REGISTRY_PASSWORD}

su -c "~runner/start-runner.sh $RUNNER_REPO $RUNNER_ACCESS_TOKEN" runner

