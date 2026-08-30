#!/usr/bin/env bash

# ==============================================================================
#  Dockuy Automatic Installation & Systemd Service Installer
#  GitHub: https://github.com/aspeyredfellow/Dockuy
# ==============================================================================

set -e

# Colors for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}======================================================${NC}"
echo -e "${BLUE}        🐳 Dockuy Automatic Installer & Service        ${NC}"
echo -e "${BLUE}======================================================${NC}"

# 1. Check Root Privileges
if [ "$EUID" -ne 0 ]; then
  echo -e "${RED}[ERROR] Please run this script as root or with sudo:${NC}"
  echo "sudo bash install.sh"
  exit 1
fi

INSTALL_DIR="/opt/dockuy"
SERVICE_NAME="dockuy"

# 2. Check Node.js and NPM
echo -e "\n${YELLOW}[1/6] Checking system prerequisites...${NC}"
if ! command -v node &> /dev/null || ! command -v npm &> /dev/null; then
    echo -e "${YELLOW}Node.js/npm not found. Installing Node.js (LTS)...${NC}"
    if command -v apt-get &> /dev/null; then
        apt-get update && apt-get install -y curl git
        curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -
        apt-get install -y nodejs
    elif command -v dnf &> /dev/null; then
        dnf install -y nodejs npm git curl
    elif command -v pacman &> /dev/null; then
        pacman -Sy --noconfirm nodejs npm git curl
    else
        echo -e "${RED}[ERROR] Unsupported package manager. Please install Node.js (>= 18), npm, and git manually.${NC}"
        exit 1
    fi
fi

NODE_VERSION=$(node -v)
NPM_VERSION=$(npm -v)
echo -e "${GREEN}✓ Node.js ($NODE_VERSION) & NPM ($NPM_VERSION) ready.${NC}"

# 3. Clone or Update Repository
echo -e "\n${YELLOW}[2/6] Setting up Dockuy files at ${INSTALL_DIR}...${NC}"
if [ -d "$INSTALL_DIR" ]; then
    echo -e "Existing installation detected. Updating repository..."
    cd "$INSTALL_DIR"
    git pull || true
else
    git clone https://github.com/aspeyredfellow/Dockuy.git "$INSTALL_DIR"
    cd "$INSTALL_DIR"
fi

# 4. Install Dependencies
echo -e "\n${YELLOW}[3/6] Installing dependencies via npm...${NC}"
npm install --production

# 5. Configure Credentials & Port
echo -e "\n${YELLOW}[4/6] Configuring Dockuy Credentials...${NC}"

DEFAULT_PORT=3000
read -p "Enter port for Dockuy [default: $DEFAULT_PORT]: " INPUT_PORT
PORT=${INPUT_PORT:-$DEFAULT_PORT}

while true; do
    read -s -p "Enter login password for Dockuy dashboard: " PASS1
    echo
    read -s -p "Confirm login password: " PASS2
    echo
    if [ "$PASS1" = "$PASS2" ] && [ -n "$PASS1" ]; then
        break
    else
        echo -e "${RED}Passwords do not match or empty. Please try again.${NC}"
    fi
done

echo -e "Generating secure bcrypt hash..."
HASH_OUTPUT=$(node -e "
const bcrypt = require('bcrypt');
bcrypt.hash(process.argv[1], 10, (err, hash) => {
    if (err) { process.exit(1); }
    console.log(hash);
});
" "$PASS1")

JWT_SECRET=$(node -e "console.log(require('crypto').randomBytes(32).toString('hex'))")

cat << ENVFILE > "$INSTALL_DIR/.env"
PORT=$PORT
NODE_ENV=production
PASSWORD_HASH="$HASH_OUTPUT"
JWT_SECRET="$JWT_SECRET"
DOCKER_HOST="/var/run/docker.sock"
RATE_LIMIT_MAX=100
LOGIN_RATE_LIMIT_MAX=5
ENVFILE

chmod 600 "$INSTALL_DIR/.env"
echo -e "${GREEN}✓ .env configuration generated securely.${NC}"

# 6. Create and Enable Systemd Service
echo -e "\n${YELLOW}[5/6] Creating systemd service (/etc/systemd/system/${SERVICE_NAME}.service)...${NC}"

NODE_BIN=$(command -v node)

cat << SERVICEFILE > /etc/systemd/system/${SERVICE_NAME}.service
[Unit]
Description=Dockuy - Lightweight Docker Management Web UI
After=network.target docker.service
Requires=docker.service

[Service]
Type=simple
User=root
WorkingDirectory=${INSTALL_DIR}
ExecStart=${NODE_BIN} ${INSTALL_DIR}/src/server.js
Restart=always
RestartSec=5
Environment=NODE_ENV=production

[Install]
WantedBy=multi-user.target
SERVICEFILE

echo -e "\n${YELLOW}[6/6] Reloading systemd & starting Dockuy service...${NC}"
systemctl daemon-reload
systemctl enable ${SERVICE_NAME}
systemctl restart ${SERVICE_NAME}

# 7. Verification & Summary
echo -e "\n${GREEN}======================================================${NC}"
echo -e "${GREEN}      🎉 Dockuy has been installed successfully!      ${NC}"
echo -e "${GREEN}======================================================${NC}"
echo -e "Status:     ${BLUE}systemctl status ${SERVICE_NAME}${NC}"
echo -e "Restart:    ${BLUE}systemctl restart ${SERVICE_NAME}${NC}"
echo -e "Logs:       ${BLUE}journalctl -u ${SERVICE_NAME} -f${NC}"
echo -e "Access URL: ${GREEN}http://localhost:${PORT}${NC} (or your server IP)"
echo -e "======================================================\n"
