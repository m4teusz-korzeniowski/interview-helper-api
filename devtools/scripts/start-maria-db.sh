#!/bin/bash

CONTAINER_NAME=interview-helper-mariadb
DB_NAME=interview_helper
DB_USER=interview_helper_app
DB_PASS=pass1234
ROOT_PASS=root
IMAGE_NAME=mariadb:latest

if [ "$(docker ps -aq -f name=^/${CONTAINER_NAME}$)" ]; then
    echo "Kontener $CONTAINER_NAME już istnieje."

    if [ ! "$(docker ps -q -f name=^/${CONTAINER_NAME}$)" ]; then
        echo "Uruchamianie zatrzymanego kontenera $CONTAINER_NAME..."
        docker start $CONTAINER_NAME
    else
        echo "Kontener $CONTAINER_NAME jest już uruchomiony."
    fi
    echo "Czekanie na gotowość bazy danych..."
    until docker exec $CONTAINER_NAME mariadb --protocol=TCP -u root -p$ROOT_PASS -e "SELECT 1" >/dev/null 2>&1; do
      echo -n "."
      sleep 2
    done
    echo -e "\nBaza danych jest gotowa."
else
    echo "Tworzenie i uruchamianie nowego kontenera $CONTAINER_NAME..."
    docker run --name $CONTAINER_NAME \
      -e MARIADB_ROOT_PASSWORD=$ROOT_PASS \
      -e MARIADB_DATABASE=$DB_NAME \
      -e MARIADB_USER=$DB_USER \
      -e MARIADB_PASSWORD=$DB_PASS \
      -p 3306:3306 \
      -d $IMAGE_NAME

    echo "Czekanie na gotowość bazy danych..."
    until docker exec $CONTAINER_NAME mariadb --protocol=TCP -u root -p$ROOT_PASS -e "SELECT 1" >/dev/null 2>&1; do
      echo -n "."
      sleep 2
    done
    echo -e "\nBaza danych jest gotowa."
fi

echo "Weryfikacja bazy danych i uprawnień użytkownika..."
docker exec $CONTAINER_NAME mariadb --protocol=TCP -u root -p$ROOT_PASS -e "
CREATE DATABASE IF NOT EXISTS \`$DB_NAME\`;
CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASS';
GRANT ALL PRIVILEGES ON \`$DB_NAME\`.* TO '$DB_USER'@'%';
FLUSH PRIVILEGES;
"

echo "Skrypt zakończony. Kontener pracuje w tle."
