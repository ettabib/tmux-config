#!/usr/bin/env bash
set -euo pipefail

PLUGINS_DIR="${HOME}/.tmux/plugins"
TPM_DIR="${PLUGINS_DIR}/tpm"

if [ ! -d "${TPM_DIR}" ]; then
    git clone --depth 1 https://github.com/tmux-plugins/tpm "${TPM_DIR}"
fi

tmux start-server
tmux set-environment -g TMUX_PLUGIN_MANAGER_PATH "${PLUGINS_DIR}/"

"${TPM_DIR}/bin/install_plugins"

echo "tmux config installed. Inside a running tmux: prefix + I to install, prefix + r to reload."
