.PHONY: $(shell egrep -o ^[a-zA-Z_-]+: $(MAKEFILE_LIST) | sed 's/://')

include .env

build:
	@docker build \
	--build-arg WORKDIR=$(WORKDIR) \
	--build-arg GITHUB_REPO=$(GITHUB_REPO) \
	--build-arg CLONE_TARGET=$(CLONE_TARGET) \
	--build-arg KEY_PATH=$(KEY_PATH) \
	-t $(IMAGE_NAME) .

check:
	@docker exec $(CONTAINER_NAME) /bin/sh -c "ls -al $(CLONE_TARGET)"

check-all:
	@docker exec $(CONTAINER_NAME) /bin/sh -c "ls -alR $(CLONE_TARGET)"

clean:
	@docker stop $(CONTAINER_NAME) \
		&& docker rmi $(IMAGE_NAME)

clean-none:
	@docker rmi $(docker images -f "dangling=true")

dev:
	@make build && make run

in:
	@docker exec -it $(CONTAINER_NAME) /bin/sh

run:
	@docker run --detach --rm --privileged --name $(IMAGE_NAME) $(CONTAINER_NAME)
