# Building a Downstream Image using the custom Buildah Image

## Prerequisites

 * Docker or Podman installed, preferably Podman

## Example

There is one `Dockerfile` and a directory with some `payload`.
The directory must be copied into the image and its contents
will be displayed when the image is executed.


To build the image:

```bash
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
```

The TAR file will eventually be available outside the container
after its stored in the `/workspace`.

To load and execute the image using podman one can do:

```bash
podman load -i hello.tar
podman run --rm localhost/hello:latest
```

## Other points related to Buildah

```bash
buildah login -u "$CI_REGISTRY_USER" -p "$CI_REGISTRY_PASSWORD" "$CI_REGISTRY"
buildah build -f Dockerfile -t "$CI_REGISTRY_IMAGE/hello:$CI_COMMIT_SHORT_SHA" .
buildah push "$CI_REGISTRY_IMAGE/hello:$CI_COMMIT_SHORT_SHA"
```

## Podman Options 

### `--rm`

 * https://docs.podman.io/en/latest/markdown/podman-run.1.html#rm
 * https://docs.docker.com/reference/cli/docker/container/run/
 * https://riptutorial.com/docker/example/2231/automatically-delete-a-container-after-running-it

### `--privileged`

 * https://docs.podman.io/en/latest/markdown/podman-run.1.html#privileged
 * https://docs.podman.io/en/latest/markdown/podman-run.1.html#cap-add-capability
 * https://www.redhat.com/en/blog/privileged-flag-container-engines
 * https://book.hacktricks.xyz/linux-hardening/privilege-escalation/docker-security/docker-privileged
 * https://docs.docker.com/reference/cli/docker/container/run/

### `:Z` and `:z`

 * https://docs.podman.io/en/latest/markdown/podman-run.1.html#volume-v-source-volume-host-dir-container-dir-options
 * https://developers.redhat.com/articles/2025/04/11/my-advice-selinux-container-labeling
 * https://people.redhat.com/jsafrane/talk/devconf2024/selinux/
 * https://lists.podman.io/archives/list/podman@lists.podman.io/message/JM56DMDTNTD7FXRDUDXHQ32LNBE5EDIF/ 
 * https://github.com/cross-rs/cross/issues/961

## Gitlab CICD remarks

When running in Gitlab CI, it can be helpful to define the following variables (not necessary in custom image as defined in the images environment):

```yaml
variables:
  STORAGE_DRIVER: vfs
  BUILDAH_FORMAT: docker
  BUILDAH_ISOLATION: chroot
```
