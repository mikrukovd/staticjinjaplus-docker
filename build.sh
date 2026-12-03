#!/usr/bin/env bash
set -euo pipefail

REF="${1:?usage: ./build.sh <ref> [slim]   example: ./build.sh refs/tags/0.1.0 slim}"
VARIANT="${2:-ubuntu}"

URL="https://github.com/MrDave/StaticJinjaPlus/archive/${REF}.tar.gz"
SHA="$(curl -fsSL "$URL" | sha256sum | cut -d' ' -f1)"
NAME="staticjinjaplus:$(basename "$REF")"

if [ "$VARIANT" = "slim" ]; then
    docker build -f Dockerfile.slim \
        --build-arg "SRC_PATH=${REF}" \
        --build-arg "SRC_SHA256=${SHA}" \
        -t "${NAME}-slim" .
else
    docker build \
        --build-arg "SRC_PATH=${REF}" \
        --build-arg "SRC_SHA256=${SHA}" \
        -t "${NAME}" .
fi
