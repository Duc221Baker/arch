#!/bin/bash

set -e

sudo pacman -S --needed keyd

sudo mkdir -p /etc/keyd
sudo tee /etc/keyd/default.conf > /dev/null << 'EOF'
[ids]
*

[main]
capslock = layer(hyper)

[hyper:C-A-S-M]
EOF

sudo systemctl enable --now keyd

sudo keyd reload

echo "Success."
