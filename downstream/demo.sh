#!/usr/bin/bash
docker run \
       --rm \
       --privileged \
       -v "$PWD":/workspace:Z \
       -w /workspace \
       rockybuildah:latest \
       sh -c 'buildah build -t hello:latest . \
           && buildah push hello:latest oci-archive:/workspace/hello.tar:hello:latest'

