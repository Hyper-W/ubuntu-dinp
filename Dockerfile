FROM ubuntu:latest

RUN apt-get update && apt-get install -y --no-install-recommends iptables fuse-overlayfs podman podman-compose \
    && apt-get clean && rm -rf /var/lib/apt/lists/ \
    && update-alternatives --install /usr/local/bin/docker docker "$(which podman)" 60 \
    && update-alternatives --install /usr/local/bin/docker-compose docker-compose "$(which podman-compose)" 60

ENTRYPOINT [ "podman", "system", "service", "--time=0", "unix:///var/run/docker.sock" ]