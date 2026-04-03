import os
import sys
import json
from pathlib import Path

# Add parent dir to path
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
sys.path.append(ROOT)

from am_character_api.engine import manager

def upgrade_characters():
    print("🚀 Upgrading characters with physical_state...")
    chars = manager.get_available_characters()
    
    default_state = {
        "needs": {
            "energy": 100.0,
            "hunger": 100.0,
            "social": 100.0,
            "mood": 100.0
        },
        "needs_config": {
            "energy": {"initial": 100.0, "decay_rate": 0.001, "critical": 20.0},
            "hunger": {"initial": 100.0, "decay_rate": 0.0005, "critical": 15.0},
            "social": {"initial": 100.0, "decay_rate": 0.0002, "critical": 30.0}
        }
    }

    for name in chars:
        info = manager.get_character_info(name)
        if not info: continue
        
        if "physical_state" not in info or not info["physical_state"]:
            print(f"📦 Adding physical_state to {name}...")
            info["physical_state"] = default_state
            manager.update_character_info(name, info)
        else:
            print(f"✅ {name} already has physical_state.")

if __name__ == "__main__":
    upgrade_characters()
