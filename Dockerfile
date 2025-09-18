# Build stage
FROM ubuntu:22.04 AS builder

# Install build dependencies only
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    pkg-config \
    make \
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
    && rm -rf /var/lib/apt/lists/*

# Clone and build dunst
RUN git clone https://github.com/Qingwu-Li/dunst.git /tmp/dunst
WORKDIR /tmp/dunst
RUN git checkout 896f78805a1ca676911a19276c0d145ce465239b
RUN make && make install DESTDIR=/tmp/dunst-install

# Runtime stage
FROM ubuntu:22.04

# Install only runtime dependencies
RUN apt-get update && apt-get install -y \
    libdbus-1-3 \
    libx11-6 \
    libxinerama1 \
    libxrandr2 \
    libxss1 \
    libglib2.0-0 \
    libpango-1.0-0 \
    libpangocairo-1.0-0 \
    libgtk-3-0 \
    libxdg-basedir1 \
    libnotify4 \
    libnotify-bin \
    xterm \
    sudo \
    dbus \
    dbus-x11 \
    && rm -rf /var/lib/apt/lists/*

# Copy built dunst from builder stage
COPY --from=builder /tmp/dunst-install/usr/local/ /usr/local/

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