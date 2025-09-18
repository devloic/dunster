#!/bin/bash

# Install dunster wrapper script to make it available system-wide

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WRAPPER_SCRIPT="$SCRIPT_DIR/dunster"
INSTALL_DIR="$HOME/.local/bin"

# Create install directory if it doesn't exist
mkdir -p "$INSTALL_DIR"

# Copy wrapper script
cp "$WRAPPER_SCRIPT" "$INSTALL_DIR/dunster"
chmod +x "$INSTALL_DIR/dunster"

echo "Dunster wrapper installed to $INSTALL_DIR/dunster"

# Check if ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo ""
    echo "WARNING: $HOME/.local/bin is not in your PATH"
    echo "Add this line to your ~/.bashrc or ~/.zshrc:"
    echo "export PATH=\"\$HOME/.local/bin:\$PATH\""
    echo ""
    echo "Or run: echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc"
    echo "Then restart your terminal or run: source ~/.bashrc"
else
    echo "✓ $HOME/.local/bin is already in your PATH"
fi

echo ""
echo "Usage examples:"
echo "  dunster 'Hello' 'World'            # Send notification"
echo "  dunster --start                    # Start dunst container"
echo "  dunster --stop                     # Stop dunst container"
echo "  dunster --status                   # Check status"
echo "  dunster --help                     # Show help"