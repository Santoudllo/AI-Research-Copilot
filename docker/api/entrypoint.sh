#!/bin/sh

set -e

echo ""
echo "======================================="
echo " AI TRAINING API"
echo "======================================="
echo ""

echo "Waiting for Ollama..."
/wait-for-ollama.sh

echo "Waiting for Qdrant..."
/wait-for-qdrant.sh

echo ""
echo "Infrastructure ready."
echo ""

exec tail -f /dev/null