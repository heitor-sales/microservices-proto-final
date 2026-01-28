#!/bin/bash
GITHUB_USERNAME=heitor-sales
GITHUB_EMAIL=salesheitor01@gmail.com
RELEASE_VERSION=v1.0.0

echo "Instalando plugins..."
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
export PATH="$PATH:$(go env GOPATH)/bin"

# ==========================================
# PARTE 1: ORDER
# ==========================================
SERVICE_NAME=order
echo "Gerando código para: ${SERVICE_NAME}"
mkdir -p golang/${SERVICE_NAME}

protoc --go_out=./golang/${SERVICE_NAME} \
  --go_opt=paths=source_relative \
  --go-grpc_out=./golang/${SERVICE_NAME} \
  --go-grpc_opt=paths=source_relative \
  ./${SERVICE_NAME}/*.proto

# Entra na pasta, cria o módulo e SAI DE VOLTA (cd ../..)
cd golang/${SERVICE_NAME}
go mod init github.com/${GITHUB_USERNAME}/microservices-proto/golang/${SERVICE_NAME} || true
go mod tidy || true
cd ../.. 

# ==========================================
# PARTE 2: PAYMENT
# ==========================================
SERVICE_NAME=payment
echo "Gerando código para: ${SERVICE_NAME}"
mkdir -p golang/${SERVICE_NAME}

protoc --go_out=./golang/${SERVICE_NAME} \
  --go_opt=paths=source_relative \
  --go-grpc_out=./golang/${SERVICE_NAME} \
  --go-grpc_opt=paths=source_relative \
  ./${SERVICE_NAME}/*.proto

# Entra na pasta e cria o módulo
cd golang/${SERVICE_NAME}
go mod init github.com/${GITHUB_USERNAME}/microservices-proto/golang/${SERVICE_NAME} || true
go mod tidy || true

echo "Script finalizado"