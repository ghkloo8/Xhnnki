FROM ubuntu:22.04

ENV PORT=8080
ENV DISPLAY=:1
ENV RESOLUTION=1920x1080

EXPOSE 8080

RUN apt-get update && apt-get install -y \
    qemu-kvm \
    qemu-system-x86 \
    firefox \
    openbox \
    neofetch \
    kitty \
    novnc \
    websockify \
    dbus-x11 \
    xterm \
    && apt-get clean

# Script de démarrage
RUN echo "#!/bin/bash

sleep 2

# Démarrer Openbox
openbox &

# Démarrer Firefox (optionnel)
# firefox &

# Démarrer QEMU (optionnel)
# qemu-system-x86_64 -enable-kvm -m 2G -boot menu=on &

# Lancer NoVNC (ATTENTION : sans serveur VNC, il ne fonctionnera pas)
websockify --web=/usr/share/novnc/ \$PORT localhost:5901

" > /start.sh && chmod +x /start.sh

CMD ["/start.sh"]
