#!/bin/bash

CONTAINER_NAME=interview-helper-mariadb
DB_NAME=interview_helper
DB_USER=interview_helper_app
DB_PASS=pass1234
ROOT_PASS=root
IMAGE_NAME=mariadb:latest

if [ "$(docker ps -aq -f name=^/${CONTAINER_NAME}$)" ]; then
    echo "$CONTAINER_NAME container already exists."

    if [ ! "$(docker ps -q -f name=^/${CONTAINER_NAME}$)" ]; then
        echo "Starting stopped container $CONTAINER_NAME..."
        docker start $CONTAINER_NAME
    else
        echo "Container $CONTAINER_NAME is already running."
    fi
    echo "Waiting for database to be ready..."
    until docker exec $CONTAINER_NAME mariadb --protocol=TCP -u root -p$ROOT_PASS -e "SELECT 1" >/dev/null 2>&1; do
      echo -n "."
      sleep 2
    done
    echo -e "\nDatabase is ready."
else
    echo "Creating and starting new container $CONTAINER_NAME..."
    docker run --name $CONTAINER_NAME \
      -e MARIADB_ROOT_PASSWORD=$ROOT_PASS \
      -e MARIADB_DATABASE=$DB_NAME \
      -e MARIADB_USER=$DB_USER \
      -e MARIADB_PASSWORD=$DB_PASS \
      -p 3306:3306 \
      -d $IMAGE_NAME

    echo "Waiting for database to be ready..."
    until docker exec $CONTAINER_NAME mariadb --protocol=TCP -u root -p$ROOT_PASS -e "SELECT 1" >/dev/null 2>&1; do
      echo -n "."
      sleep 2
    done
    echo -e "\nDatabase is ready."
fi

echo "Verifying database and user permissions..."
docker exec $CONTAINER_NAME mariadb --protocol=TCP -u root -p$ROOT_PASS -e "
CREATE DATABASE IF NOT EXISTS \`$DB_NAME\`;
CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASS';
GRANT ALL PRIVILEGES ON \`$DB_NAME\`.* TO '$DB_USER'@'%';
FLUSH PRIVILEGES;
"

echo "Script finished. Container is running in the background."
