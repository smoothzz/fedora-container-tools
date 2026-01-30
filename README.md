# Fedora Container Tools

## Purpose
Provide a reproducible container image for building, testing, or running container tooling on Fedora.

## Quick start

Build the image (podman or docker):
```bash
podman build -f Containerfile -t fedora-container-tools:latest .
# or
docker build -f Containerfile -t fedora-container-tools:latest .
```

Run a shell inside the image:
```bash
podman run -it -d --userns=keep-id --security-opt label=disable --name tools --hostname tools -v $HOME:/home/fedora localhost/fedora-container-tools:latest
```

## Notes
- Inspect or adapt the Containerfile for installed packages and entrypoint behavior.
- Add project files to the build context as needed.

## License
Choose and document a license appropriate for this repository.