#!/bin/bash

docker ps

echo ""

curl http://localhost:8000 || true

echo ""

curl http://localhost:6333 || true

echo ""

curl http://localhost:11434/api/tags || true