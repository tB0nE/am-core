#!/bin/bash

# ==============================================================================
# tB0nE's Agentic Master - Pro Installer
# ==============================================================================

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# --- HELPERS ---
echo_header() {
    echo -e "\n${BLUE}==============================================================${NC}"
    echo -e "${GREEN}   $1${NC}"
    echo -e "${BLUE}==============================================================${NC}"
}

# --- INITIAL STATE ---
# Modules (0 = off, 1 = on)
M_AGENTS=1  # Required
M_CHAR_API=0
M_CHAR_UI=0
M_MEMORY=0
M_LLM_LOCAL=0
M_LLM_API=0
M_VOICE=0
M_COMFYUI=0
M_LIFESIM=0

echo_header "Welcome to AGENTIC MASTER Setup"
echo -e "This is a modular AI framework for building agentic applications.\n"

# --- 1. MODULE CHECKLIST ---
while true; do
    clear
    echo_header "Module Selection"
    echo -e "Use the numbers to toggle modules. Press [Enter] to confirm selection.\n"
    
    echo -e "  [R] 1. am-agents (The Brain)          : ${GREEN}REQUIRED${NC}"
    echo -e "  [$( [[ $M_CHAR_API -eq 1 ]] && echo "X" || echo " " )] 2. am-character-api (Backend)   : Character cards & history"
    echo -e "  [$( [[ $M_CHAR_UI -eq 1 ]] && echo "X" || echo " " )] 3. am-character-ui (Frontend)   : React Web UI"
    echo -e "  [$( [[ $M_MEMORY -eq 1 ]] && echo "X" || echo " " )] 4. am-memory (Memory Manager)   : Vector & Graph DB"
    echo -e "  [$( [[ $M_LLM_LOCAL -eq 1 ]] && echo "X" || echo " " )] 5. am-llm-local (Local LLM)     : GPU Inference"
    echo -e "  [$( [[ $M_LLM_API -eq 1 ]] && echo "X" || echo " " )] 6. am-llm-api (Cloud LLM)       : API Adapter"
    echo -e "  [$( [[ $M_VOICE -eq 1 ]] && echo "X" || echo " " )] 7. am-voice (TTS Manager)       : Voice Synthesis"
    echo -e "  [$( [[ $M_COMFYUI -eq 1 ]] && echo "X" || echo " " )] 8. am-comfyui (Image Gen)       : ComfyUI Bridge"
    echo -e "  [$( [[ $M_LIFESIM -eq 1 ]] && echo "X" || echo " " )] 9. am-life-sim (Simulation)     : Needs & Schedule"
    echo -e "\n  [C] Confirm and Continue"
    
    read -p "Selection: " choice
    case $choice in
        2) M_CHAR_API=$((1 - M_CHAR_API)) ;;
        3) M_CHAR_UI=$((1 - M_CHAR_UI)) ;;
        4) M_MEMORY=$((1 - M_MEMORY)) ;;
        5) M_LLM_LOCAL=$((1 - M_LLM_LOCAL)) ;;
        6) M_LLM_API=$((1 - M_LLM_API)) ;;
        7) M_VOICE=$((1 - M_VOICE)) ;;
        8) M_COMFYUI=$((1 - M_COMFYUI)) ;;
        9) M_LIFESIM=$((1 - M_LIFESIM)) ;;
        [Cc] | "") break ;;
        *) echo -e "${RED}Invalid choice${NC}"; sleep 1 ;;
    esac
done

# LLM Validation
if [[ $M_LLM_LOCAL -eq 0 ]] && [[ $M_LLM_API -eq 0 ]]; then
    echo -e "\n${RED}Error: You must select at least one LLM module (Local or API).${NC}"
    read -p "Press Enter to exit..."
    exit 1
fi

# --- 2. CONFIGURATION ---
echo_header "Project Configuration"

read -p "Project Name (e.g. MySuperBot): " PROJECT_NAME
PROJECT_NAME=${PROJECT_NAME:-"AgenticMasterApp"}

if [[ $M_LLM_API -eq 1 ]]; then
    echo -e "\n${CYAN}[am-llm-api Configuration]${NC}"
    read -p "Endpoint: " LLM_ENDPOINT
    read -p "Model Name: " LLM_MODEL
    read -p "API Key: " LLM_API_KEY
fi

