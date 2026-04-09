#!/bin/bash

CONTAINER_NAME=interview-helper-mariadb

if docker ps | grep -q $CONTAINER_NAME; then
  echo "Stopping container $CONTAINER_NAME..."
  docker stop $CONTAINER_NAME
  echo "Container stopped."
else
  echo "Container $CONTAINER_NAME is not running."
fi
