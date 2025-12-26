import sys
from pathlib import Path
from src.shared.config import APP_NAME, APP_VERSION # Import มา

# หาตำแหน่งโฟลเดอร์ root (workshop6-trip-planner)
# .parents[0]=researcher, [1]=agents, [2]=src, [3]=Project Root
PROJECT_ROOT = Path(__file__).resolve().parents[3]
sys.path.append(str(PROJECT_ROOT))

from fastmcp import FastMCP
# Import Persona และฟังก์ชัน Register มา
from src.agents.researcher.prompts.system_prompts import RESEARCHER_PERSONA, register_prompts
from src.agents.researcher.tools.weather_tools import register_weather_tools
from src.agents.researcher.tools.attraction_tools import register_attraction_tools

# 1. Initialize
mcp = FastMCP("Researcher Agent", instructions=RESEARCHER_PERSONA)

# 2. Register Components
register_weather_tools(mcp)
register_attraction_tools(mcp)
register_prompts(mcp)

# 4. Run
if __name__ == "__main__":
    # Print บอกเวอร์ชันตอนรัน
    print(f"🚀 Starting {APP_NAME} v{APP_VERSION} - Researcher Module")
    mcp.run(transport="sse", host="0.0.0.0", port=8001)