FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    libdbus-1-dev \
    libx11-dev \
    libxinerama-dev \
    libxrandr-dev \
    libxss-dev \
    libglib2.0-dev \
    libpango1.0-dev \
    libgtk-3-dev \
    libxdg-basedir-dev \
    libnotify-dev \
    libnotify-bin \
    pkg-config \
    make \
    xterm \
    sudo \
    dbus \
    dbus-x11 \
    && rm -rf /var/lib/apt/lists/*

# Clone and build dunst from the specified repository
RUN git clone https://github.com/Qingwu-Li/dunst.git /tmp/dunst
WORKDIR /tmp/dunst
RUN make && make install

# Create a non-root user
RUN useradd -m -s /bin/bash dunstuser

# Add user to sudo group and allow passwordless sudo
RUN usermod -aG sudo dunstuser
RUN echo 'dunstuser ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# Switch to non-root user
USER dunstuser
WORKDIR /home/dunstuser

# Set environment variables for X11
ENV DISPLAY=:0

# Create dbus runtime directory
RUN sudo mkdir -p /run/dbus && sudo chown dunstuser:dunstuser /run/dbus

# Start dunst
CMD ["dunst"]