# Verbinal inspector image

> A minimal, Alpine-based container image with Anchore's [`syft`](https://github.com/anchore/syft) SBOM generator pre-installed, built as an "inspector" image for the Skaha / CANFAR science platform.

[![CI](https://github.com/szautkin/inspector-image/actions/workflows/ci.yml/badge.svg)](https://github.com/szautkin/inspector-image/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![GHCR](https://img.shields.io/badge/GHCR-inspector--image-2496ED?logo=github)](https://github.com/szautkin/inspector-image/pkgs/container/inspector-image)

## Overview

`inspector-image` is a small, purpose-built OCI container image based on `alpine:3.20`. It ships with the [`syft`](https://github.com/anchore/syft) software bill of materials (SBOM) generator and a handful of common shell utilities, so you can quickly inspect and inventory the contents of filesystems, directories, and other container images.

It exists to provide a reproducible, lightweight "inspector" environment for the [Skaha](https://github.com/opencadc/skaha) / [CANFAR](https://www.canfar.net/) science platform operated by the Canadian Astronomy Data Centre (CADC), while remaining perfectly usable as a standalone Docker image.

The image targets `linux/amd64` and a final size of roughly **110 MB**.

## What's inside

- **[`syft`](https://github.com/anchore/syft)** — SBOM generator (default `SYFT_VERSION` build arg: `1.18.1`)
- **bash** 5.2 (`>= 4`)
- **python3** (`>= 3.7`)
- **curl**
- **ca-certificates**
- **POSIX coreutils**

Base image: `alpine:3.20` · Platform: `linux/amd64` · Default `CMD`: `bash`

## Pull the image

```bash
docker pull ghcr.io/szautkin/inspector-image:latest
```

## Run

Start an interactive shell:

```bash
docker run --rm -it ghcr.io/szautkin/inspector-image:latest
```

Check the bundled `syft` version:

```bash
docker run --rm ghcr.io/szautkin/inspector-image:latest syft --version
```

Generate an SBOM for a directory (mount it into the container first):

```bash
docker run --rm -v "$PWD:/scan" ghcr.io/szautkin/inspector-image:latest syft dir:/scan
```

## Build from source

```bash
docker buildx build --platform linux/amd64 -t inspector-image .
```

Override the bundled `syft` version with the `SYFT_VERSION` build argument:

```bash
docker buildx build --platform linux/amd64 \
  --build-arg SYFT_VERSION=1.18.1 \
  -t inspector-image .
```

## Skaha / CANFAR usage

This image is designed to run on the Skaha / CANFAR science platform. Skaha overrides the container `USER` and binds `$HOME` to `/arc/home/<user>/` at launch time.

For this reason the `Dockerfile` **intentionally contains no `USER` directive** — the image stays as `root` so that Skaha can remap the user as needed at launch. `$HOME` must be writable for the platform to function correctly.

## Image tags

- `latest` — built from the `main` branch
- `vX.Y.Z` — published from version (release) tags
- `<commit-sha>` — every build is also tagged with its commit SHA

Images are published to `ghcr.io/szautkin/inspector-image` by CI on pushes to `main` and on version tags.

## Security

Every CI run:

- scans the image with [Trivy](https://github.com/aquasecurity/trivy) and [Grype](https://github.com/anchore/grype)
- generates an SBOM with [`syft`](https://github.com/anchore/syft)

To report a vulnerability, please see [SECURITY.md](SECURITY.md).

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. The project uses [pre-commit](https://pre-commit.com/) hooks, including [hadolint](https://github.com/hadolint/hadolint) for Dockerfile linting.

## License

Released under the [MIT License](LICENSE).
