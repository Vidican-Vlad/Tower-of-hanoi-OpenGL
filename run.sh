#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ -z "${JAVA_HOME:-}" && -x "$SCRIPT_DIR/jdk/bin/java" ]]; then
    export JAVA_HOME="$SCRIPT_DIR/jdk"
fi

cd "$SCRIPT_DIR"

if [[ "${1:-}" == "--build-only" ]]; then
    exec ./mvnw clean install
fi

exec ./mvnw compile exec:exec