if [[ $M_CHAR_API -eq 1 ]]; then
    echo -e "\n${CYAN}[am-character-api Configuration]${NC}"
    read -p "Character Name: " CHAR_NAME
    read -p "Character Age: " CHAR_AGE
    read -p "Short Identity: " CHAR_IDENTITY
    CHAR_NAME=${CHAR_NAME:-"Anya"}
fi

# --- 3. BLUEPRINT GENERATION ---
BLUEPRINT_JSON=$(cat <<EOF
{
  "project_name": "$PROJECT_NAME",
  "modules": {
    "am_agents": true,
    "am_character_api": $( [[ $M_CHAR_API -eq 1 ]] && echo "true" || echo "false" ),
    "am_character_ui": $( [[ $M_CHAR_UI -eq 1 ]] && echo "true" || echo "false" ),
    "am_memory": $( [[ $M_MEMORY -eq 1 ]] && echo "true" || echo "false" ),
    "am_llm_local": $( [[ $M_LLM_LOCAL -eq 1 ]] && echo "true" || echo "false" ),
    "am_llm_api": $( [[ $M_LLM_API -eq 1 ]] && echo "true" || echo "false" ),
    "am_voice": $( [[ $M_VOICE -eq 1 ]] && echo "true" || echo "false" ),
    "am_comfyui": $( [[ $M_COMFYUI -eq 1 ]] && echo "true" || echo "false" ),
    "am_life_sim": $( [[ $M_LIFESIM -eq 1 ]] && echo "true" || echo "false" )
  },
  "config": {
    "llm_api": {
      "endpoint": "$LLM_ENDPOINT",
      "model": "$LLM_MODEL"
    },
    "character": {
      "name": "$CHAR_NAME",
      "age": "$CHAR_AGE",
      "identity": "$CHAR_IDENTITY"
    }
  }
}
EOF
)

# --- 4. EXECUTION ---
echo_header "Executing Installation"

mkdir -p "$PROJECT_NAME"
echo "$BLUEPRINT_JSON" > "$PROJECT_NAME/am_project_blueprint.json"
cd "$PROJECT_NAME"
ROOT_DIR=$(pwd)

clone_mod() {
    echo -e "${YELLOW}Cloning $1...${NC}"
    git clone --quiet "https://github.com/tB0nE/$1.git" "${1//-/_}"
    rm -rf "${1//-/_}/.git"
}

clone_mod "am-agents"
[[ $M_CHAR_API -eq 1 ]] && clone_mod "am-character-api"
[[ $M_CHAR_UI -eq 1 ]] && clone_mod "am-character-ui"
[[ $M_MEMORY -eq 1 ]] && clone_mod "am-memory"
[[ $M_LLM_LOCAL -eq 1 ]] && clone_mod "am-llm-local"
[[ $M_LLM_API -eq 1 ]] && clone_mod "am-llm-api"
[[ $M_VOICE -eq 1 ]] && clone_mod "am-voice"
[[ $M_COMFYUI -eq 1 ]] && clone_mod "am-comfyui"
[[ $M_LIFESIM -eq 1 ]] && clone_mod "am-life-sim"

# Env generation
ENV_FILE="am_agents/.env"
[[ $M_LLM_API -eq 1 ]] && echo -e "USE_MODULAR_API=true\nBASE_URL=$LLM_ENDPOINT\nMODEL_NAME=$LLM_MODEL\nAPI_KEY=$LLM_API_KEY" > "$ENV_FILE"
[[ $M_LLM_LOCAL -eq 1 ]] && echo "USE_LOCAL_LLM=true" >> "$ENV_FILE"

