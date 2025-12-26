import httpx
from fastmcp import FastMCP
from a2a.client import A2ACardResolver, ClientFactory, ClientConfig
from a2a.types import Message, Role, TextPart, Part
from uuid import uuid4

mcp = FastMCP("Super Trip Planner Agent")

# กำหนด URL ของลูกน้องทั้ง 2 คน
FLIGHT_AGENT_URL = "http://localhost:8001"
WEATHER_AGENT_URL = "http://localhost:8002"

# Helper function to call A2A Agent
async def call_remote_agent(agent_url: str, prompt: str) -> str:
    async with httpx.AsyncClient() as httpx_client:
        try:
            # 1. Discovery
            resolver = A2ACardResolver(httpx_client=httpx_client, base_url=agent_url)
            agent_card = await resolver.get_agent_card()
            
            # 2. Setup Client
            config = ClientConfig(httpx_client=httpx_client)
            factory = ClientFactory(config)
            client = factory.create(agent_card)
            
            # 3. Execution
            msg = Message(
                message_id=uuid4().hex,
                role=Role.user,
                parts=[Part(root=TextPart(text=prompt))]
            )
            
            final_response = None
            async for response in client.send_message(msg):
                final_response = response
            
            # แปลงผลลัพธ์เป็นข้อความ
            if final_response and final_response.parts:
                part = final_response.parts[0]
                if hasattr(part, 'root') and hasattr(part.root, 'text'):
                    return part.root.text
                elif hasattr(part, 'text'):
                    return part.text
                else:
                    return str(part)
            else:
                return "No response received from agent."
            
        except Exception as e:
            print(f"Error detail: {e}")
            return f"Error connecting to agent at {agent_url}: {str(e)}"

# --- Tool ที่ 1: เช็คอากาศอย่างเดียว ---
@mcp.tool()
async def check_weather(city: str) -> str:
    """Check weather forecast for a specific city via Weather Agent."""
    return await call_remote_agent(WEATHER_AGENT_URL, city)

# --- Tool ที่ 2: จองเที่ยวบินอย่างเดียว ---
@mcp.tool()
async def book_flight(city: str) -> str:
    """Book a flight to a specific city via Flight Agent."""
    return await call_remote_agent(FLIGHT_AGENT_URL, city)

if __name__ == "__main__":
    mcp.run(transport="http", host="0.0.0.0", port=8000)