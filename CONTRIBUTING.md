# Contributing to inspector-image

Thanks for your interest in contributing to **inspector-image** (the Verbinal
inspector image)! This is a minimal, Alpine-based OCI container image that ships
the [`syft`](https://github.com/anchore/syft) SBOM tool, built to run on the
Skaha / CANFAR science platform.

This document explains how to set up your environment, build and lint the image
locally, and submit changes.

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) with
  [Buildx](https://docs.docker.com/build/buildx/) enabled
- [pre-commit](https://pre-commit.com/)
- A GitHub account

## Local setup

1. Fork the repository and clone your fork:

   ```bash
   git clone https://github.com/<your-username>/inspector-image.git
   cd inspector-image
   ```

2. Install `pre-commit` (for example with `pipx install pre-commit` or
   `pip install pre-commit`).

3. Install the git hooks:

   ```bash
   pre-commit install
   ```

   The hooks will now run automatically on every commit. You can also run them
   against all files at any time:

   ```bash
   pre-commit run --all-files
   ```

## Building locally

The image targets `linux/amd64`. Build it with Buildx:

```bash
docker buildx build --platform linux/amd64 -t inspector-image .
```

## Linting

The `Dockerfile` is linted with [hadolint](https://github.com/hadolint/hadolint).
The easiest way is through pre-commit, but you can also run hadolint directly:

```bash
docker run --rm -i hadolint/hadolint < Dockerfile
```

## Commit messages

This project follows the
[Conventional Commits](https://www.conventionalcommits.org/) specification.
Use one of the following prefixes for your commit (and PR) titles:

- `feat:` — a new feature
- `fix:` — a bug fix
- `docs:` — documentation only changes
- `ci:` — changes to CI configuration or scripts
- `chore:` — maintenance tasks that do not change behavior
- `build:` — changes to the build system or dependencies

## Pull request process

1. Create a topic branch in your fork (do not commit directly to `main`).
2. Make your changes and ensure the pre-commit hooks pass locally.
3. Push your branch and open a pull request against
   [`szautkin/inspector-image`](https://github.com/szautkin/inspector-image).
4. Ensure CI is green before requesting review.
5. Request a review from [@szautkin](https://github.com/szautkin).

## Continuous integration

Every pull request runs through GitHub Actions, which:

- lints the `Dockerfile` with hadolint,
- builds the image for `linux/amd64`,
- scans the image with [Trivy](https://github.com/aquasecurity/trivy) and
  [Grype](https://github.com/anchore/grype), and
- generates a Software Bill of Materials (SBOM).

Please review any scan findings related to your change and address them where
practical.

## License

By contributing, you agree that your contributions will be licensed under the
[MIT License](LICENSE) that covers this project.
