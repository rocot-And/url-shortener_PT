FROM golang:1.27.5-bookworm

WORKDIR /app
COPY . .
RUN go build -o /url-shortener ./cmd/url-shortener

ENV CONFIG_PATH=config/local.yaml \
    HTTP_SERVER_ADDRESS=0.0.0.0:8082

EXPOSE 8082
CMD ["/url-shortener"]
