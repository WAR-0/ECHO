#!/bin/bash
# ECHO Project Initialization Script

echo "==================================="
echo "ECHO Project Setup"
echo "==================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if we're in the ECHO directory
if [[ ! "$PWD" == */ECHO ]]; then
    echo -e "${RED}Error: Please run this script from the ECHO directory${NC}"
    exit 1
fi

echo -e "${GREEN}Setting up ECHO project structure...${NC}"

# Create main directories
directories=(
    "core/model"
    "core/memory"
    "core/consciousness"
    "core/sensory"
    "integrations/voice"
    "integrations/vision"
    "integrations/drift"
    "experiments"
    "docs"
    "tests"
    "data/memories"
    "data/models"
    "configs"
)

for dir in "${directories[@]}"; do
    mkdir -p "$dir"
    echo "Created: $dir"
done

# Create .gitignore
cat > .gitignore << 'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
env/
venv/
.venv

# Model files
*.bin
*.safetensors
*.ckpt
*.pth

# Data files
data/memories/*
!data/memories/.gitkeep
*.db
*.sqlite

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Logs
logs/
*.log

# Environment
.env
.env.local

# Temporary
tmp/
temp/
EOF

echo -e "${GREEN}Created .gitignore${NC}"

# Create Python requirements
cat > requirements.txt << 'EOF'
# Core ML
torch>=2.0.0
transformers>=4.35.0
safetensors>=0.4.0
peft>=0.7.0  # For LoRA
accelerate>=0.25.0

# Vision
Pillow>=10.0.0
opencv-python>=4.8.0
torchvision>=0.15.0

# Audio
librosa>=0.10.0
soundfile>=0.12.0
pyaudio>=0.2.13

# Vector Database
chromadb>=0.4.0
sentence-transformers>=2.2.0

# Inference
vllm>=0.2.0
ray>=2.8.0

# Monitoring
wandb>=0.16.0
tensorboard>=2.15.0

# Utils
numpy>=1.24.0
scipy>=1.11.0
pandas>=2.0.0
tqdm>=4.66.0
python-dotenv>=1.0.0
pyyaml>=6.0

# Async
aiohttp>=3.9.0
asyncio>=3.4.3

# Testing
pytest>=7.4.0
pytest-asyncio>=0.21.0
pytest-cov>=4.1.0
EOF

echo -e "${GREEN}Created requirements.txt${NC}"

# Create environment file template
cat > .env.template << 'EOF'
# ECHO Configuration

# Model Paths
MODEL_PATH=/data/models
CHECKPOINT_PATH=/data/checkpoints

# Memory Settings
MEMORY_PATH=/data/memories
CONSOLIDATION_HOUR=3
EPISODIC_RETENTION_HOURS=72

# Hardware
CUDA_DEVICE=0
VRAM_LIMIT_GB=14

# Sensory Settings
CAMERA_INDEX=0
CAMERA_RESOLUTION=720p
CAMERA_FPS=15
AUDIO_SAMPLE_RATE=16000

# API Keys (if needed)
HUGGINGFACE_TOKEN=
WANDB_API_KEY=

# Debug
DEBUG=false
LOG_LEVEL=INFO
EOF

echo -e "${GREEN}Created .env.template${NC}"

# Create main configuration
cat > configs/echo_config.yaml << 'EOF'
# ECHO System Configuration

system:
  name: "ECHO"
  version: "0.1.0"
  debug: false

model:
  base_model: "Qwen/Qwen2.5-7B"
  vision_model: "llava-hf/llava-1.5-7b-hf"
  voice_model: "sesame/csm-1b"
  device: "cuda"
  dtype: "float16"
  max_length: 8192

memory:
  sensory_buffer_hours: 2
  episodic_retention_days: 3
  consolidation_schedule: "0 3 * * *"  # 3 AM daily
  lora:
    rank: 16
    alpha: 32
    dropout: 0.1
    target_modules: ["q_proj", "v_proj"]
    epochs_per_consolidation: 3
    learning_rate: 1e-5

sensory:
  vision:
    resolution: [1280, 720]
    fps: 15
    codec: "h264"
  audio:
    sample_rate: 16000
    channels: 1
    chunk_duration: 0.5

consciousness:
  metrics:
    phi_star:
      enabled: true
      update_interval: 1000  # ms
    gwt:
      enabled: true
      broadcast_threshold: 0.7
    emergence:
      enabled: true
      novelty_threshold: 0.8
  reporting:
    frequency: "weekly"
    include_visualizations: true

voice:
  model: "sesame/csm-1b"
  speaker_id: 0
  max_length_ms: 10000
  emotion_modulation: true
EOF

echo -e "${GREEN}Created configs/echo_config.yaml${NC}"

# Create initialization marker files
touch data/memories/.gitkeep
touch data/models/.gitkeep

echo -e "${YELLOW}==================================="
echo "Setup complete!"
echo "==================================="
echo ""
echo "Next steps:"
echo "1. Copy .env.template to .env and configure"
echo "2. Install Python dependencies: pip install -r requirements.txt"
echo "3. Initialize git: git init"
echo "4. Set up worktrees: ./scripts/init_worktrees.sh"
echo -e "===================================${NC}"
