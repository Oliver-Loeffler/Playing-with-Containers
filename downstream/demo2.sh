#!/usr/bin/bash
docker run \
       --rm \
       --cap-add SYS_ADMIN \
       --security-opt seccomp=unconfined \
       --security-opt label=disable \
       -v "$PWD":/workspace \
       -w /workspace \
       rockybuildah:latest \
       sh -c 'buildah build -t hello:latest . \
           && buildah push hello:latest oci-archive:/workspace/hello.tar:hello:latest'

