############################################################
# AI Training Bootcamp
# Santou AI Lab
############################################################

FROM python:3.11-slim

LABEL maintainer="Alimou Diallo - Santou AI Lab"

############################################################
# Environment
############################################################

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV UV_LINK_MODE=copy
ENV PATH="/root/.local/bin:${PATH}"

WORKDIR /workspace

############################################################
# System packages
############################################################

RUN apt-get update && apt-get install -y \
    curl \
    git \
    build-essential \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

############################################################
# Install uv
############################################################

RUN curl -LsSf https://astral.sh/uv/install.sh | sh

############################################################
# Install Python dependencies
############################################################

COPY pyproject.toml .
COPY uv.lock* .
COPY README.md .

RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync

############################################################
# Docker scripts
############################################################

COPY docker/api/entrypoint.sh /entrypoint.sh
COPY docker/api/wait-for-ollama.sh /wait-for-ollama.sh
COPY docker/api/wait-for-qdrant.sh /wait-for-qdrant.sh

RUN chmod +x /entrypoint.sh
RUN chmod +x /wait-for-ollama.sh
RUN chmod +x /wait-for-qdrant.sh

############################################################
# Workspace
############################################################

COPY . .

EXPOSE 8000

ENTRYPOINT ["/entrypoint.sh"]