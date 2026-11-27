NGINX_VERSION ?= 1.31.10
PLATFORM ?= linux/amd64
IMAGE = laixintao/blue-nginx

# Usage: make build-ubuntu-24.04 / make build-ubuntu-20.04
# Image: $(IMAGE):<nginx_version>-ubuntu-<ubuntu_version>
# Binary: bin/nginx-<nginx_version>-ubuntu-<ubuntu_version>

build-image-ubuntu-%:
	docker build --platform $(PLATFORM) \
		--build-arg ubuntu_version=$* \
		--build-arg nginx_version=$(NGINX_VERSION) \
		-t $(IMAGE):$(NGINX_VERSION)-ubuntu-$* .

build-ubuntu-%: build-image-ubuntu-%
	rm -rf bin/.tmp-$* && mkdir -p bin/.tmp-$*
	docker run --rm --platform $(PLATFORM) -v $(PWD)/bin/.tmp-$*:/nginx-build/bin $(IMAGE):$(NGINX_VERSION)-ubuntu-$*
	mv bin/.tmp-$*/nginx bin/nginx-$(NGINX_VERSION)-ubuntu-$*
	rm -rf bin/.tmp-$*
	@echo built bin/nginx-$(NGINX_VERSION)-ubuntu-$*

.PHONY: build-image-ubuntu-% build-ubuntu-%
