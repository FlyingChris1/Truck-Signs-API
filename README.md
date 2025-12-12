# Truck-Signs-API

A Django REST API for managing truck sign designs, images, and metadata.
This repository contains the backend service running inside a Docker container and designed to work together with a PostgreSQL database container

## Table of Contents

- [Prerequisites](#prerequisites)
- [Quickstart](#Quickstart)
- [Usage](#Usage)

## Prerequisites

- Docker engine
- Postgre SQL

## Quickstart

- Clone the repository

```bash
git clone https://github.com/FlyingChris1/Truck-Signs-API.git
cd Truck-Signs-API
```

- convert simple_env_config.env to .env

```bash
cd truck_signs_api/truck_signs_designs/settings
cp simple_env_config.env .env
```

- Edit the .env with your credentials & information

```bash
nano .env
```

- You need to fill following values

```bash
SECRET_KEY=
DOCKER_SECRET_KEY=

DB_NAME=
DB_USER=
DB_PASSWORD=
DB_HOST=
DB_PORT=

DOCKER_DB_NAME=
DOCKER_DB_USER=
DOCKER_DB_PASSWORD=
DOCKER_DB_HOST=
DOCKER_DB_PORT=
```

- build your docker image

```bash
docker build -t <Your_image_name> .
```

- Create your Docker-Network

```bash
docker network create <your_network_name>
```


- build your database-container

```bash
docker run -d \
  --name db \
  --network <your_network_name> \
  -e POSTGRES_DB=<DB_name> \
  -e POSTGRES_USER=<your_user> \
  -e POSTGRES_PASSWORD=<your_password> \
  -v truck_pgdata:/var/lib/postgresql/data \
  postgres:15
```

- build your django-container

```bash
docker run -d \
  --name web \
  --network <your_network_name> \
  --env-file truck_signs_api/truck_signs_designs/settings/.env \
  -p 8020:80 \
  <your_image_name>
```

- migrate your database

```bash
docker exec -it web python truck_signs_api/manage.py migrate
```

- Check if it is up and running

```bash
enter in your webbrowser
http://<your ip>:8020/admin
```

## Usage

- create superuser

```bash
docker exec -it web python truck_signs_api/manage.py createsuperuser
```

- restart Container

```bash
docker restart <container_id>
```

- stop Container

```bash
docker stop <container_id>
```

- Enter Container

```bash
docker  exec -it <container_id> bash
```

- Get Container logs

```bash
docker <container_id> logs
```
