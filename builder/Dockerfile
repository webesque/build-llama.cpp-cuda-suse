FROM registry.opensuse.org/opensuse/leap:15.6

# https://developer.download.nvidia.com/compute/cuda/repos/opensuse15/x86_64/D42D0685.pub
COPY nvidia.pub /tmp/nvidia.pub
RUN rpm --import /tmp/nvidia.pub && rm /tmp/nvidia.pub

RUN zypper addrepo "https://developer.download.nvidia.com/compute/cuda/repos/opensuse15/x86_64/cuda-opensuse15.repo"

RUN zypper --non-interactive update

RUN zypper --non-interactive install cuda-cudart-devel-13-0 cuda-driver-devel-13-0 cuda-nvml-devel-13-0 cuda-nvrtc-devel-13-0 cuda-sandbox-devel-13-0 cuda-nvcc-13-0 cuda-compiler-13-0

RUN zypper --non-interactive install gcc15 gcc15-c++ cmake libcurl-devel git
RUN zypper --non-interactive install libcublas-devel-13-0
# provides libcuda.so.1
RUN zypper --non-interactive install nvidia-compute-G06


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
