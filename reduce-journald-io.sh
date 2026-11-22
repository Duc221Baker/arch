#!/bin/bash

set -e

sudo mkdir -p /etc/systemd/journald.conf.d

sudo tee /etc/systemd/journald.conf.d/reduce-io.conf << 'EOF'
[Journal]
SyncIntervalSec=15m
MaxLevelStore=notice
EOF

sudo systemctl restart systemd-journald

echo "Success."
