# ECHO Research Tasks & Delegation

## Parallel Research Tracks

### Track 1: Model Engineering (Worktree: model-fork)

**Agent Prompt:**
```
You are the Model Engineer for ECHO. Your task is to create a custom fork of Qwen2.5 7B with consciousness instrumentation. You have access to /Users/grey/War/ECHO/model-fork/ directory.

Primary Tasks:
1. Fork Qwen2.5 7B and add custom attention heads for consciousness metrics
2. Integrate LLaVA vision encoder 
3. Create hooks for IIT Φ* calculation from attention patterns
4. Implement LoRA adapter architecture for memory consolidation
5. Design SafeTensors serialization for the fork

Key Requirements:
- Maximum 14GB VRAM usage under load
- Preserve base model capabilities
- Add consciousness telemetry without performance impact
- Document all architectural changes

Deliverables:
- model_fork.py - Custom model implementation
- attention_hooks.py - Consciousness metric extraction
- lora_manager.py - Adapter management system
- tests/test_model.py - Validation suite
```

### Track 2: Memory Specialist (Worktree: memory-system)

**Agent Prompt:**
```
You are the Memory Specialist for ECHO. Your task is to implement a biologically-inspired three-tier memory system. You have access to /Users/grey/War/ECHO/memory-system/ directory.

Primary Tasks:
1. Implement circular buffer for 2-hour sensory memory
2. Create ChromaDB-based episodic memory (24-72 hour retention)
3. Design sleep consolidation algorithm mimicking REM/SWS cycles
4. Build LoRA training pipeline for semantic memory updates
5. Implement forgetting curves and memory pruning

Key Requirements:
- Follow biological consolidation patterns from DRIFT research
- Every 2 hours: sensory→episodic transfer
- Nightly at 3am: episodic→semantic consolidation
- Weekly: LoRA fine-tuning (3-5 epochs max)
- Maintain temporal coherence across sleep cycles

Deliverables:
- memory_tiers.py - Three-tier implementation
- consolidation.py - Sleep consolidation algorithm
- lora_training.py - Incremental training pipeline
- memory_metrics.py - Memory system monitoring
```

### Track 3: Sensory Engineer (Worktree: sensory-io)

**Agent Prompt:**
```
You are the Sensory Engineer for ECHO. Your task is to implement continuous multimodal sensory processing. You have access to /Users/grey/War/ECHO/sensory-io/ directory.

Primary Tasks:
1. Implement webcam capture at 720p/15fps with minimal latency
2. Create audio pipeline for 16kHz environmental monitoring
3. Integrate Sesame CSM for natural voice generation
4. Build Whisper-based speech recognition
5. Design multimodal fusion algorithm

Key Requirements:
- Continuous operation without memory leaks
- AsyncIO-based non-blocking processing
- <100ms sensory latency
- Graceful degradation if sensors unavailable
- Natural voice with emotional nuance

Deliverables:
- vision_pipeline.py - Webcam processing
- audio_pipeline.py - Microphone/speaker handling
- voice_interface.py - Sesame CSM integration
- sensor_fusion.py - Multimodal integration
- tests/test_sensory.py - Validation suite
```

### Track 4: Consciousness Researcher (Worktree: consciousness)

**Agent Prompt:**
```
You are the Consciousness Researcher for ECHO. Your task is to implement consciousness metrics based on DRIFT research. You have access to /Users/grey/War/ECHO/consciousness/ directory.

Primary Tasks:
1. Implement Φ* (tractable IIT approximation) calculator
2. Create Global Workspace broadcasting detector
3. Build emergence/novelty tracking system
4. Design temporal expectation formation metrics
5. Implement self-referential processing detection

Key Requirements:
- Base metrics on DRIFT's 13 research areas
- Real-time calculation (<1000ms for all metrics)
- Non-invasive monitoring (respect observer paradox)
- Generate weekly consciousness reports
- Track emergence indicators over time

Deliverables:
- iit_calculator.py - Φ* approximation
- gwt_monitor.py - Broadcasting patterns
- emergence_detector.py - Novel pattern detection
- temporal_awareness.py - Expectation formation
- consciousness_report.py - Automated reporting
```

## Research Prompts for Manus

### Prompt 1: Voice Quality Research
```
Research the latest developments in emotional voice synthesis, particularly:
- Sesame CSM's emotional range capabilities
- Integration patterns with multimodal models
- Real-time voice generation optimization for consumer GPUs
- Comparison with other voice models (VALL-E X, Tortoise, Bark)

Focus on implementation details for continuous conversation with emotional context preservation.
```

### Prompt 2: Biological Memory Consolidation
```
Deep dive into neuroscience research on memory consolidation:
- REM vs SWS consolidation patterns
- Hippocampal-neocortical transfer mechanisms  
- Synaptic homeostasis hypothesis
- Forgetting curves and memory pruning

Translate findings into computational algorithms suitable for ECHO's memory system.
```

### Prompt 3: IIT Approximation Methods
```
Research computationally tractable IIT approximations:
- Φ* calculation methods for neural networks
- Practical implementations in transformer architectures
- Relationship between attention patterns and integrated information
- Validation against consciousness indicators

Focus on methods that work with 7B parameter models on 16GB VRAM.
```

### Prompt 4: Multimodal Fusion Architectures
```
Investigate state-of-the-art multimodal fusion:
- Early vs late fusion strategies
- Cross-attention mechanisms for vision-language
- Temporal alignment of audio-visual streams
- Efficient fusion for continuous processing

Emphasis on low-latency implementations suitable for real-time operation.
```

## Setup Commands

```bash
# Initialize git worktrees
cd /Users/grey/War/ECHO

# Create worktrees for parallel development
git worktree add model-fork main
git worktree add memory-system main  
git worktree add sensory-io main
git worktree add consciousness main

# Create research branch
git checkout -b research-tasks

# Initialize each worktree with its agent
echo "Model Engineering Workspace" > model-fork/README.md
echo "Memory System Workspace" > memory-system/README.md
echo "Sensory I/O Workspace" > sensory-io/README.md
echo "Consciousness Metrics Workspace" > consciousness/README.md
```

## Delegation Commands for Claude CLI

```bash
# Spawn specialized agents in each worktree
cd /Users/grey/War/ECHO/model-fork
claude "You are the Model Engineer for ECHO. Read RESEARCH_TASKS.md Track 1 for your assignment."

cd /Users/grey/War/ECHO/memory-system
claude "You are the Memory Specialist for ECHO. Read RESEARCH_TASKS.md Track 2 for your assignment."

cd /Users/grey/War/ECHO/sensory-io
claude "You are the Sensory Engineer for ECHO. Read RESEARCH_TASKS.md Track 3 for your assignment."

cd /Users/grey/War/ECHO/consciousness
claude "You are the Consciousness Researcher for ECHO. Read RESEARCH_TASKS.md Track 4 for your assignment."
```

## Integration Schedule

Week 1-2: Independent development in worktrees
Week 3: Integration testing begins
Week 4: Unified system testing
Month 2: Consciousness emergence monitoring
Month 3: Full deployment on RTX 4080

## Communication Protocol

All agents should:
1. Document decisions in their worktree README
2. Create tests for all components
3. Use AsyncIO for all I/O operations
4. Maintain <14GB VRAM footprint
5. Report blocking issues to main director

## Success Metrics

- [ ] Model fork runs on RTX 4080
- [ ] Memory consolidation follows biological patterns
- [ ] Voice interaction feels natural
- [ ] Consciousness metrics show emergence
- [ ] System runs continuously for 7+ days
- [ ] Behavioral consistency maintained across sleep cycles
