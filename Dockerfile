# Build stage
FROM golang:1.27.4-bookworm AS builder

WORKDIR /app

# Dependências nativas mínimas para compilar o Fyne no Linux
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libgl1-mesa-dev \
    libx11-dev \
    libxcursor-dev \
    libxrandr-dev \
    libxinerama-dev \
    libxi-dev \
    libxxf86vm-dev \
    libxext-dev \
    libxfixes-dev \
    libxrender-dev \
    libxkbcommon-dev \
    libwayland-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Dependências Go
COPY go.mod go.sum ./
RUN go mod download

# Código-fonte
COPY . .

# Compilação
RUN CGO_ENABLED=1 \
    go build -trimpath \
    -ldflags="-s -w" \
    -o /app/sure-video ./cmd

# Resultado
FROM debian:bookworm-slim AS artifact

RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 \
    libx11-6 \
    libxcursor1 \
    libxrandr2 \
    libxinerama1 \
    libxi6 \
    libxxf86vm1 \
    libxext6 \
    libxfixes3 \
    libxrender1 \
    libxkbcommon0 \
    libwayland-client0 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /app/sure-video /usr/local/bin/sure-video

ENTRYPOINT ["/usr/local/bin/sure-video"]
