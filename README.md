# Dunster

A containerized dunst notification system that displays desktop notifications on your host machine through Docker and X11 socket sharing.

## Overview

Dunster allows you to run the dunst notification daemon inside a Docker container while displaying notifications on your host desktop. This provides isolation and easy management of the notification system without needing to install dunst directly on your host.

## Features

- 🐳 **Containerized dunst** - Run dunst in an isolated Docker environment
- 🖥️ **Host notifications** - Notifications appear on your host desktop via X11
- 🚀 **Easy wrapper script** - Send notifications from host using simple commands
- 🔧 **Flexible configuration** - Easy volume mapping via docker-compose
- 🧪 **Testing tools** - Scripts for testing and interactive usage

## Quick Start

1. **Build the container:**
   ```bash
   docker-compose build
   ```

2. **Test with interactive xterm:**
   ```bash
   ./run-xterm.sh
   # Then inside xterm: dunstify "Hello" "World"
   ```

3. **Install the wrapper for system-wide usage:**
   ```bash
   ./install-dunster.sh
   dunster "Hello" "World!"
   ```

## Project Structure

### Core Files

- **`Dockerfile`** - Container definition with dunst, X11, and D-Bus support
- **`docker-compose.yml`** - Basic docker-compose configuration for dunst service
- **`docker-compose-xterm.yml`** - Extended compose file with easy volume mapping for interactive usage

### Execution Scripts

#### Interactive Usage
- **`run-xterm.sh`** - Launches xterm window from container on host desktop
- **`run-xterm-compose.sh`** - Uses docker-compose to launch xterm with configurable volume mapping

#### Host Integration
- **`dunster`** - Host wrapper script for sending notifications (main user interface)
- **`install-dunster.sh`** - Installs dunster wrapper to `~/.local/bin` for system-wide access

## Usage

### Basic Notification Sending

**Using the wrapper script (recommended):**
```bash
# Send simple notification
./dunster "Title" "Message body"

# Container management
./dunster --start     # Start dunst container
./dunster --stop      # Stop dunst container
./dunster --status    # Check container status
./dunster --help      # Show help
```

**Direct container usage:**
```bash
# Interactive xterm window
./run-xterm.sh
```

### Configuration & Volume Mapping

Edit `docker-compose-xterm.yml` to add volume mappings:

```yaml
volumes:
  - /tmp/.X11-unix:/tmp/.X11-unix:rw
  - $HOME/.Xauthority:/home/dunstuser/.Xauthority:ro
  # Add your custom mappings:
  - $HOME/Documents:/home/dunstuser/Documents:rw
  - $HOME/Downloads:/home/dunstuser/Downloads:rw
```

Then use:
```bash
./run-xterm-compose.sh
```

## Script Reference

### Host Integration Scripts

| Script | Purpose | Usage |
|--------|---------|-------|
| `dunster` | Host wrapper (main interface) | `./dunster "Hello" "World"` |
| `install-dunster.sh` | Install wrapper system-wide | `./install-dunster.sh` |

### Interactive Scripts

| Script | Purpose | Usage |
|--------|---------|-------|
| `run-xterm.sh` | Launch xterm window | `./run-xterm.sh` |
| `run-xterm-compose.sh` | Launch xterm via compose | `./run-xterm-compose.sh` |

## Requirements

- Docker and docker-compose
- X11 server (standard on Linux desktops)
- Linux host system

## How It Works

1. **Container Setup**: Builds Ubuntu container with dunst, D-Bus, and X11 dependencies
2. **X11 Sharing**: Mounts `/tmp/.X11-unix` socket to display notifications on host
3. **D-Bus Session**: Creates isolated D-Bus session inside container for dunst communication
4. **AppArmor Bypass**: Uses `--security-opt apparmor=unconfined` to allow D-Bus access
5. **Notification Flow**: `dunstify` → dunst daemon → X11 → host desktop

## Troubleshooting

**No notifications appearing:**
- Ensure X11 server is running on host
- Check container logs: `docker logs dunst-daemon`
- Verify X11 permissions: `xhost +local:`

**D-Bus errors:**
- Container automatically sets up D-Bus session
- Check if container has `--security-opt apparmor=unconfined`

**Permission issues:**
- Ensure scripts are executable: `chmod +x *.sh`
- Check volume mount permissions in docker-compose files

## License

This project provides a containerized wrapper for dunst. Please refer to the original [dunst project](https://github.com/Qingwu-Li/dunst) for dunst-specific licensing.