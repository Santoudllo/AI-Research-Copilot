#!/bin/bash

docker compose down -v

docker system prune -af

docker volume prune -f

docker compose up -d --build