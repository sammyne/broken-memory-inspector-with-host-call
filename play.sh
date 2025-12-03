#!/bin/bash

cd `dirname ${BASH_SOURCE[0]}`

repo_tag=sammyne/wasm-studio-cc:alpha

cache_dir=$PWD/_cache
workdir=/github.com/sammyne/`basename $PWD`

name=github-wasm-studio-cc-alpha

docker rm -f $name

docker run -td --rm                                   \
  --name $name                                        \
  -e CARGO_HOME=$workdir/_cache/cargo                 \
  -v $PWD:$workdir                                    \
  -w $workdir                                         \
  $repo_tag bash

docker exec -it $name bash
