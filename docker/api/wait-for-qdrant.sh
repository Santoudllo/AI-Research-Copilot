#!/bin/sh

echo "Waiting for Qdrant..."

until curl -s http://qdrant:6333/healthz >/dev/null
do
    sleep 2
done

echo "Qdrant ready."