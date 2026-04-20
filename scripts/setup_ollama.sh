#!/bin/bash
# setup_ollama.sh
# Configures a primary desktop/server node for the Local AI Swarm

echo "=========================================="
echo "Setting up Primary Swarm Node (Ollama)"
echo "=========================================="

if ! command -v ollama &> /dev/null; then
    echo "Installing Ollama..."
    curl -fsSL https://ollama.com/install.sh | sh
else
    echo "Ollama is already installed."
fi

echo "Configuring Ollama daemon for memory lock and network broadcast..."
sudo mkdir -p /etc/systemd/system/ollama.service.d

cat << 'SERVICE' | sudo tee /etc/systemd/system/ollama.service.d/override.conf > /dev/null
[Service]
# Lock model in memory permanently (no eviction latency)
Environment="OLLAMA_KEEP_ALIVE=-1"

# Listen on all network interfaces to accept swarm traffic
Environment="OLLAMA_HOST=0.0.0.0"

# Allow Flash Attention 3 for long-context efficiency
Environment="OLLAMA_FLASH_ATTENTION=1"
SERVICE

echo "Restarting Ollama..."
sudo systemctl daemon-reload
sudo systemctl restart ollama

echo "Pulling Baseline Swarm Models..."
# Placeholder tags for Gemma 4 variants until published to Ollama registry
echo "Pulling Gemma 4 (E4B Edge / 26B MoE)..."
ollama pull gemma2:2b  # Temporary substitute for testing
ollama pull gemma2:9b  # Temporary substitute for testing

echo "=========================================="
echo "Ollama setup complete! Node is listening on 0.0.0.0:11434"
echo "=========================================="