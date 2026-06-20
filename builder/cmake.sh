#!/usr/bin/sh

cmake -B build -DGGML_CUDA=ON \
  -DCMAKE_CUDA_HOST_COMPILER=gcc-15 \
  -DGGML_CCACHE=OFF \
  -DGGML_NATIVE=OFF -DGGML_CUDA_FA_ALL_QUANTS=ON \
  -DGGML_BLAS=ON -DGGML_BLAS_VENDOR=OpenBLAS \
  -DGGML_LTO=ON \
  -DLLAMA_BUILD_TESTS=OFF \
  --fresh | tee build/configuration.log

cmake --build build --config Release -- -j8 | tee build/build.log
