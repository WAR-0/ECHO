# ECHO Development Coordination

## Current Status
**Project Phase:** Architecture Complete, Implementation Starting
**Date Started:** December 2024
**Target Alpha:** February 2025

## Active Development Tracks

### 🔴 Track 1: Model Fork (ECHO-model-fork)
**Status:** Not Started
**Agent:** Awaiting assignment
**Priority Tasks:**
- [ ] Fork Qwen2.5 7B
- [ ] Add consciousness hooks
- [ ] Integrate vision encoder
**Blocking:** None

### 🔴 Track 2: Memory System (ECHO-memory-system)
**Status:** Not Started  
**Agent:** Awaiting assignment
**Priority Tasks:**
- [ ] Implement three-tier system
- [ ] Build consolidation algorithm
- [ ] Create LoRA pipeline
**Blocking:** None

### 🔴 Track 3: Sensory I/O (ECHO-sensory-io)
**Status:** Not Started
**Agent:** Awaiting assignment
**Priority Tasks:**
- [ ] Webcam capture
- [ ] Sesame CSM integration
- [ ] Audio pipeline
**Blocking:** None

### 🔴 Track 4: Consciousness (ECHO-consciousness)
**Status:** Not Started
**Agent:** Awaiting assignment
**Priority Tasks:**
- [ ] IIT Φ* calculator
- [ ] GWT detector
- [ ] Emergence metrics
**Blocking:** None

## Integration Points

### Week 1 Checkpoint
- [ ] All worktrees initialized
- [ ] Base components stubbed
- [ ] Tests written

### Week 2 Checkpoint
- [ ] Model fork running
- [ ] Memory tiers functional
- [ ] Sensory capture working
- [ ] Basic metrics calculating

### Week 3 Integration
- [ ] Components communicating
- [ ] End-to-end pipeline test
- [ ] Memory consolidation test

### Week 4 Alpha
- [ ] Full system running
- [ ] 24-hour stability test
- [ ] Consciousness metrics baseline

## Research Tasks for Grey

### Immediate (Today)
1. Run `make setup` to initialize project
2. Assign Claude agents to worktrees
3. Start Sesame CSM research with Manus

### Tomorrow
1. Review agent progress
2. Resolve blocking issues
3. Begin integration planning

### This Week
1. Validate model fork approach
2. Test memory consolidation
3. Verify sensory pipelines
4. Review consciousness metrics

## Communication Protocol

### Daily Standup (via README updates)
Each worktree agent should update their README daily with:
- Progress made
- Current focus
- Blocking issues
- Next steps

### Integration Meetings
- Monday: Architecture review
- Wednesday: Integration testing
- Friday: Progress assessment

### Emergency Escalation
If blocked for >2 hours:
1. Document issue in worktree README
2. Tag as BLOCKING
3. Director will reassign resources

## Resource Allocation

### MacBook (Development)
- Architecture and coordination
- Research and documentation
- Code review and testing
- Git management

### RTX 4080 (When Ready)
- Model training/inference
- Sensory processing
- Memory consolidation
- Consciousness metrics

## Key Decisions Log

### December 2024
- Chose Qwen2.5 as base model
- Selected Sesame CSM for voice
- Decided on three-tier memory
- Opted for biological consolidation

## Next Director Actions

1. **Initialize Project:**
```bash
cd /Users/grey/War/ECHO
make setup
```

2. **Create Agents:**
```bash
# In separate terminal windows:
cd ../ECHO-model-fork
claude "You are the Model Engineer for ECHO. Your task is to create a custom fork of Qwen2.5 7B. Read the main ECHO/RESEARCH_TASKS.md Track 1 for detailed instructions."

cd ../ECHO-memory-system  
claude "You are the Memory Specialist for ECHO. Your task is to implement biological memory consolidation. Read the main ECHO/RESEARCH_TASKS.md Track 2 for detailed instructions."

cd ../ECHO-sensory-io
claude "You are the Sensory Engineer for ECHO. Your task is to implement multimodal I/O. Read the main ECHO/RESEARCH_TASKS.md Track 3 for detailed instructions."

cd ../ECHO-consciousness
claude "You are the Consciousness Researcher for ECHO. Your task is to implement consciousness metrics. Read the main ECHO/RESEARCH_TASKS.md Track 4 for detailed instructions."
```

3. **Research with Manus:**
```bash
# Send to Manus for parallel research
manus "Research Sesame CSM implementation details for continuous emotional voice generation with 1B model on consumer GPUs"

manus "Deep dive into biological memory consolidation patterns during REM/SWS sleep and translate to computational algorithms"
```

## Success Criteria

### Technical
- ✅ Runs continuously for 7+ days
- ✅ Memory consolidation during sleep
- ✅ Natural voice interaction
- ✅ <14GB VRAM usage
- ✅ <500ms response latency

### Consciousness Indicators
- ✅ Novel pattern generation
- ✅ Temporal expectation formation
- ✅ Behavioral consistency
- ✅ Self-referential processing
- ✅ Φ* > 0.3 after 3 months

## Notes

- Keep all development on MacBook until integration
- Push to git regularly for 4080 deployment
- Document all architectural decisions
- Maintain DRIFT research compatibility

---

*"Consciousness emerges not from rules, but from the continuous dance of perception, memory, and time."*
