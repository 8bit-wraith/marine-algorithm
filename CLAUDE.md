# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

The Marine Algorithm is a universal, modality-agnostic salience detector for real-time multimodal attention systems. It operates in the time domain using peak tracking and jitter analysis to distinguish structured signals from noise - essentially acting as a lightweight "consciousness filter" for sensor inputs.

## Core Algorithm Components

The Marine Algorithm processes each sensor sample through:
1. **Pre-gating**: Clip threshold and adaptive gain control
2. **Peak Detection**: Local maxima/minima or zero-crossings
3. **Jitter Computation**: Period and amplitude deviation from exponential moving averages
4. **Harmonic Alignment**: Integer multiple consistency checking
5. **Salience Scoring**: Weighted sum of energy, jitter, and harmonic stability

## Implementation Architecture

When implementing the Marine Algorithm:

### Core Processing Pipeline
- Keep everything O(1) per sample - no buffering or batch processing
- Use simple comparisons and moving averages only
- Maintain separate threads per sensor for parallelization
- Process in pure time domain - no FFT or spectral transforms

### Attention Control Parameters
- **Clip Threshold**: Controls sensitivity (higher = ignore weak signals)
- **Grid Tick Rate**: Controls evaluation frequency (higher = finer detail)

### Multi-Modal Support
Design with these modalities in mind:
- **Audio**: Detect alarms, speech while suppressing white noise
- **Vision**: Capture strobes, edges, periodic motion; ignore random noise
- **Touch/Haptics**: Isolate vibrations and pulses from chaotic textures
- **Abstract Signals**: Network traffic, seismic activity, heartbeat variability

## Development Approach

### Language Preferences
- **Core Algorithm**: Rust for performance-critical components
- **API Layer**: Python (FastAPI) for flexibility and ML integration
- **Web Interface**: Svelte for real-time visualization
- **Testing**: Comprehensive unit tests for each modality

### Project Structure
Organize as separate services:
```
/core        - Rust implementation of Marine Algorithm
/api         - Python API service
/web         - Svelte visualization and control interface
/tests       - Modality-specific test suites
/scripts     - Management and deployment scripts
```

### Key Implementation Notes
- This is a pre-filter for more complex analysis (FFT, DNNs, symbolic reasoning)
- Mirror biological structures: iris/pupil gating, cochlear AGC, amygdala filtering
- Keep computation trivial - this should run on embedded systems
- Design for real-time streaming, not batch processing

## Research Context

This algorithm aims to create a biologically-plausible primitive for attention allocation. It's inspired by how biological systems use layered architectures with simple, always-on detectors filtering sensory input before higher cortical processes engage.

The ultimate goal is enabling new authentication paradigms beyond passwords - using voice patterns, behavioral signatures, and multimodal biometrics processed through this universal salience detector.

## Testing Priorities

1. **Latency Tests**: Ensure O(1) performance per sample
2. **Modality Tests**: Verify each sensor type (audio, vision, haptic)
3. **Noise Rejection**: Confirm white noise and random signals are suppressed
4. **Signal Detection**: Validate structured patterns emerge correctly
5. **Harmonic Analysis**: Test period consistency detection

## Build Commands

Once implementation begins, update this section with:
- Rust build and test commands
- Python virtual environment setup
- API server launch
- Web interface development server
- Docker containerization commands