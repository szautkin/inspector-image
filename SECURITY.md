# Security Policy

## Supported Versions

The latest image published to
`ghcr.io/szautkin/inspector-image` (the `latest` tag and the most recent
`vX.Y.Z` release) is the supported version. Older tags are kept for
reproducibility but do not receive security updates.

| Version              | Supported          |
| -------------------- | ------------------ |
| `latest` / newest `vX.Y.Z` | :white_check_mark: |
| older tags           | :x:                |

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public GitHub issues.**

Instead, report them privately through either of:

- GitHub's [private vulnerability reporting][advisories] (preferred) — open the
  repository's **Security** tab and click **Report a vulnerability**.
- Email: **szautkin@prog.app**

Please include as much detail as you can:

- A description of the vulnerability and its impact
- Steps to reproduce, or a proof of concept
- The affected image tag and/or digest
- Any suggested remediation

[advisories]: https://github.com/szautkin/inspector-image/security/advisories/new

## Response Expectations

- We aim to **acknowledge** your report within **5 business days**.
- We will keep you informed of progress as we investigate and prepare a fix.
- Once a fix is released, we will credit you in the advisory unless you prefer
  to remain anonymous.

## Our Practices

Every CI run builds the image and scans it with
[Trivy](https://github.com/aquasecurity/trivy) and
[Grype](https://github.com/anchore/grype), and publishes a Software Bill of
Materials (SBOM) generated with [syft](https://github.com/anchore/syft). The
base image (`alpine:3.20`) and GitHub Actions are kept up to date via
Dependabot.
