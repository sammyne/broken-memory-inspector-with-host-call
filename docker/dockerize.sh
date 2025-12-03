#!/bin/bash

set -e

build_arg_opts="$build_arg_opts --build-arg WASI_SDK_MAJOR_VERSION=29"
build_arg_opts="$build_arg_opts --build-arg WASI_SDK_MINOR_VERSION=0"
build_arg_opts="$build_arg_opts --build-arg WASMTIME_VERSION=39.0.1"
build_arg_opts="$build_arg_opts --build-arg WASM_TOOLS_VERSION=1.243.0"
build_arg_opts="$build_arg_opts --build-arg WIT_BINDGEN_VERSION=0.48.1"

repo_tag=sammyne/wasm-studio-cc:alpha

docker build $build_arg_opts -t $repo_tag .

#docker push $repo_tag
