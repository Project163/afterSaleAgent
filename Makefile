APP_NAME := after-sales-agent
API_MAIN := ./apps/api

.PHONY: help run test test-race fmt vet check build clean

help:
	@echo "Available commands:"
	@echo "  make run        Run API server"
	@echo "  make test       Run all tests"
	@echo "  make test-race  Run tests with race detector"
	@echo "  make fmt        Format Go code"
	@echo "  make vet        Run go vet"
	@echo "  make check      Run fmt, vet and tests"
	@echo "  make build      Build API binary"
	@echo "  make clean      Remove build artifacts"

run:
	go run $(API_MAIN)

test:
	go test ./...

fmt:
	go fmt ./...

vet:
	go vet ./...

check: fmt vet test

build:
	mkdir -p bin
	go build -o bin/$(APP_NAME) $(API_MAIN)

clean:
	rm -rf bin