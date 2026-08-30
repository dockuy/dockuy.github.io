---
layout: default
title: Official Documentation
---

# Dockuy 🐳

**A clean, fast, and lightweight Docker management web UI.**  
No database, no complex setup, just single-password access directly connected to your Docker daemon.

[![GitHub Stars](https://img.shields.io/github/stars/aspeyredfellow/Dockuy?style=social)](https://github.com/aspeyredfellow/Dockuy)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

<div class="install-banner">
  <p>⚡ <strong>Quick One-Line Install (Linux Systemd Service)</strong></p>
  <code>curl -fsSL https://raw.githubusercontent.com/aspeyredfellow/Dockuy/main/install.sh | sudo bash</code>
</div>

---

<h2 id="why">💡 Why Dockuy?</h2>

<div class="feature-grid">
  <div class="feature-card">
    <h4>⚡ Zero Heavy Setup</h4>
    <p>Connects straight to your Docker socket without requiring any external database.</p>
  </div>
  <div class="feature-card">
    <h4>🚀 Fast & Lightweight</h4>
    <p>Ultra-low memory footprint (&lt; 50MB RAM), instant load times with a clean white and blue interface.</p>
  </div>
  <div class="feature-card">
    <h4>🔐 Single Password Auth</h4>
    <p>Secured with bcrypt password hashing and HTTP-only JWT session cookies.</p>
  </div>
  <div class="feature-card">
    <h4>💻 Cross-Platform</h4>
    <p>Automatically detects real OS, Kernel, CPU, and Docker specs on Linux, macOS, and Windows.</p>
  </div>
</div>

---

<h2 id="features">✨ Key Features</h2>

- **📊 Interactive Dashboard**: Real-time container metrics, live host CPU/RAM usage overview, and complete system specs.
- **📦 Container Management**: Create, start, stop, restart, edit, and recreate containers with port mappings, environment variables, volume mounts, restart policies, and **RAM resource limits**.
- **🖼️ Image Management**: Browse local images, **build new images from Dockerfiles**, pull from Docker Hub, tag, inspect specifications, and purge unused images.
- **🛡️ Security Guard**: Built-in brute-force protection with strict API and login rate limiters.

---

<h2 id="install">⚡ Automatic Installation (Recommended)</h2>

The easiest way to install and run Dockuy as a background **systemd service** on any Linux server (Ubuntu, Debian, Fedora, Arch, CentOS):

### One-Line Command:
```bash
curl -fsSL https://raw.githubusercontent.com/aspeyredfellow/Dockuy/main/install.sh | sudo bash
```

### Or using local `install.sh`:
```bash
sudo bash install.sh
```

The script will automatically:
1. Detect and install Node.js & Git if missing.
2. Clone Dockuy into `/opt/dockuy`.
3. Prompt you for custom port and password (hashes it securely).
4. Register and start **`dockuy.service`** with `systemd` to run on boot.

---

<h2 id="service">⚙️ Managing the Dockuy Service</h2>

Once installed via the script, you can manage Dockuy using standard `systemctl` commands:

```bash
# Check service status
sudo systemctl status dockuy

# Start service
sudo systemctl start dockuy

# Stop service
sudo systemctl stop dockuy

# Restart service
sudo systemctl restart dockuy

# View live real-time logs
sudo journalctl -u dockuy -f
```

---

<h2 id="manual-install">🛠️ Manual Installation (Alternative)</h2>

If you prefer running Dockuy manually without systemd:

```bash
# 1. Clone repository
git clone https://github.com/aspeyredfellow/Dockuy.git
cd Dockuy

# 2. Install dependencies
npm install

# 3. Generate password hash
npm run hash "YourStrongPassword"

# 4. Create .env file
cat << 'EOF' > .env
PORT=3000
NODE_ENV=production
PASSWORD_HASH="$2b$10$YourGeneratedHashHere"
JWT_SECRET="your-random-secret-key"
DOCKER_HOST="/var/run/docker.sock"
