#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo apt-get update
sudo apt-get install -y docker.io util-linux-extra
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"

newgrp docker << EOF
code "$SCRIPT_DIR"
EOF

#la première fois, lancez chmod +x setup_docker_tp.sh
# puis 
#./setup_docker_tp.sh