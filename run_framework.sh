#!/bin/bash

# AgenticMaster Startup Script
# This script handles environment validation and launches the am_agents.

# 1. Configuration & Paths
ROOT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
ENV_FILE="$ROOT_DIR/am_agents/.env"
VENV_PATH="$ROOT_DIR/venv"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Starting AgenticMaster Framework...${NC}"

# 2. Check for Virtual Environment
if [ ! -d "$VENV_PATH" ]; then
    echo -e "${RED}❌ Virtual environment not found at $VENV_PATH${NC}"
    echo -e "${YELLOW}Please run: python3 -m venv venv && source venv/bin/activate && pip install -r am_agents/requirements.txt${NC}"
    exit 1
fi

# 3. Check for .env file
if [ ! -f "$ENV_FILE" ]; then
    echo -e "${RED}❌ Configuration file not found at $ENV_FILE${NC}"
    echo -e "${YELLOW}Creating a template .env file...${NC}"
    echo "API_KEY=" > "$ENV_FILE"
    echo "BASE_URL=https://open.bigmodel.cn/api/paas/v4/chat/completions" >> "$ENV_FILE"
    echo "MODEL_NAME=glm-4-flash" >> "$ENV_FILE"
    echo -e "${YELLOW}Please edit $ENV_FILE and add your API_KEY before running again.${NC}"
    exit 1
fi

# 4. Validate API_KEY
source "$ENV_FILE"
if [ -z "$API_KEY" ]; then
    echo -e "${RED}❌ API_KEY is missing in $ENV_FILE${NC}"
    echo -e "${YELLOW}Please add your LLM API Key to the .env file.${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Environment validated!${NC}"
echo -e "${GREEN}✅ Using Model: $MODEL_NAME${NC}"

# 5. Launch the application
echo -e "${YELLOW}Starting am_agents...${NC}"
export PYTHONPATH="$ROOT_DIR"
source "$VENV_PATH/bin/activate"

# Change directory into am_agents so relative paths (agents/, logs/, tools/) resolve correctly
cd "$ROOT_DIR/am_agents"
python main.py
