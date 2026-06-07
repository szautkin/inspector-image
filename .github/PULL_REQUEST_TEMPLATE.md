# Pull Request

## Description

<!-- What does this change do, and why? Link any related issues (e.g. Closes #1). -->

## Type of change

- [ ] `feat` — new feature
- [ ] `fix` — bug fix
- [ ] `docs` — documentation only
- [ ] `ci` — CI configuration
- [ ] `build` — build system / dependencies
- [ ] `chore` — maintenance

## Checklist

- [ ] PR title follows [Conventional Commits](https://www.conventionalcommits.org/)
- [ ] `hadolint` passes (run via `pre-commit` or the CI lint job)
- [ ] The image builds: `docker buildx build --platform linux/amd64 -t inspector-image .`
- [ ] I reviewed the Trivy / Grype scan results for new findings
- [ ] Documentation (README / docs) updated where relevant
