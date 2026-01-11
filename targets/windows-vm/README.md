# Windows Build Environment

Dockerized Windows 11 ARM VM for cross-platform builds on ARM64 Linux (GB10).

## Prerequisites

```bash
sudo apt install qemu-kvm docker.io
sudo usermod -aG kvm,docker $USER
# logout/login
```

## First-Time Setup

```bash
./start.sh                    # Pulls dockurr/windows, starts VM
# Open http://localhost:8006  # Complete Windows installation
# Install: Python, uv, PyInstaller in VM
./snapshot.sh                 # Save clean state
```

## Usage

```bash
./start.sh                    # Start VM
./status.sh                   # Check if running
./stop.sh                     # Stop VM (preserves state)
./snapshot.sh [name]          # Save current state
./restore.sh [name]           # Restore from snapshot
```

## Building Projects

```bash
# 1. Copy source to sync folder
cp -r /path/to/project/src ./sync/

# 2. In VM (via http://localhost:8006):
cd \\shared\src
uv run pyinstaller --onefile main.py

# 3. Artifacts appear in ./sync/dist/
```

## Notes

- ARM64 exe runs on x86 Windows 11 via Prism emulation
- Shared folder: `./sync/` maps to `\\shared` in VM
- Container persists between stop/start (no reinstall needed)
