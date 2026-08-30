---
layout: default
title: Official Documentation
---

# Dockuy 🐳

**A clean, fast, and lightweight Docker management web UI.**  
No database, no complex setup, just single-password access directly connected to your Docker daemon.

[![GitHub Stars](https://img.shields.io/github/stars/aspeyredfellow/Dockuy?style=social)](https://github.com/aspeyredfellow/Dockuy)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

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

<h2 id="quick-start">🚀 Quick Start</h2>

Follow these 4 simple steps to run Dockuy on your local machine or server:

### 1. Clone & Install Dependencies

```bash
git clone https://github.com/aspeyredfellow/Dockuy.git
cd Dockuy
npm install
```

### 2. Generate Password Hash

Dockuy requires a secure bcrypt hash for the login password:

```bash
npm run hash "YourStrongPasswordHere"
```
> Copy the generated hash string (e.g., `$2b$10$...`).

### 3. Setup Environment (`.env`)

Create a `.env` file in the root directory of your Dockuy project:

```env
PORT=3000
NODE_ENV=production
PASSWORD_HASH="$2b$10$YourGeneratedHashHere"
JWT_SECRET="your-random-secret-key"
DOCKER_HOST="/var/run/docker.sock"
```

> **Windows Users**: If running Docker Desktop natively on Windows, set `DOCKER_HOST="//./pipe/docker_engine"`.

### 4. Launch Dockuy

```bash
npm start
```

For development mode (with auto-reload):
```bash
npm run dev
```

Open your browser at **`http://localhost:3000`** and log in with your password.

---

<h2 id="config">⚙️ Environment Variables</h2>

| Variable | Default | Description |
| :--- | :--- | :--- |
| `PORT` | `3000` | Server listening port |
| `PASSWORD_HASH` | *(Required)* | Bcrypt hash of your login password |
| `JWT_SECRET` | `dockuy-super-secret-key-change-this` | Secret key for JWT session tokens |
| `DOCKER_HOST` | `/var/run/docker.sock` | Path to Docker socket or TCP address |
| `NODE_ENV` | `development` | Runtime mode (`development` / `production`) |
| `RATE_LIMIT_MAX` | `100` | Max API requests per 15 minutes per IP |
| `LOGIN_RATE_LIMIT_MAX` | `5` | Max failed login attempts per 15 minutes |

---

<h2 id="structure">📂 Project Structure</h2>

```text
Dockuy/
├── src/
│   ├── config/          # Environment configuration (.env)
│   ├── controllers/     # Route logic (auth, containers, images)
│   ├── middleware/      # Auth & rate limit guards
│   ├── public/          # Static assets (Tailwind styles + client JS)
│   ├── routes/          # Express route definitions
│   ├── services/        # Dockerode service wrapper
│   ├── views/           # EJS views & UI templates
│   ├── app.js           # Express app setup
│   └── server.js        # Server entry point
├── package.json
└── README.md
```

---

<h2 id="license">📜 License</h2>

This project is licensed under the **MIT License** — free and open source for both personal and commercial use.
