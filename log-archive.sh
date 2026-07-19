#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"

usage() {
  cat <<EOF
Usage: $(basename "$0") <log-directory>

Archive all files from <log-directory> into a compressed tarball and record the operation.

Example:
  $(basename "$0") /var/log
EOF
}

if [[ $# -ne 1 ]]; then
  echo "Usage: $(basename "$0") <log-directory>" >&2
  exit 1
fi

LOG_DIR="$1"

if [[ ! -d "$LOG_DIR" ]]; then
  echo "Directory not found!" >&2
  exit 1
fi

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_DIR="$SCRIPT_DIR/archive"
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$ARCHIVE_DIR/$ARCHIVE_NAME"
LOG_FILE="$SCRIPT_DIR/archive.log"

mkdir -p "$ARCHIVE_DIR"

tar -czf "$ARCHIVE_PATH" -C "$LOG_DIR" .

echo "$(date +"%Y-%m-%d %H:%M:%S") Archive created: $ARCHIVE_NAME" >> "$LOG_FILE"

echo "Archive created successfully."
echo "Location: $ARCHIVE_PATH"
