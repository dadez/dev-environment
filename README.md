# Dev Environment Container

Build a container based on archlinux with usefull dev tools.

Missing tools can be installed with mise.

## Test

### create volumes

Instead of resetting everything on each start, it make sense to persist some stuff.

```bash
podman volume create dev-env-state
podman volume create dev-env-share
podman volume create dev-env-config
```

### Build container image

```bash
podman build -t devenv:latest -f Containerfile 
```

### Run container

```bash
podman run -it \
  -v dev-env-state:/home/dadez/.local/state \
  -v dev-env-config:/home/dadez/.config \
  -v dev-env-share:/home/dadez/.local/share \
  devenv:latest
```
