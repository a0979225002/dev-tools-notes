#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
SOURCE_SCRIPT="${SCRIPT_DIR}/statusline-command.sh"
CLAUDE_DIR="${HOME}/.claude"
TARGET_SCRIPT="${CLAUDE_DIR}/statusline-command.sh"
SETTINGS_FILE="${CLAUDE_DIR}/settings.json"
COMMAND_VALUE="bash ${TARGET_SCRIPT}"

if [ ! -f "${SOURCE_SCRIPT}" ]; then
    echo "Missing source script: ${SOURCE_SCRIPT}" >&2
    exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
    if command -v brew >/dev/null 2>&1; then
        echo "jq not found. Installing jq with Homebrew..."
        brew install jq
    else
        echo "jq is required. Install jq first, or install Homebrew and rerun this script." >&2
        exit 1
    fi
fi

mkdir -p "${CLAUDE_DIR}"
cp "${SOURCE_SCRIPT}" "${TARGET_SCRIPT}"
chmod +x "${TARGET_SCRIPT}"

TMP_FILE=$(mktemp)
trap 'rm -f "${TMP_FILE}"' EXIT

if [ -f "${SETTINGS_FILE}" ]; then
    BACKUP_FILE="${SETTINGS_FILE}.bak.$(date +%Y%m%d-%H%M%S)"
    cp "${SETTINGS_FILE}" "${BACKUP_FILE}"
    jq --arg cmd "${COMMAND_VALUE}" '
        .statusLine = {
            "type": "command",
            "command": $cmd
        }
    ' "${SETTINGS_FILE}" > "${TMP_FILE}"
else
    jq -n --arg cmd "${COMMAND_VALUE}" '
        {
            "statusLine": {
                "type": "command",
                "command": $cmd
            }
        }
    ' > "${TMP_FILE}"
fi

mv "${TMP_FILE}" "${SETTINGS_FILE}"
trap - EXIT

echo "Claude Code status line installed."
echo "Script: ${TARGET_SCRIPT}"
echo "Settings: ${SETTINGS_FILE}"
echo "If Claude Code is already open, restart it or rerun /statusline."
