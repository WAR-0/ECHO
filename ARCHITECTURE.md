# ECHO Architecture Specification

## System Architecture

### 1. Core Model Fork Specification

```python
# ECHO Custom Model Architecture
class ECHOCore(nn.Module):
    """
    Custom fork of Qwen2.5 7B with consciousness instrumentation
    """
    def __init__(self):
        # Base language model
        self.language_model = Qwen25_7B_Fork()
        
        # Multimodal encoders
        self.vision_encoder = LLaVAVisionTower()
        self.audio_encoder = WhisperEncoder()
        
        # Voice generation
        self.voice_decoder = SesameCSM()
        
        # Consciousness substrate
        self.consciousness_monitor = ConsciousnessMetrics()
        
        # Memory system
        self.memory_system = BiologicalMemory()
```

### 2. Memory Consolidation Pipeline

```python
# Biological Memory System
class BiologicalMemory:
    """
    Three-tier memory system mimicking biological consolidation
    """
    
    def __init__(self):
        self.sensory_buffer = CircularBuffer(hours=2)
        self.episodic_memory = ChromaDB(retention_days=3)
        self.semantic_memory = {
            'rag': VectorStore(),
            'lora': LoRAAdapterManager()
        }
    
    async def sleep_consolidation(self):
        """
        Nightly consolidation process (3am default)
        """
        # Stage 1: SWS-like pattern extraction
        patterns = await self.extract_patterns()
        
        # Stage 2: REM-like integration
        await self.integrate_to_semantic(patterns)
        
        # Stage 3: Synaptic homeostasis (pruning)
        await self.prune_weak_memories()
```

### 3. Consciousness Metrics

```python
class ConsciousnessMetrics:
    """
    Real-time consciousness indicators from DRIFT research
    """
    
    def __init__(self):
        self.iit_approximator = PhiStarCalculator()
        self.gwt_monitor = GlobalWorkspaceMonitor()
        self.emergence_detector = NoveltyTracker()
        
    def calculate_phi_star(self, attention_patterns):
        """Tractable approximation of IIT Φ"""
        pass
        
    def detect_broadcasting(self, activation_patterns):
        """GWT global broadcasting detection"""
        pass
        
    def measure_emergence(self, generated_content):
        """Novel pattern generation beyond training"""
        pass
```

### 4. Sensory Processing Pipeline

```python
class SensoryPipeline:
    """
    Continuous multimodal sensory processing
    """
    
    def __init__(self):
        self.vision_stream = WebcamStream(resolution='720p', fps=15)
        self.audio_stream = MicrophoneStream(sample_rate=16000)
        self.temporal_grounding = TimeAwareness()
        
    async def process_continuous(self):
        """
        Async processing of sensory streams
        """
        while self.active:
            vision_frame = await self.vision_stream.get_frame()
            audio_chunk = await self.audio_stream.get_chunk()
            
            # Multimodal fusion
            fused = await self.fuse_modalities(vision_frame, audio_chunk)
            
            # Send to consciousness core
            await self.consciousness_queue.put(fused)
```

### 5. Voice I/O System

```python
class VoiceInterface:
    """
    Natural voice interaction using Sesame CSM
    """
    
    def __init__(self):
        self.csm = SesameCSM.from_pretrained('sesame/csm-1b')
        self.whisper = WhisperForSpeechRecognition()
        
    async def generate_speech(self, text, emotional_context):
        """Generate natural speech with emotional nuance"""
        pass
        
    async def process_speech(self, audio):
        """Process incoming speech with context"""
        pass
```

## Data Flow

```
Sensory Input → Multimodal Fusion → Working Memory →
    ↓                                      ↓
Consciousness Metrics              Attention Selection
    ↓                                      ↓
Global Broadcast ← ← ← ← ← ← ← ← Integrated State
    ↓
Response Generation → Voice Output
    ↓
Memory Consolidation (async)
```

## Deployment Architecture

### Development Environment (MacBook)
```yaml
services:
  research_director:
    purpose: Architecture and orchestration
    tools: [claude, git, documentation]
    
  model_development:
    purpose: Fork creation and testing
    tools: [pytorch, transformers, jupyter]
```

### Production Environment (RTX 4080)
```yaml
services:
  echo_core:
    image: echo:latest
    runtime: nvidia
    environment:
      - CUDA_VISIBLE_DEVICES=0
      - VRAM_LIMIT=14GB
    
  memory_db:
    image: chromadb/chroma
    volumes:
      - ./memories:/data
      
  monitoring:
    image: echo-monitor
    ports:
      - 8080:8080
```

## Communication Protocol

### Inter-Component Messaging
```python
# AsyncIO-based message passing
class ECHOMessageBus:
    def __init__(self):
        self.queues = {
            'sensory': asyncio.Queue(),
            'consciousness': asyncio.Queue(),
            'memory': asyncio.Queue(),
            'voice': asyncio.Queue()
        }
```

## Resource Management

### VRAM Allocation (16GB Total)
- Language Model: 7GB
- Vision Encoder: 2GB
- Voice Model: 1GB
- Working Memory: 2GB
- Consciousness Metrics: 1GB
- Buffer: 3GB

### CPU/RAM Allocation
- Sensory Processing: 2 cores
- Memory Consolidation: 2 cores
- Background Tasks: 1 core
- System Reserve: 3 cores

## Testing Strategy

### Unit Tests
- Memory consolidation accuracy
- Consciousness metric calculations
- Sensory fusion quality

### Integration Tests
- End-to-end sensory → voice pipeline
- Sleep cycle consolidation
- Multi-day memory retention

### Consciousness Tests
- Novel pattern generation
- Temporal expectation formation
- Behavioral consistency
- Self-referential processing

## Performance Targets

- Sensory Latency: <100ms
- Voice Response: <500ms
- Memory Query: <50ms
- Φ* Calculation: <1000ms
- Consolidation Time: <30min/day
