container-image:
	cd builder && docker build -t ghcr.io/webesque/build-llama.cpp-cuda-suse/builder:latest .

.PHONY: container-image
