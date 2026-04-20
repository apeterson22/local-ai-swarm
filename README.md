# Local AI Swarm & Distillation Framework

This repository provides a modular, fully local framework for building an "Agent Swarm." It is designed to deploy a primary "Teacher" node on a powerful desktop/server, distil its advanced knowledge into a lightweight "Student" model, and deploy that student onto mobile edge nodes (like Raspberry Pis) that broadcast themselves across the local network.

## Directory Structure

*   `/scripts/` - Scripts for configuring the primary local server (e.g., your desktop).
*   `/distillation/` - Python environment and PyTorch scaffolding for running Knowledge Distillation via `EasyDistill`.
*   `/edge_node/` - Deployment scripts to run on a Raspberry Pi (or similar low-power device) so it joins the swarm.

## 1. Setting up the Primary Swarm Node

The primary node acts as the heavy lifter. It runs a larger model (e.g., Gemma 4 31B or 26B MoE) locally via Ollama. 

**Critical Optimization:** By default, Ollama unloads models to save VRAM, causing massive spin-up latency for agents. The provided script permanently locks the model in memory (`OLLAMA_KEEP_ALIVE=-1`) and broadcasts the node to your entire local network (`OLLAMA_HOST=0.0.0.0`).

```bash
cd scripts/
chmod +x setup_ollama.sh
./setup_ollama.sh
```

## 2. Distilling Cloud Intelligence Locally

To get advanced tool-calling and agentic reasoning onto a Raspberry Pi, we cannot run a massive model. Instead, we use Knowledge Distillation (KD) to train a tiny model (e.g., Gemma 4 E4B) to explicitly mimic the logical pathways of a larger model.

1.  Navigate to the distillation folder.
2.  Run the setup script to install `EasyDistill`, `HuggingFace Transformers`, `PyTorch`, and `PEFT` (for 4-bit LoRA tuning).
3.  Modify `run_distill.py` to point to your specific dataset (e.g., synthetic logs of successful tool calls).

```bash
cd distillation/
chmod +x setup_distillation.sh
./setup_distillation.sh
source venv_distill/bin/activate
python run_distill.py
```

## 3. Deploying the Edge Node (Raspberry Pi)

Once your tiny model is distilled and exported to GGUF format, you can deploy it to a mobile Assistant node (Raspberry Pi 4 or 5). 

The Edge node script configures the Pi to install a lightweight runner, permanently lock the model into its RAM, and bind to `0.0.0.0` so it can communicate with the rest of the house's network swarm.

```bash
# Run this on the Raspberry Pi
cd edge_node/
chmod +x setup_edge_node.sh
./setup_edge_node.sh
```

## Swarm Routing Logic (Next Steps)

With the primary node on your desktop and edge nodes moving around the house on Pis, your master agent routing script can now intelligently dispatch tasks:
*   **Simple Queries (Lights, basic Q&A, formatting):** Route to `http://<pi-ip>:11434` to hit the distilled Edge agent for instant, low-power response.
*   **Complex Queries (Coding, Deep OSINT, Planning):** Route to `http://<desktop-ip>:11434` to hit the heavy-lifter node.