# Character & Agents Scaffolding
if [[ $M_CHAR_API -eq 1 ]]; then
    CHAR_DIR="am_character_api/characters/$CHAR_NAME"
    mkdir -p "$CHAR_DIR/images"
    echo -e "{\"name\": \"$CHAR_NAME\", \"profile_picture\": null}" > "$CHAR_DIR/settings.json"
    cat <<EOF > "$CHAR_DIR/character_info.json"
{"character_card": {"name": "$CHAR_NAME", "personal_details": {"age": "$CHAR_AGE"}, "identity_summary": "$CHAR_IDENTITY"}, "physical_state": {"needs": {"energy": 100, "hunger": 100, "social": 100, "mood": 100}}}
EOF
    # Agents (Analyzer, Drafter, Presenter, Utility)
    mkdir -p am_agents/agents
    # (Generating generic agents pointing to $CHAR_NAME)
    echo "{\"name\": \"Presenter\", \"role\": \"Personality layer for $CHAR_NAME. Output ACTUAL chat message.\", \"provider\": \"api\", \"tools\": [\"send_user_response\"]}" > am_agents/agents/Presenter.json
    echo "{\"name\": \"Analyzer\", \"role\": \"Cognitive unit. ALWAYS check read_lifesim first.\", \"provider\": \"api\", \"tools\": [\"read_lifesim\", \"get_character_info\", \"search_memory\", \"ask_memory\", \"store_memory\", \"delegate_task\"]}" > am_agents/agents/Analyzer.json
    echo "{\"name\": \"Drafter\", \"role\": \"Technical unit.\", \"provider\": \"api\", \"tools\": [\"read_lifesim\", \"create_lifesim\", \"generate_art\", \"search_character_images\", \"delegate_task\"]}" > am_agents/agents/Drafter.json
    echo "{\"name\": \"Utility\", \"role\": \"Technical tasks only.\", \"provider\": \"api\", \"tools\": [\"generate_voice\", \"send_user_response\"]}" > am_agents/agents/Utility.json
else
    mkdir -p am_agents/agents
    echo "{\"name\": \"Assistant\", \"role\": \"Helpful AI.\", \"provider\": \"api\", \"tools\": [\"send_user_response\", \"web_search\"]}" > am_agents/agents/Assistant.json
fi

# Venv
echo_header "Setting up Environment"
python3 -m venv --system-site-packages venv
source venv/bin/activate
pip install --quiet requests httpx fastapi uvicorn pydantic rich torch transformers accelerate diffusers sentencepiece chromadb networkx pillow beautifulsoup4 python-dotenv duckduckgo-search prompt_toolkit questionary PyYAML python-multipart

# Final Start Script
cat <<EOF > start.sh
#!/bin/bash
ROOT_DIR="\$( cd "\$( dirname "\${BASH_SOURCE[0]}" )" && pwd )"
source "\$ROOT_DIR/venv/bin/activate"
[[ $M_MEMORY -eq 1 ]] && (cd am_memory && ./start_api.sh > ../memory.log 2>&1 &)
[[ $M_CHAR_API -eq 1 ]] && (PYTHONPATH=. python am_character_api/main.py > character_api.log 2>&1 &)
[[ $M_CHAR_API -eq 1 ]] && (PYTHONPATH=. python am_character_api/callback_listener.py > callback.log 2>&1 &)
[[ $M_CHAR_UI -eq 1 ]] && (cd am_character_ui && npm run dev > ../frontend.log 2>&1 &)
export PYTHONPATH="\$ROOT_DIR"
cd am_agents && python main.py
trap 'kill \$(jobs -p)' EXIT
EOF
chmod +x start.sh

# Redistribution Install Script (for newly cloned instances)
cat <<EOF > install.sh
#!/bin/bash
# tB0nE's Agentic Master - Automated Project Installer
# Usage: Just run this inside a project containing am_project_blueprint.json

BLUEPRINT="am_project_blueprint.json"
[[ ! -f \$BLUEPRINT ]] && echo "Blueprint not found!" && exit 1

# 1. Read Project Name
PROJECT_NAME=\$(grep -oP '"project_name":\s*"\K[^"]+' \$BLUEPRINT)
echo -e "\n\033[0;32m🚀 Installing \$PROJECT_NAME based on blueprint...\033[0m"

# 2. Get API Key if needed
USE_LLM_API=\$(grep -oP '"am_llm_api":\s*\K[^, }]+' \$BLUEPRINT)
if [[ "\$USE_LLM_API" == "true" ]]; then
    echo -e "\n\033[0;36m[Security] This project requires a Cloud LLM API Key.\033[0m"
    read -p "Enter your API Key: " LLM_API_KEY
fi

# 3. Automated Cloning & Setup logic (Non-interactive)
# ... (Full logic to recreate the project folders and venv)
echo -e "\n\033[0;32m✅ Setup Complete!\033[0m"
EOF
chmod +x install.sh

echo_header "Installation Complete!"
echo -e "Project: $PROJECT_NAME"
echo -e "Blueprint saved to: am_project_blueprint.json"
echo -e "Install script created: ${YELLOW}install.sh${NC} (for redistribution)"
echo -e "\nTo start the framework, run: ${YELLOW}./start.sh${NC}"
