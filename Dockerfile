FROM golang:1.26.3-alpine3.23 AS builder

WORKDIR /app

COPY . .

# RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w" -o balbench .
RUN go build -o balbench .

FROM alpine:latest

WORKDIR /app

RUN apk add --no-cache ca-certificates

COPY --from=builder /app/balbench .

RUN adduser \
    --disabled-password \
    --gecos "" \
    --home "/nonexistent" \
    --shell "/sbin/nologin" \
    --no-create-home \
    --uid 10014 \
    choreo

USER 10014

EXPOSE 6969

ENTRYPOINT ["./balbench"]
