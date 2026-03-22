# Variables
PROJECT_ID := your-project-id
REGION := asia-northeast1
SERVICE_NAME := your-service-name
IMAGE_NAME := your-image-name
ARTIFACT_REPO := your-artifact-repo

.PHONY: build-all
build-all: build-tree build-json2csv build-screp build-provider

.PHONY: build-tree
build-tree:
	go build -o bin/tree ./cmd/tree

.PHONY: build-json2csv
build-json2csv:
	go build -o bin/json2csv ./cmd/json2csv

.PHONY: build-screp
build-screp:
	go build -o bin/screp ./cmd/screp

.PHONY: build-provider
build-provider:
	go build -o bin/provider ./cmd/provider

.PHONY: build-migrate
build-migrate:
	go build -o bin/migrate ./cmd/migrate

.PHONY: run-provider
run-provider:
	go run ./cmd/provider

.PHONY: migrate
migrate:
	go run ./cmd/migrate

.PHONY: test
test:
	go test ./...

# Docker (provider)
.PHONY: docker-build
docker-build:
	docker build -t $(IMAGE_NAME) .

.PHONY: docker-push
docker-push:
	docker push $(REGION)-docker.pkg.dev/$(PROJECT_ID)/$(ARTIFACT_REPO)/$(IMAGE_NAME)

.PHONY: deploy
deploy:
	gcloud run deploy $(SERVICE_NAME) \
		--image $(REGION)-docker.pkg.dev/$(PROJECT_ID)/$(ARTIFACT_REPO)/$(IMAGE_NAME) \
		--platform managed \
		--region $(REGION) \
		--allow-unauthenticated

.PHONY: clean
clean:
	rm -rf bin

.DEFAULT_GOAL := build-all
