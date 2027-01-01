PROTO_FILES := $(shell find proto -name '*.proto')

.PHONY: proto build vet test tidy run-wallet run-payment run-order

# Generate Go + gRPC code from every .proto under proto/
proto:
	protoc \
	  --go_out=. --go_opt=paths=source_relative \
	  --go-grpc_out=. --go-grpc_opt=paths=source_relative \
	  $(PROTO_FILES)

build:
	go build ./...

vet:
	go vet ./...

test:
	go test -race ./...

tidy:
	go mod tidy

run-wallet:
	go run ./cmd/wallet

run-payment:
	go run ./cmd/payment

run-order:
	go run ./cmd/order
