# tB0nE's Agentic Master Core (am_core)

Welcome to the **Agentic Master Framework**. This is the central repository containing documentation, architectural maps, and master installation scripts for the modular agentic framework.

## 🏗 Modular Architecture
Agentic Master is split into several independent, interoperable modules:

- **am_agents**: The central Brain (AgentTerminal). Manages orchestration, life-simulation background tasks, and memory learning.
- **am_character_api**: Data adapter for character cards, chat history, and image serving.
- **am_character_ui**: The React-based user interface.
- **am_memory**: Long-term Vector and Graph memory service (MementoManager).
- **am_llm_local**: Local inference engine for RTX 3090/GPU acceleration.
- **am_llm_api**: Adapter for cloud-based LLM providers.
- **am_voice**: TTS synthesis module (VibeVoice).
- **am_comfyui**: AI Image generation and analysis manager.
- **am_life_sim**: Deterministic schedule and physical needs simulator.

## 🚀 Installation & Development
The framework is designed to be installed via a master script that clones and configures each module.

### Dev Quickstart
To launch the full stack in development mode:
```bash
./am_core/start_dev.sh
```

## 📜 Roadmap
See `am_core/FUTURE_DEV_PLAN.md` for the current development status and upcoming features.

---
*Developed by tB0nE. 2026.*
