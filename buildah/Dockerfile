FROM docker.io/rockylinux/rockylinux:9.9-minimal
RUN microdnf install \
             -y \
             buildah \
             diffutils \
             git-core \
             cpp \
             fuse-overlayfs 
RUN sed -i -e 's/^driver = .*/driver = "vfs"/' -e '/^mountopt =/d' /etc/containers/storage.conf

# vfs is the storage driver that works inside another container
# (overlay on top of Docker's overlay usually fails). The RHEL/Rocky default
# storage.conf has overlay mount options that vfs rejects, so drop them.
# chroot isolation: Buildah runs RUN steps without starting a nested runc container

ENV BUILDAH_ISOLATION=chroot \
    STORAGE_DRIVER=vfs \
    BUILDAH_FORMAT=docker

