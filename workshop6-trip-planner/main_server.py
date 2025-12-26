from fastmcp import FastMCP
from src.shared.config import APP_NAME, APP_VERSION # Import มา

# Import Register Function จากทั้ง 2 Agent
from src.agents.researcher.prompts.system_prompts import register_prompts as reg_researcher_prompts
from src.agents.researcher.tools.weather_tools import register_weather_tools
from src.agents.researcher.tools.attraction_tools import register_attraction_tools

from src.agents.planner.tools.budget_tools import register_budget_tools
from src.agents.planner.tools.itinerary_tools import register_itinerary_tools
from src.agents.planner.resources.itinerary_resources import register_itinerary_resources

# สร้าง Server ตัวเดียว แต่ตั้งชื่อเท่ๆ ว่า "Super Trip Planner"
mcp = FastMCP("MCP Super Trip Planner Agent")

# --- 1. ลงทะเบียนของ Researcher ---
reg_researcher_prompts(mcp)
register_weather_tools(mcp)
register_attraction_tools(mcp)

# --- 2. ลงทะเบียนของ Planner ---
register_budget_tools(mcp)
register_itinerary_tools(mcp)
register_itinerary_resources(mcp)

if __name__ == "__main__":
    # รัน Port เดียวจบ
    print(f"🚀 Starting {APP_NAME} v{APP_VERSION} - Main Server")
    mcp.run(transport="http", host="0.0.0.0", port=8000)