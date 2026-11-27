
FROM mcr.microsoft.com/devcontainers/base:bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    fonts-dejavu-core \
    fonts-liberation \
    imagemagick \
    git \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*
