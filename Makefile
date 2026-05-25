everything: container-image build

build:
	cd llama.cpp && docker run --rm -v .:/source:z ghcr.io/webesque/build-llama.cpp-cuda-suse/builder:latest

container-image:
	cd builder && docker build -t ghcr.io/webesque/build-llama.cpp-cuda-suse/builder:latest .

pull-container:
	docker pull ghcr.io/webesque/build-llama.cpp-cuda-suse/builder:latest

.PHONY: container-image build
