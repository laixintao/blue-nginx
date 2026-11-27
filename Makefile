VERSION=0.2.0
PLATFORM=linux/amd64

build-image:
	docker build --platform $(PLATFORM) -t laixintao/blue-nginx:$(VERSION)-ubuntu-24.04 .

build: build-image
	mkdir -p bin
	docker run --rm --platform $(PLATFORM) -v $(PWD)/bin:/nginx-build/bin laixintao/blue-nginx:$(VERSION)-ubuntu-24.04

build-image-ubuntu-20.04:
	docker build --platform $(PLATFORM) --build-arg ubuntu_version=20.04 -t laixintao/blue-nginx:$(VERSION)-ubuntu-20.04 .

build-ubuntu-20.04: build-image-ubuntu-20.04
	mkdir -p bin-ubuntu-20.04
	docker run --rm --platform $(PLATFORM) -v $(PWD)/bin-ubuntu-20.04:/nginx-build/bin laixintao/blue-nginx:$(VERSION)-ubuntu-20.04

.PHONY: build build-image build-ubuntu-20.04 build-image-ubuntu-20.04
