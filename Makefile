everything: container-image build package sign

build:
	cd llama.cpp && docker run --rm -v .:/source:z ghcr.io/webesque/build-llama.cpp-cuda-suse/builder:latest

package:
	tar -czvf build.tar.xz -C llama.cpp/build bin ../LICENSE ../build.log ../configuration.log ../../THIRD_PARTY_NOTICES

sign:
	ssh-keygen -Y sign -f ~/.ssh/id_ed25519 -n file build.tar.xz

container-image:
	cd builder && docker build -t ghcr.io/webesque/build-llama.cpp-cuda-suse/builder:latest .

pull-container:
	docker pull ghcr.io/webesque/build-llama.cpp-cuda-suse/builder:latest

.PHONY: build sign container-image pull-container
