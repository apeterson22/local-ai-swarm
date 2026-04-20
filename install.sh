#!/bin/bash
# install.sh
# Centralized swarm setup manager

echo "=========================================="
echo "Local AI Swarm - Setup Manager"
echo "=========================================="
echo "Please select the role of this device:"
echo "1) Primary Desktop Node (Installs Heavy Ollama models & Flash Attention)"
echo "2) Distillation Server (Installs EasyDistill, PyTorch, LoRA dependencies)"
echo "3) Edge Mobile Node (Installs Lightweight Ollama & compiles Edge Agent)"
echo "4) Exit"
echo "=========================================="

read -p "Select an option [1-4]: " option

case $option in
    1)
        bash scripts/setup_ollama.sh
        ;;
    2)
        bash distillation/setup_distillation.sh
        ;;
    3)
        bash edge_node/setup_edge_node.sh
        ;;
    4)
        echo "Exiting."
        exit 0
        ;;
    *)
        echo "Invalid option. Exiting."
        exit 1
        ;;
esac