#!/bin/bash
# setup_edge_node.sh
# Configures a Raspberry Pi node to join the Local Swarm

echo "=========================================="
echo "Raspberry Pi Edge Node Swarm Setup"
echo "=========================================="

echo "Updating Pi packages..."
sudo apt update && sudo apt upgrade -y

# We install Ollama (or LiteRT-LM if compiling specifically) on the Pi
echo "Installing Edge Ollama..."
curl -fsSL https://ollama.com/install.sh | sh

echo "Setting up Pi memory & network broadcast rules..."
sudo mkdir -p /etc/systemd/system/ollama.service.d

cat << 'SERVICE' | sudo tee /etc/systemd/system/ollama.service.d/override.conf > /dev/null
[Service]
# Lock the micro model in memory permanently
Environment="OLLAMA_KEEP_ALIVE=-1"

# Broadcast this node to the entire network
Environment="OLLAMA_HOST=0.0.0.0"

# Allow CPU optimization for Pi
Environment="OLLAMA_FLASH_ATTENTION=0"
SERVICE

echo "Restarting Pi Ollama daemon..."
sudo systemctl daemon-reload
sudo systemctl restart ollama

# We deploy our custom, highly distilled E4B model here via Modelfile
echo "Building the Local Edge Agent from Modelfile..."
# Placeholder until we copy our local distilled weights over
cat << 'MODEL' > Modelfile
FROM gemma2:2b
SYSTEM "You are a lightweight swarm edge node. Handle tasks quickly. Forward complex problems to the Primary Node."
PARAMETER num_ctx 2048
PARAMETER num_predict -1
MODEL
ollama create edge_agent -f Modelfile

echo "=========================================="
echo "Edge Node initialized. It is available to the Swarm on 0.0.0.0:11434"
echo "=========================================="