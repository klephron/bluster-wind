#!/bin/sh

docker volume create --opt type=none --opt device=/var/bluster/registry --opt o=bind registry-data
