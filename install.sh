#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/Annihilater/my-ghostty-config.git"
CONFIG_DIR="${HOME}/.config/ghostty"

info() { printf "\033[1;34m==>\033[0m %s\n" "$1"; }
warn() { printf "\033[1;33m==>\033[0m %s\n" "$1"; }
error() { printf "\033[1;31m==>\033[0m %s\n" "$1" >&2; exit 1; }

# 检查 git
command -v git >/dev/null 2>&1 || error "需要安装 git"

# 确定源目录：如果在仓库内运行则使用本地文件，否则 clone
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -f "${SCRIPT_DIR}/config" && -d "${SCRIPT_DIR}/shaders" && -d "${SCRIPT_DIR}/themes" ]]; then
    SRC_DIR="${SCRIPT_DIR}"
    info "使用本地仓库: ${SRC_DIR}"
else
    TMPDIR_CLONE="$(mktemp -d)"
    trap 'rm -rf "${TMPDIR_CLONE}"' EXIT
    info "从 GitHub 克隆配置..."
    git clone --depth 1 "${REPO_URL}" "${TMPDIR_CLONE}"
    SRC_DIR="${TMPDIR_CLONE}"
fi

# 备份已有配置
if [[ -e "${CONFIG_DIR}" ]]; then
    BACKUP="${CONFIG_DIR}.bak.$(date +%Y%m%d%H%M%S)"
    warn "已有配置目录，备份到: ${BACKUP}"
    mv "${CONFIG_DIR}" "${BACKUP}"
fi

# 安装
mkdir -p "${CONFIG_DIR}"
cp "${SRC_DIR}/config" "${CONFIG_DIR}/config"
cp -r "${SRC_DIR}/shaders" "${CONFIG_DIR}/shaders"
cp -r "${SRC_DIR}/themes" "${CONFIG_DIR}/themes"

info "安装完成: ${CONFIG_DIR}"
info "重启 Ghostty 或按 Cmd+Shift+R 重载配置"
