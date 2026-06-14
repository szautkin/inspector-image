# syntax=docker/dockerfile:1.7
# Verbinal inspector image — Alpine-based, syft pre-installed.
# Final size target: ~110 MB (vs ~120 MB for the Debian variant in the spec).
#
# Satisfies §2 of docs/inspector-image.md:
#   bash >= 4 (Alpine ships bash 5.2), python3 >= 3.7, curl, ca-certs,
#   POSIX coreutils, linux/amd64, writable $HOME.

FROM --platform=linux/amd64 alpine:3.24

ARG SYFT_VERSION=1.18.1

# Fail the build if any command in a pipe fails (e.g. the curl below).
SHELL ["/bin/ash", "-o", "pipefail", "-c"]

RUN apk add --no-cache \
        bash \
        ca-certificates \
        curl \
        python3 \
 && curl -sSfL https://raw.githubusercontent.com/anchore/syft/main/install.sh \
        | sh -s -- -b /usr/local/bin v${SYFT_VERSION} \
 && syft --version \
 && rm -rf /var/cache/apk/* /tmp/*

# Skaha overrides USER and binds $HOME=/arc/home/<user>/ at launch.
# No USER directive here — leaving root is intentional so Skaha can remap.

CMD ["bash"]
