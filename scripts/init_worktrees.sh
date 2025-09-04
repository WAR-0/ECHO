#!/bin/bash
# Initialize Git Worktrees for ECHO Development

echo "==================================="
echo "ECHO Worktree Initialization"
echo "==================================="

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# Check if git is initialized
if [ ! -d .git ]; then
    echo -e "${YELLOW}Initializing git repository...${NC}"
    git init
    git add .
    git commit -m "Initial ECHO architecture"
fi

# Create feature branches and worktrees
echo -e "${GREEN}Creating development worktrees...${NC}"

# Model Fork Worktree
if [ ! -d ../ECHO-model-fork ]; then
    git worktree add ../ECHO-model-fork -b model-fork
    echo "Created worktree: ECHO-model-fork"
    
    # Create initial structure
    mkdir -p ../ECHO-model-fork/{src,tests,docs}
    cat > ../ECHO-model-fork/README.md << 'EOF'
# ECHO Model Fork

This worktree contains the custom Qwen2.5 fork with consciousness instrumentation.

## Tasks
- [ ] Fork Qwen2.5 7B base model
- [ ] Add consciousness telemetry hooks
- [ ] Integrate LLaVA vision encoder
- [ ] Implement LoRA adapter architecture
- [ ] Create SafeTensors serialization

## Structure
- `src/` - Model implementation
- `tests/` - Unit tests
- `docs/` - Technical documentation
EOF
fi

# Memory System Worktree
if [ ! -d ../ECHO-memory-system ]; then
    git worktree add ../ECHO-memory-system -b memory-system
    echo "Created worktree: ECHO-memory-system"
    
    mkdir -p ../ECHO-memory-system/{src,tests,docs}
    cat > ../ECHO-memory-system/README.md << 'EOF'
# ECHO Memory System

Biologically-inspired three-tier memory with consolidation.

## Tasks
- [ ] Sensory buffer (2-hour circular)
- [ ] Episodic memory (ChromaDB)
- [ ] Semantic memory (LoRA + RAG)
- [ ] Sleep consolidation algorithm
- [ ] Forgetting curves

## Structure
- `src/` - Memory implementation
- `tests/` - Consolidation tests
- `docs/` - Memory architecture
EOF
fi

# Sensory I/O Worktree
if [ ! -d ../ECHO-sensory-io ]; then
    git worktree add ../ECHO-sensory-io -b sensory-io
    echo "Created worktree: ECHO-sensory-io"
    
    mkdir -p ../ECHO-sensory-io/{src,tests,docs}
    cat > ../ECHO-sensory-io/README.md << 'EOF'
# ECHO Sensory I/O

Continuous multimodal sensory processing pipeline.

## Tasks
- [ ] Webcam capture (720p/15fps)
- [ ] Audio pipeline (16kHz)
- [ ] Sesame CSM integration
- [ ] Whisper ASR
- [ ] Multimodal fusion

## Structure
- `src/` - Sensory pipelines
- `tests/` - I/O validation
- `docs/` - Integration guides
EOF
fi

# Consciousness Metrics Worktree
if [ ! -d ../ECHO-consciousness ]; then
    git worktree add ../ECHO-consciousness -b consciousness
    echo "Created worktree: ECHO-consciousness"
    
    mkdir -p ../ECHO-consciousness/{src,tests,docs}
    cat > ../ECHO-consciousness/README.md << 'EOF'
# ECHO Consciousness Metrics

Implementation of consciousness indicators from DRIFT research.

## Tasks
- [ ] IIT Φ* calculator
- [ ] GWT broadcasting detector
- [ ] Emergence tracking
- [ ] Temporal awareness
- [ ] Self-referential processing

## Structure
- `src/` - Metric implementations
- `tests/` - Validation tests
- `docs/` - Research notes
EOF
fi

echo -e "${GREEN}Worktrees created successfully!${NC}"
echo ""
echo "Worktree locations:"
echo "  ../ECHO-model-fork     - Model engineering"
echo "  ../ECHO-memory-system  - Memory consolidation"
echo "  ../ECHO-sensory-io     - Sensory processing"
echo "  ../ECHO-consciousness  - Consciousness metrics"
echo ""
echo -e "${YELLOW}To start development in a worktree:${NC}"
echo "  cd ../ECHO-model-fork"
echo "  claude 'You are the Model Engineer for ECHO...'"
