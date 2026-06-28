FROM registry.opensuse.org/opensuse/leap:16

# https://news.opensuse.org/2024/06/12/new-NVIDIA-signing-key/
# https://developer.download.nvidia.com/compute/cuda/repos/suse16/x86_64/3A8B5622.pub
COPY nvidia.pub /tmp/nvidia.pub
RUN rpm --import /tmp/nvidia.pub && rm /tmp/nvidia.pub

RUN zypper --non-interactive install openSUSE-repos-Leap-NVIDIA && \
    zypper --non-interactive addrepo -f "https://developer.download.nvidia.com/compute/cuda/repos/suse16/x86_64/" cuda

RUN zypper --non-interactive install cuda-cudart-devel-13-3 cuda-driver-devel-13-3 cuda-nvml-devel-13-3 cuda-nvrtc-devel-13-3 cuda-sandbox-devel-13-3 cuda-nvcc-13-3 cuda-compiler-13-3 libcublas-devel-13-3 \
    gcc15 gcc15-c++ cmake libcurl-devel git
# provides libcuda.so.1
RUN zypper --non-interactive install nvidia-compute-G07


# https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md#blas-build
# "Building the program with BLAS support may lead to some performance improvements in prompt processing using batch
#  sizes higher than 32 (the default is 512). Using BLAS doesn't affect the generation performance."
#
RUN zypper --non-interactive install openblas-common-devel

WORKDIR /source

COPY cmake.sh /cmake.sh

ENV CC=/usr/bin/gcc-15
ENV CXX=/usr/bin/g++-15
ENV CUDACXX=/usr/local/cuda/bin/nvcc

CMD ["/cmake.sh"]
