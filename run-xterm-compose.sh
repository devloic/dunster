#!/bin/bash

# Allow X11 connections from localhost
xhost +local: 2>/dev/null

echo "Starting container with docker-compose..."

# Run using docker-compose
docker-compose -f docker-compose-xterm.yml up --build

# Restore X11 security when container exits
xhost -local: 2>/dev/null

echo "Container exited."