IMAGE ?= vpbx/moqit
TAG   ?= latest

.PHONY: docker-build docker-push

docker-build:
	docker build -f deploy/Dockerfile -t $(IMAGE):$(TAG) .

docker-push: docker-build
	docker push $(IMAGE):$(TAG)
