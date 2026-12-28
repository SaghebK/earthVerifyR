#!/usr/bin/env bash
set -euo pipefail

TARGET_LIB="${1:-${R_LIBS_USER:-/tmp/R_pkg_lib}}"
mkdir -p "$TARGET_LIB"
R CMD INSTALL --library="$TARGET_LIB" .
echo "Installed earthVerifyR into $TARGET_LIB"
