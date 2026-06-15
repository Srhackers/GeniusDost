#!/bin/sh
# GeniusDost AI — Install Script
# Usage: curl -fsSL https://geniusdost.ai/install.sh | sh

set -e

GENIUSDOST_VERSION="1.4.0"
INSTALL_DIR="/usr/local/bin"
BINARY_NAME="geniusdost"

GREEN='\033[0;32m'
CYAN='\033[0;36m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo ""
echo "${CYAN}GeniusDost AI v${GENIUSDOST_VERSION} — Installer${NC}"
echo ""

OS=$(uname -s | tr '[:upper:]' '[:lower:]')
ARCH=$(uname -m)

case "$ARCH" in
  x86_64)  ARCH="amd64" ;;
  aarch64|arm64) ARCH="arm64" ;;
  *)
    echo "${RED}Unsupported architecture: $ARCH${NC}"
    exit 1 ;;
esac

case "$OS" in
  linux)  PLATFORM="linux" ;;
  darwin) PLATFORM="darwin" ;;
  *)
    echo "${RED}Unsupported OS: $OS${NC}"
    echo "Windows: irm https://geniusdost.ai/install.ps1 | iex"
    exit 1 ;;
esac

echo "${YELLOW}Platform: ${PLATFORM}/${ARCH}${NC}"

DOWNLOAD_URL="https://github.com/Srhackers/geniusdost/releases/download/v${GENIUSDOST_VERSION}/geniusdost-${PLATFORM}-${ARCH}"

if command -v curl > /dev/null 2>&1; then
  curl -fsSL "$DOWNLOAD_URL" -o "/tmp/${BINARY_NAME}"
elif command -v wget > /dev/null 2>&1; then
  wget -q "$DOWNLOAD_URL" -O "/tmp/${BINARY_NAME}"
else
  echo "${RED}curl or wget required${NC}"
  exit 1
fi

chmod +x "/tmp/${BINARY_NAME}"

if [ -w "$INSTALL_DIR" ]; then
  mv "/tmp/${BINARY_NAME}" "${INSTALL_DIR}/${BINARY_NAME}"
else
  sudo mv "/tmp/${BINARY_NAME}" "${INSTALL_DIR}/${BINARY_NAME}"
fi

echo ""
echo "${GREEN}✓ GeniusDost installed!${NC}"
echo ""
echo "  ${CYAN}geniusdost pull gd-llm:7b${NC}"
echo "  ${CYAN}geniusdost run gd-llm:7b${NC}"
echo ""
echo "Docs: https://geniusdost.ai/docs"
