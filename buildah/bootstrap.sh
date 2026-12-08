#!/usr/bin/env bash
set -euo pipefail

docker run \
       --rm \
       --device /dev/fuse \
       --cap-add SYS_ADMIN \
       --security-opt seccomp=unconfined \
       --security-opt label=disable \
       -e STORAGE_DRIVER=vfs \
       -e BUILDAH_FORMAT=docker \
       -e BUILDAH_ISOLATION=chroot \
       -v "$PWD":/workspace \
       -w /workspace \
       quay.io/buildah/stable:latest \
       sh -c 'buildah build -f Dockerfile -t rockybuildah:latest . \
           && buildah push rockybuildah:latest oci-archive:/workspace/rockybuildah.tar:rockybuildah:latest'

# with AppArmor enabled (Debian): --security-opt apparmor=unconfined
