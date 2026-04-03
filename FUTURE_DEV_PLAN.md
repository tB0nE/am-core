# AgenticMaster: Future Development Roadmap

This document outlines the path from the current **Modular Prototype (Bones)** to a production-ready, highly intelligent, and easily deployable **Unified Agentic Framework**.

## 🏗 Current Status: The "Bones" Phase (Completed)
- [x] **Modular Microservices**: LLM, API, Comfy, TTS, LifeSim, and CharacterManager are independent.
- [x] **The 3-Agent Chain**: Reliable delegation from Analysis -> Task -> Personality.
- [x] **Push Communication**: Async callback architecture to prevent deadlocks.
- [x] **GPU Acceleration**: RTX 3090 fully utilized via CUDA-enabled local engine.
- [x] **Basic Assets**: Image generation and voice synthesis are functional.

---

## 💎 Phase 6: Deep Polish & Robustness (Next Priority)
*Goal: Move from "It works if I'm careful" to "It never breaks."*

- **Prompt Hardening**: Refine System Prompts for Analyzer and Drafter to ensure 100% adherence to JSON and `request_id` passing.
- **Graceful Degradation**: 
    - Handle cases where ComfyUI or TTS services are offline without timing out the main chat.
    - Implement "Camera Broken" or "Voice Lost" in-character error messages.
- **TUI Evolution**: Rebuild the AgentTerminal UI to support full scrolling, color-coded agent statuses, and multi-window monitoring.
- **Process Management**: Enhance `start_dev.sh` to automatically detect port conflicts and manage zombie processes more aggressively.

## 🧠 Phase 7: The "Soul" (Vector Memory Integration)
*Goal: Give the characters long-term recall using the MementoManager.*

- **Connector Tool**: Implement `search_memory` and `store_memory` in the Analyzer using the MementoManager API.
- **Context Ranking**: Implement logic to only inject the most relevant memories into the prompt to keep context small and fast.
- **Shared Memory**: Allow specialized agents (like a "Lore Master") to write to a shared namespace that all characters can access.

## ❤️ Phase 8: The "Heart" (Emotional LifeSim)
*Goal: Add depth to the LifeSim with decaying stats and mood swings.*

- **Stat System**: Add `Social`, `Hunger`, `Energy`, and `Mood` to the character state.
- **Decay Logic**: Implement a background ticker that reduces stats over time based on the schedule (e.g., Working reduces Energy).
- **Behavioral Influence**: The Analyzer will check stats and tell the Presenter: *"Anya is currently very hungry and tired,"* altering the tone of her response.

## 👁️ Phase 9: The "Eyes" (Vision Integration)
*Goal: Allow agents to "see" and respond to images uploaded by the user.*

- **Vision Tool**: Integrate Florence-2 or LLaVA into the `LocalLLM` module.
- **Multimodal Pipeline**: Update the Analyzer to detect image attachments and call the Vision tool before delegating to the Drafter.

## 📦 Phase 10: Infrastructure & The Master Installer
*Goal: Make the framework shareable and easily installed.*

- **Repo Splitting**: Move each module (TTS, Comfy, etc.) into its own GitHub repository.
- **Unified Setup Script**: A Python-based master installer that:
    1. Prompts for which modules to install.
    2. Clones the selected repos.
    3. Sets up individual virtual environments or a shared one.
    4. Generates a master `.env` file.
- **Docker Support**: Containerize the services for even easier deployment across different hardware.

---
*Created by Gemini CLI for Tyrone. March 2026.*
