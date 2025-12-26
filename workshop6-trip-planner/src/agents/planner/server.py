import sys
from pathlib import Path
from src.shared.config import APP_NAME, APP_VERSION # Import มา

# หาตำแหน่งโฟลเดอร์ root (workshop6-trip-planner)
# .parents[0]=planner, [1]=agents, [2]=src, [3]=Project Root
PROJECT_ROOT = Path(__file__).resolve().parents[3]
sys.path.append(str(PROJECT_ROOT))

from fastmcp import FastMCP
from src.agents.planner.tools.budget_tools import register_budget_tools
from src.agents.planner.tools.itinerary_tools import register_itinerary_tools
from src.agents.planner.resources.itinerary_resources import register_itinerary_resources

# 1. Initialize
mcp = FastMCP("Planner Agent")

# 2. Register Components
register_budget_tools(mcp)       # ลงทะเบียน Tools
register_itinerary_tools(mcp)    # ลงทะเบียน Tools
register_itinerary_resources(mcp) # ลงทะเบียน Resources

# 3. Run
if __name__ == "__main__":
    # Print บอกเวอร์ชันตอนรัน
    print(f"🚀 Starting {APP_NAME} v{APP_VERSION} - Planner Module")
    mcp.run(transport="sse", host="0.0.0.0", port=8002)