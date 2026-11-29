FROM golang:1.26-alpine AS builder

WORKDIR /app

# Сначала копируем файлы зависимостей
COPY go.mod go.sum ./

# Скачиваем зависимости
RUN go mod download

# Теперь копируем весь остальной код
COPY . .

# Собираем бинарный файл
RUN go build -o /app/tracker .

# Финальный образ (легковесный)
FROM alpine:latest
RUN apk --no-cache add ca-certificates
WORKDIR /root/
COPY --from=builder /app/tracker .
CMD ["./tracker"]