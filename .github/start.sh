#!/bin/bash

service docker start

su -c "/start-runner.sh $RUNNER_REPO $RUNNER_ACCESS_TOKEN" runner

