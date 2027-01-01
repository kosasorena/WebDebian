FROM --platform=linux/386 debian:bookworm-slim
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    xserver-xorg-core xserver-xorg-input-libinput xinit udev \
    openbox tint2 xterm pcmanfm mousepad fonts-dejavu fonts-noto-cjk \
 && rm -rf /var/lib/apt/lists/*
RUN useradd -m -s /bin/bash user
COPY start.sh xinitrc /opt/
