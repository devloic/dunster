#!/bin/bash

# Allow X11 connections from localhost
xhost +local: 2>/dev/null

echo "Starting container and launching xterm window..."

# Build and run container with xterm window
docker run -it --rm \
    -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    -v $HOME/.Xauthority:/home/dunstuser/.Xauthority:ro \
    -e DISPLAY=$DISPLAY \
    --security-opt apparmor=unconfined \
    --name dunst-xterm \
    dunster_dunst \
    bash -c '
        # Create dbus system directory
        sudo mkdir -p /run/dbus

        # Start dbus daemon
        sudo dbus-daemon --system --fork

        # Start a new dbus session inside container
        eval $(dbus-launch --sh-syntax)
        export DBUS_SESSION_BUS_ADDRESS

        # Start dunst in background
        dunst &

        # Wait a moment for dunst to start
        sleep 2

        # Launch xterm window that will appear on host
        xterm -title "Dunst Container - $(hostname)" \
              -geometry 100x30+200+200 \
              -bg black \
              -fg white \
              -fa "DejaVu Sans Mono" \
              -fs 12
    '

# Restore X11 security when xterm closes
xhost -local: 2>/dev/null

echo "xterm window closed."