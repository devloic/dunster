# Dunster

A containerized dunst notification system that sends desktop notifications to your host machine through Docker and X11 socket sharing.

## Overview

Dunster provides a simple command-line tool to send desktop notifications without installing dunst on your host system. The dunst daemon runs inside a Docker container and displays notifications on your desktop through X11 forwarding.

## Features

-  **Simple command**: `dunster "Title" "Message"` 
-  **Zero host dependencies** - dunst runs entirely in a container
-  **Native desktop notifications** - appear on your host desktop


## Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd dunster
   ```

2. **Build the container:**
   ```bash
   docker-compose build
   ```

3. **Install system-wide (optional):**
   ```bash
   ./install-dunster.sh
   ```

## Usage

### Send Notifications

**Basic notification:**
```bash
./dunster "Hello" "World!"
```

**Simple message:**
```bash
./dunster "Build completed successfully"
```

**Container management:**
```bash
./dunster --start     # Start dunst container
./dunster --stop      # Stop dunst container
./dunster --status    # Check if running
./dunster --restart   # Restart container
./dunster --help      # Show help
```

### After System Installation

If you ran `./install-dunster.sh`, you can use `dunster` from anywhere:

```bash
dunster "Deployment finished" "All services are running"
```

## Additional Tools

### Interactive Terminal

For debugging or manual dunst configuration:

```bash
./run-xterm.sh
```

This launches an xterm window running inside the container where you can:
- Run `dunstify` commands manually
- Configure dunst settings
- Debug notification issues

### Project Files

- **`dunster`** - Main command-line tool for sending notifications
- **`install-dunster.sh`** - System-wide installation script
- **`run-xterm.sh`** - Interactive terminal for debugging
- **`Dockerfile`** - Multi-stage container build with minimal runtime image
- **`docker-compose.yml`** - Container orchestration configuration

## Requirements

- Docker and docker-compose
- X11 server (standard on Linux desktops)
- Linux host system

## How It Works

The `dunster` command automatically manages a containerized dunst daemon:

1. **Auto-start**: Detects if dunst container is running, starts it if needed
2. **X11 forwarding**: Shares `/tmp/.X11-unix` socket for desktop integration
3. **Isolated environment**: Dunst runs in container with its own D-Bus session
4. **Notification delivery**: Messages sent to container appear on host desktop

## Troubleshooting

**No notifications appearing:**
```bash
dunster --status    # Check if container is running
dunster --restart   # Restart the container
```

**Container won't start:**
```bash
docker-compose build    # Rebuild the image
xhost +local:           # Allow X11 connections
```

**Permission denied:**
```bash
chmod +x dunster install-dunster.sh run-xterm.sh
```

## Contributing

This project builds dunst from [Qingwu-Li/dunst](https://github.com/Qingwu-Li/dunst). For dunst-specific issues, please refer to the upstream project.