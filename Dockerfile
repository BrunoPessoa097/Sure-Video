# Build stage
FROM golang:1.27.4-alpine AS builder

WORKDIR /app

# Dependências Go
COPY go.mod go.sum ./
RUN go mod download

# Código-fonte
COPY . .

# Compilação
RUN CGO_ENABLED=0 \
    go build -trimpath \
    -ldflags="-s -w" \
    -o /app/sure-video ./cmd

# Resultado
FROM scratch AS artifact

COPY --from=builder /app/sure-video /sure-video

ENTRYPOINT ["/sure-video"]
