#!/bin/bash

# AgenticMaster Dev Startup Script
# Starts everything: Brain, Backend, and Frontend.

ROOT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
VENV_ACTIVATE="$ROOT_DIR/venv/bin/activate"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${GREEN}🚀 Launching AgenticMaster Full Dev Stack...${NC}"

# Function to kill all background processes on exit
cleanup() {
    echo -e "\n${YELLOW}🛑 Shutting down all services...${NC}"
    # Kill the background process groups
    [ -n "$MM_PID" ] && kill -TERM -$MM_PID 2>/dev/null
    [ -n "$CM_PID" ] && kill -TERM -$CM_PID 2>/dev/null
    [ -n "$CL_PID" ] && kill -TERM -$CL_PID 2>/dev/null
    [ -n "$FE_PID" ] && kill -TERM -$FE_PID 2>/dev/null
    exit
}
trap cleanup SIGINT SIGTERM EXIT

# 0. Start am_memory (Long-Term Memory)
echo -e "${YELLOW}Starting am_memory on port 7087...${NC}"
MM_DIR="$ROOT_DIR/am_memory"
if [ -d "$MM_DIR" ]; then
    cd "$MM_DIR"
    ./start_api.sh > "$ROOT_DIR/am_memory.log" 2>&1 &
    MM_PID=$!
    cd "$ROOT_DIR"
else
    echo -e "${RED}⚠️ am_memory not found at $MM_DIR. Skipping.${NC}"
fi

# 1. Start am_character_api (Backend)
echo -e "${YELLOW}Starting am_character_api on port 6923...${NC}"
source "$VENV_ACTIVATE"
set -m # Enable job control
PYTHONPATH="$ROOT_DIR" python "$ROOT_DIR/am_character_api/main.py" > "$ROOT_DIR/am_character_api.log" 2>&1 &
CM_PID=$!

# 1b. Start Callback Listener
echo -e "${YELLOW}Starting Callback Listener on port 6924...${NC}"
PYTHONPATH="$ROOT_DIR" python "$ROOT_DIR/am_character_api/callback_listener.py" > "$ROOT_DIR/CallbackListener.log" 2>&1 &
CL_PID=$!

# 2. Start Frontend (Vite)
echo -e "${YELLOW}Starting React Frontend on port 2369...${NC}"
cd "$ROOT_DIR/am_character_ui"
npm run dev > "$ROOT_DIR/Frontend.log" 2>&1 &
FE_PID=$!
cd "$ROOT_DIR"

# 3. Start am_agents (The Brain - In Foreground)
echo -e "${GREEN}Starting am_agents Brain (Interactive)...${NC}"
cd "$ROOT_DIR"
./run_framework.sh
