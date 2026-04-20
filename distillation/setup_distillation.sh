#!/bin/bash
# setup_distillation.sh
# Sets up the Python environment and KD framework (EasyDistill)

echo "=========================================="
echo "Setting up Local Model Distillation (EasyDistill)"
echo "=========================================="

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
cd "$DIR"

# Ensure python/pip are installed
if ! command -v python3 &> /dev/null; then
    echo "Python3 is not installed. Please install it first."
    exit 1
fi

echo "Creating Python virtual environment for distillation..."
python3 -m venv venv_distill
source venv_distill/bin/activate

echo "Installing HuggingFace Transformers, PyTorch, and EasyDistill requirements..."
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121
pip install transformers datasets accelerate peft bitsandbytes
pip install easydistill wandb trl

echo "=========================================="
echo "Distillation environment created!"
echo "To begin distilling a teacher model into Gemma 4 E4B, activate the environment:"
echo "source $DIR/venv_distill/bin/activate"
echo "Then run: python run_distill.py"
echo "=========================================="