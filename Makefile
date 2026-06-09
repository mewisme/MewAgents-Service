.PHONY: help build test vet fmt check tag

.DEFAULT_GOAL := help

help:
	@echo "Mew Agents Service"
	@echo ""
	@echo "  make build   Build mewagents binary"
	@echo "  make test    Run all Go tests"
	@echo "  make vet     Run go vet"
	@echo "  make fmt     Run gofmt -w"
	@echo "  make check   fmt + vet + test"
	@echo "  make tag     Tag release (VERSION=v0.0.6)"

build:
	go build -ldflags="-s -w" -o mewagents ./cmd/mewagents

test:
	go test ./...

vet:
	go vet ./...

fmt:
	gofmt -w .

check: fmt vet test

tag:
ifndef VERSION
	$(error VERSION is required, e.g. make tag VERSION=v0.0.6)
endif
	git tag $(VERSION)
	@echo "Tagged $(VERSION). Push with:"
	@echo "  git push origin $(VERSION)"
